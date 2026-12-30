from flask import Blueprint, render_template, request, redirect, url_for, flash
from flask_login import login_required, current_user
from sqlalchemy import func, or_
from datetime import date, timedelta

from extensions import db
from models import (
    CuentaPorPagar, PagoProveedor, Proveedor,
    ProductoProveedor, Producto, Venta, VentaDetalle,
    CxPDetalle, Inventario, Cliente
)
from services.cxp import (
    registrar_pago, crear_cxp_desde_venta,
    set_costo_producto, costo_producto
)
from secuencia import siguiente_folio_cxp, siguiente_folio_pago

cxp_bp = Blueprint('cxp', __name__)


@cxp_bp.route('/')
@login_required
def index():
    prov_id = request.args.get('proveedor', type=int)
    estatus = request.args.get('estatus')

    q = CuentaPorPagar.query
    if prov_id:
        q = q.filter_by(id_proveedor=prov_id)
    if estatus:
        q = q.filter_by(estatus=estatus)
    cuentas = q.order_by(CuentaPorPagar.fecha_emision.desc(),
                         CuentaPorPagar.id.desc()).all()

    totales = db.session.query(
        func.coalesce(func.sum(CuentaPorPagar.total), 0),
        func.coalesce(func.sum(CuentaPorPagar.saldo), 0),
    ).one()
    proveedores = Proveedor.query.order_by(Proveedor.nombre).all()

    return render_template('cxp/index.html',
                           cuentas=cuentas,
                           proveedores=proveedores,
                           total_total=float(totales[0] or 0),
                           total_saldo=float(totales[1] or 0),
                           prov_id=prov_id,
                           estatus=estatus)


@cxp_bp.route('/<int:id>')
@login_required
def detalle(id):
    cxp = CuentaPorPagar.query.get_or_404(id)
    return render_template('cxp/detalle.html', cxp=cxp)


@cxp_bp.route('/<int:id>/pago', methods=['POST'])
@login_required
def pagar(id):
    try:
        monto = float(request.form.get('monto') or 0)
        metodo = request.form.get('metodo') or 'Transferencia'
        referencia = (request.form.get('referencia') or '').strip() or None
        registrar_pago(id, monto, metodo, referencia, current_user.id)
        flash('Pago registrado correctamente.', 'success')
    except ValueError as e:
        flash(str(e), 'danger')
    except Exception as e:
        db.session.rollback()
        flash(f'Error al registrar pago: {e}', 'danger')
    return redirect(url_for('cxp.detalle', id=id))


@cxp_bp.route('/desde-venta/<int:venta_id>', methods=['POST'])
@login_required
def desde_venta(venta_id):
    venta = Venta.query.get_or_404(venta_id)
    creadas = crear_cxp_desde_venta(venta, usuario_id=current_user.id)
    if creadas:
        flash(f'{len(creadas)} cuenta(s) por pagar generada(s).', 'success')
    else:
        flash('No se generó ninguna CxP (revisa costos y proveedores).', 'warning')
    return redirect(url_for('cxp.index'))


@cxp_bp.route('/producto/<int:id_producto>/costo', methods=['POST'])
@login_required
def set_costo(id_producto):
    id_prov = request.form.get('id_proveedor', type=int)
    costo = request.form.get('costo', type=float)
    es_principal = bool(request.form.get('es_principal'))
    if not id_prov or costo is None:
        flash('Proveedor y costo son obligatorios.', 'warning')
        return redirect(request.referrer or url_for('productos.index'))
    set_costo_producto(id_producto, id_prov, costo, es_principal or True)
    flash('Costo actualizado.', 'success')
    return redirect(request.referrer or url_for('productos.index'))


@cxp_bp.route('/productos-costos')
@login_required
def productos_costos():
    """Pantalla para asignar costos por proveedor a los productos."""
    productos = Producto.query.order_by(Producto.nombre).all()
    proveedores = Proveedor.query.order_by(Proveedor.nombre).all()
    mapa = {}
    for pp in ProductoProveedor.query.all():
        mapa.setdefault(pp.id_producto, []).append(pp)
    return render_template('cxp/productos_costos.html',
                           productos=productos,
                           proveedores=proveedores,
                           mapa=mapa)


