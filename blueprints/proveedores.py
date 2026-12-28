from flask import Blueprint, render_template, request, redirect, url_for, flash
from flask_login import login_required
from sqlalchemy import func

from extensions import db
from models import Proveedor, CuentaPorPagar, ProductoProveedor, Producto

proveedores_bp = Blueprint('proveedores', __name__)


@proveedores_bp.route('/')
@login_required
def index():
    q = Proveedor.query.order_by(Proveedor.nombre).all()

    # total adeudado por proveedor
    saldos = dict(
        db.session.query(
            CuentaPorPagar.id_proveedor,
            func.coalesce(func.sum(CuentaPorPagar.saldo), 0)
        )
        .filter(CuentaPorPagar.estatus.in_(['PENDIENTE', 'PARCIAL']))
        .group_by(CuentaPorPagar.id_proveedor)
        .all()
    )

    return render_template('proveedores/index.html', proveedores=q, saldos=saldos)


@proveedores_bp.route('/nuevo', methods=['GET', 'POST'])
@login_required
def nuevo():
    if request.method == 'POST':
        nombre = (request.form.get('nombre') or '').strip()
        if not nombre:
            flash('El nombre es obligatorio.', 'warning')
            return redirect(url_for('proveedores.nuevo'))

        p = Proveedor(
            nombre=nombre,
            telefono=(request.form.get('telefono') or '').strip() or None,
            email=(request.form.get('email') or '').strip() or None,
            rfc=(request.form.get('rfc') or '').strip() or None,
            contacto=(request.form.get('contacto') or '').strip() or None,
            dias_credito=int(request.form.get('dias_credito') or 0),
            activo=bool(request.form.get('activo')),
        )
        db.session.add(p)
        db.session.commit()
        flash('Proveedor creado.', 'success')
        return redirect(url_for('proveedores.index'))

    return render_template('proveedores/form.html', proveedor=None)


@proveedores_bp.route('/<int:id>/editar', methods=['GET', 'POST'])
@login_required
def editar(id):
    p = Proveedor.query.get_or_404(id)
    if request.method == 'POST':
        p.nombre = (request.form.get('nombre') or '').strip() or p.nombre
        p.telefono = (request.form.get('telefono') or '').strip() or None
        p.email = (request.form.get('email') or '').strip() or None
        p.rfc = (request.form.get('rfc') or '').strip() or None
        p.contacto = (request.form.get('contacto') or '').strip() or None
        p.dias_credito = int(request.form.get('dias_credito') or 0)
        p.activo = bool(request.form.get('activo'))
        db.session.commit()
        flash('Proveedor actualizado.', 'success')
        return redirect(url_for('proveedores.index'))

    return render_template('proveedores/form.html', proveedor=p)


@proveedores_bp.route('/<int:id>/toggle', methods=['POST'])
@login_required
def toggle(id):
    p = Proveedor.query.get_or_404(id)
    p.activo = not p.activo
    db.session.commit()
    flash('Estado actualizado.', 'success')
    return redirect(url_for('proveedores.index'))


@proveedores_bp.route('/<int:id>')
@login_required
def detalle(id):
    p = Proveedor.query.get_or_404(id)
    cuentas = (CuentaPorPagar.query
               .filter_by(id_proveedor=id)
               .order_by(CuentaPorPagar.fecha_emision.desc(),
                         CuentaPorPagar.id.desc()).all())
    saldo_total = sum(float(c.saldo or 0) for c in cuentas if c.estatus in ('PENDIENTE', 'PARCIAL'))

    # productos asociados con su costo
    productos_prov = (ProductoProveedor.query
                      .filter_by(id_proveedor=id)
                      .all())

    return render_template('proveedores/detalle.html',
                           proveedor=p,
                           cuentas=cuentas,
                           saldo_total=saldo_total,
                           productos_prov=productos_prov)