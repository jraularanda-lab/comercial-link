from datetime import date, timedelta
from decimal import Decimal
from extensions import db
from models import (
    CuentaPorPagar, CxPDetalle, PagoProveedor,
    ProductoProveedor, Proveedor, Producto, Venta
)
from secuencia import siguiente_folio_cxp, siguiente_folio_pago


def _dec(v):
    return Decimal(str(v or 0))


def costo_producto(id_producto, id_proveedor=None):
    """Devuelve el costo actual del producto (proveedor principal o indicado)."""
    q = ProductoProveedor.query.filter_by(id_producto=id_producto)
    if id_proveedor:
        q = q.filter_by(id_proveedor=id_proveedor)
    else:
        q = q.filter_by(es_principal=True)
    pp = q.first() or ProductoProveedor.query.filter_by(id_producto=id_producto).first()
    if pp and float(pp.costo_actual or 0) > 0:
        return _dec(pp.costo_actual)
    # fallback: costo en productos
    prod = Producto.query.get(id_producto)
    return _dec(prod.precio_costo if prod else 0)


def set_costo_producto(id_producto, id_proveedor, costo, es_principal=True):
    """Crea o actualiza la relación producto-proveedor con su costo."""
    pp = ProductoProveedor.query.filter_by(
        id_producto=id_producto, id_proveedor=id_proveedor).first()
    if not pp:
        pp = ProductoProveedor(id_producto=id_producto,
                               id_proveedor=id_proveedor,
                               es_principal=es_principal)
        db.session.add(pp)
    pp.costo_anterior = pp.costo_actual
    pp.costo_actual = _dec(costo)
    pp.es_principal = es_principal
    # sincroniza el costo en la tabla productos
    prod = Producto.query.get(id_producto)
    if prod:
        prod.precio_costo = pp.costo_actual
    db.session.commit()
    return pp


def crear_cxp_desde_venta(venta, id_proveedor=None, usuario_id=None):
    """
    Genera CxP por el costo de los productos vendidos, agrupando por proveedor.
    Si id_proveedor se pasa, fuerza ese proveedor para todas las líneas.
    Devuelve lista de CuentaPorPagar creadas.
    """
    if not venta or not venta.detalles:
        return []
    # evitar duplicados: si ya hay CxP de esta venta, no crear otra
    existentes = CuentaPorPagar.query.filter_by(
        id_venta=venta.id, origen='VENTA').all()
    if existentes:
        return existentes

    por_proveedor = {}
    for det in venta.detalles:
        pp = (ProductoProveedor.query
              .filter_by(id_producto=det.id_producto)
              .order_by(ProductoProveedor.es_principal.desc())
              .first())
        prov_id = id_proveedor or (pp.id_proveedor if pp else None)
        if not prov_id:
            continue
        costo = _dec(det.costo_unitario or (pp.costo_actual if pp else 0))
        if costo <= 0:
            costo = costo_producto(det.id_producto, prov_id)
        por_proveedor.setdefault(prov_id, []).append((det, costo))

    creadas = []
    for prov_id, lineas in por_proveedor.items():
        total = sum((c * d.cantidad for d, c in lineas), Decimal(0))
        if total <= 0:
            continue
        prov = Proveedor.query.get(prov_id)
        dias = int(prov.dias_credito or 0) if prov else 0
        cxp = CuentaPorPagar(
            folio=siguiente_folio_cxp(),
            id_proveedor=prov_id,
            id_venta=venta.id,
            origen='VENTA',
            fecha_emision=date.today(),
            fecha_vencimiento=date.today() + timedelta(days=dias),
            subtotal=total,
            total=total,
            saldo=total,
            estatus='PENDIENTE',
            id_usuario=usuario_id,
        )
        db.session.add(cxp)
        db.session.flush()  # obtiene cxp.id
        for det, costo in lineas:
            db.session.add(CxPDetalle(
                id_cxp=cxp.id,
                id_producto=det.id_producto,
                id_venta_detalle=det.id,
                cantidad=det.cantidad,
                costo_unitario=costo,
                importe=costo * det.cantidad,
            ))
        creadas.append(cxp)
    db.session.commit()
    return creadas


def registrar_pago(id_cxp, monto, metodo='Transferencia', referencia=None, usuario_id=None):
    """Aplica un abono a una CxP y recalcula saldo/estatus."""
    cxp = CuentaPorPagar.query.get(id_cxp)
    if not cxp:
        raise ValueError("CxP no encontrada")
    monto = _dec(monto)
    saldo = _dec(cxp.saldo)
    if monto <= 0:
        raise ValueError("El monto debe ser mayor a 0")
    if monto > saldo:
        raise ValueError(f"El monto excede el saldo pendiente (${saldo:.2f})")

    pago = PagoProveedor(
        folio=siguiente_folio_pago(),
        id_proveedor=cxp.id_proveedor,
        id_cxp=cxp.id,
        fecha_pago=date.today(),
        monto=monto,
        metodo_pago=metodo,
        referencia=referencia,
        id_usuario=usuario_id,
    )
    db.session.add(pago)
    cxp.saldo = saldo - monto
    cxp.recalcular_estatus()
    db.session.commit()
    return pago