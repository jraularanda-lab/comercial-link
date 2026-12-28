from sqlalchemy import text
from extensions import db


def siguiente_numero(nombre: str) -> int:
    """
    Obtiene el siguiente número correlativo exacto (sin saltos de TiDB Cloud)
    usando una fila bloqueada en la tabla `secuencias`.
    """
    # Garantiza que exista la fila del contador
    db.session.execute(
        text("""
            INSERT IGNORE INTO secuencias (nombre, ultimo_valor)
            VALUES (:nombre, 0)
        """),
        {"nombre": nombre},
    )

    # Bloquea la fila durante la transacción actual para evitar duplicados
    fila = db.session.execute(
        text("SELECT ultimo_valor FROM secuencias WHERE nombre = :nombre FOR UPDATE"),
        {"nombre": nombre},
    ).fetchone()

    nuevo_valor = int(fila[0]) + 1

    db.session.execute(
        text("UPDATE secuencias SET ultimo_valor = :valor WHERE nombre = :nombre"),
        {"valor": nuevo_valor, "nombre": nombre},
    )

    return nuevo_valor


def siguiente_folio_venta() -> tuple[int, str]:
    """
    Devuelve (nuevo_id, 'F-000XX') correlativos para la tabla ventas.
    """
    nuevo_id = siguiente_numero("ventas")
    folio = f"F-{nuevo_id:05d}"
    return nuevo_id, folio

def siguiente_folio_cxp() -> str:
    n = siguiente_numero("cxp")
    return f"CXP-{n:05d}"

def siguiente_folio_pago() -> str:
    n = siguiente_numero("pago_proveedor")
    return f"PAG-{n:05d}"