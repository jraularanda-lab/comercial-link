from flask import Blueprint, render_template
from flask_login import login_required
from sqlalchemy import func
from datetime import date, timedelta

from extensions import db
from models import Producto, Venta, Inventario, CuentaPorPagar

dashboard_bp = Blueprint('dashboard', __name__)


@dashboard_bp.route('/')
@login_required
def index():
    productos = Producto.query.count()
    ventas = Venta.query.count()
    inventario_bajo = Inventario.query.filter(Inventario.existencia <= 3).count()
    total_ventas = db.session.query(func.coalesce(func.sum(Venta.total), 0)).scalar()

    hoy = date.today()
    en_7 = hoy + timedelta(days=7)

    cxp_total = db.session.query(
        func.coalesce(func.sum(CuentaPorPagar.total), 0)
    ).scalar()

    cxp_saldo = db.session.query(
        func.coalesce(func.sum(CuentaPorPagar.saldo), 0)
    ).filter(CuentaPorPagar.estatus.in_(['PENDIENTE', 'PARCIAL'])).scalar()

    cxp_vencidas = db.session.query(
        func.coalesce(func.sum(CuentaPorPagar.saldo), 0)
    ).filter(
        CuentaPorPagar.estatus.in_(['PENDIENTE', 'PARCIAL']),
        CuentaPorPagar.fecha_vencimiento.isnot(None),
        CuentaPorPagar.fecha_vencimiento < hoy
    ).scalar()

    cxp_proximas = db.session.query(
        func.coalesce(func.sum(CuentaPorPagar.saldo), 0)
    ).filter(
        CuentaPorPagar.estatus.in_(['PENDIENTE', 'PARCIAL']),
        CuentaPorPagar.fecha_vencimiento.isnot(None),
        CuentaPorPagar.fecha_vencimiento >= hoy,
        CuentaPorPagar.fecha_vencimiento <= en_7
    ).scalar()

    cxp_recientes = (CuentaPorPagar.query
                     .filter(CuentaPorPagar.estatus.in_(['PENDIENTE', 'PARCIAL']))
                     .order_by(CuentaPorPagar.fecha_emision.desc(),
                               CuentaPorPagar.id.desc())
                     .limit(8).all())

    return render_template(
        'dashboard.html',
        productos=productos,
        ventas=ventas,
        inventario_bajo=inventario_bajo,
        total_ventas=total_ventas,
        cxp_total=cxp_total,
        cxp_saldo=cxp_saldo,
        cxp_vencidas=cxp_vencidas,
        cxp_proximas=cxp_proximas,
        cxp_recientes=cxp_recientes,
        today=hoy,
    )