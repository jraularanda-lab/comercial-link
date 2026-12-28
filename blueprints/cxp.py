from flask import Blueprint, render_template, request, redirect, url_for, flash
from flask_login import login_required, current_user
from sqlalchemy import func
from datetime import date

from extensions import db
from models import (
    CuentaPorPagar, PagoProveedor, Proveedor,
    ProductoProveedor, Producto, Venta
)
from services.cxp import (
    registrar_pago, crear_cxp_desde_venta,
    set_costo_producto, costo_producto
)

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