@cxp_bp.route('/nueva', methods=['GET', 'POST'])
@login_required
def nueva():
    """Crear CxP manual concentrada por producto (ventas + inventario)."""
    proveedores = Proveedor.query.order_by(Proveedor.nombre).all()

    # ================== POST: guardar CxP ==================
    if request.method == 'POST':
        prov_id = request.form.get('id_proveedor', type=int)
        if not prov_id:
            flash('Selecciona un proveedor.', 'warning')
            return redirect(url_for('cxp.nueva'))

        prov = Proveedor.query.get_or_404(prov_id)

        id_prods   = request.form.getlist('id_producto')
        cantidades = request.form.getlist('cantidad')
        costos     = request.form.getlist('costo')
        origenes   = request.form.getlist('origen')

        lineas = []
        total = 0.0

        for idx, pid in enumerate(id_prods):
            try:
                pid_int = int(pid)
                cant = int(float(cantidades[idx] or 0))
                costo = float(costos[idx] or 0)
            except (TypeError, ValueError, IndexError):
                continue
            if pid_int <= 0 or cant <= 0 or costo <= 0:
                continue
            origen = origenes[idx] if idx < len(origenes) else 'INVENTARIO'
            importe = cant * costo
            lineas.append({
                'id_producto': pid_int,
                'cantidad': cant,
                'costo': costo,
                'importe': importe,
                'origen': origen,
            })
            total += importe

        if not lineas:
            flash('Captura al menos una cantidad mayor a 0.', 'warning')
            return redirect(url_for('cxp.nueva'))

        cxp = CuentaPorPagar(
            folio=siguiente_folio_cxp(),
            id_proveedor=prov_id,
            origen='MANUAL',
            fecha_emision=date.today(),
            fecha_vencimiento=date.today() + timedelta(days=int(prov.dias_credito or 0)),
            subtotal=total,
            total=total,
            saldo=total,
            estatus='PENDIENTE',
            observaciones=(request.form.get('observaciones') or '').strip() or None,
            id_usuario=current_user.id,
        )
        db.session.add(cxp)
        db.session.flush()

        for ln in lineas:
            db.session.add(CxPDetalle(
                id_cxp=cxp.id,
                id_producto=ln['id_producto'],
                id_venta_detalle=None,
                cantidad=ln['cantidad'],
                costo_unitario=ln['costo'],
                importe=ln['importe'],
            ))

        db.session.commit()
        flash(f'CxP {cxp.folio} creada por ${total:.2f}', 'success')
        return redirect(url_for('cxp.detalle', id=cxp.id))

    # ================== GET: vista agrupada ==================
    q     = request.args.get('q', '').strip()
    desde = request.args.get('desde', '').strip()
    hasta = request.args.get('hasta', '').strip()

    # 1. Productos
    productos = Producto.query.order_by(Producto.sku).all()
    if q:
        ql = q.lower()
        productos = [
            p for p in productos
            if (p.sku and ql in p.sku.lower()) or (p.nombre and ql in p.nombre.lower())
        ]

    # 2. Inventario (consignada)
    inv_map = {i.id_producto: int(i.existencia or 0) for i in Inventario.query.all()}

    # 3. Ventas agrupadas por producto
    vq = db.session.query(VentaDetalle, Venta).join(Venta, Venta.id == VentaDetalle.id_venta)
    vq = vq.filter(Venta.estatus != 'DEVUELTA')
    if desde:
        vq = vq.filter(Venta.fecha >= desde)
    if hasta:
        vq = vq.filter(Venta.fecha <= hasta + ' 23:59:59')

    agrupado = {}
    for det, venta in vq.all():
        pid = det.id_producto
        if pid not in agrupado:
            agrupado[pid] = {'vendidos': 0, 'ventas': []}
        agrupado[pid]['vendidos'] += int(det.cantidad or 0)
        agrupado[pid]['ventas'].append({
            'venta_id': venta.id,
            'folio': venta.folio,
            'fecha': venta.fecha.strftime('%Y-%m-%d') if venta.fecha else '—',
            'cliente': venta.cliente.nombre if venta.cliente else 'Público general',
            'cantidad': int(det.cantidad or 0),
            'precio_unitario': float(det.precio_unitario or 0),
            'detalle_id': det.id,
        })

    # 4. Costo sugerido (proveedor principal o productos.precio_costo)
    pp_map = {}
    for pp in ProductoProveedor.query.filter_by(es_principal=True).all():
        pp_map[pp.id_producto] = float(pp.costo_actual or 0)

    # 5. Armar filas
    filas = []
    for p in productos:
        costo_sug = pp_map.get(p.id, float(p.precio_costo or 0))
        ag = agrupado.get(p.id, {'vendidos': 0, 'ventas': []})
        filas.append({
            'producto': p,
            'precio_lista': float(p.precio_venta or 0),
            'costo': costo_sug,
            'consignada': inv_map.get(p.id, 0),
            'vendidos': ag['vendidos'],
            'ventas': ag['ventas'],
        })

    return render_template('cxp/nueva.html',
                           proveedores=proveedores,
                           filas=filas,
                           desde=desde, hasta=hasta, q=q)