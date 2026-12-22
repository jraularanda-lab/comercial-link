import os
from pathlib import Path
from urllib.parse import quote_plus

BASE_DIR = Path(__file__).resolve().parent


class Config:
    SECRET_KEY = os.getenv("SECRET_KEY", "CAMBIAR-ESTA-CLAVE")

    DB_USER = os.getenv("DB_USER", "392iwFHYBL3e6yy.root")
    DB_PASSWORD = os.getenv("DB_PASSWORD", "WieOGViGs3eMsotb")
    DB_HOST = os.getenv("DB_HOST", "gateway01.us-east-1.prod.aws.tidbcloud.com")
    DB_PORT = os.getenv("DB_PORT", "4000")
    DB_NAME = os.getenv("DB_NAME", "defaultdb") 

    user_enc = quote_plus(DB_USER)
    pass_enc = quote_plus(DB_PASSWORD)
    ca_path = BASE_DIR / "ca.pem"

    if ca_path.exists():
        ssl_query = f"ssl_ca={quote_plus(str(ca_path))}&ssl_verify_cert=false"
    else:
        ssl_query = "ssl_disabled=false"

    SQLALCHEMY_DATABASE_URI = (
        f"mysql+mysqlconnector://{user_enc}:{pass_enc}@{DB_HOST}:{DB_PORT}/{DB_NAME}"
        f"?{ssl_query}"
    )

    SQLALCHEMY_TRACK_MODIFICATIONS = False
    SQLALCHEMY_ENGINE_OPTIONS = {
        "pool_pre_ping": True,
        "pool_recycle": 280,
    }
