from dotenv import load_dotenv
import os
from sqlalchemy import create_engine
from sqlalchemy.engine import URL

def get_connection():
    load_dotenv()
    env = os.getenv('APP_ENV', 'dev').lower()
    if env not in ('dev', 'prod'):
        raise ValueError(f"APP_ENV must be 'dev' or 'prod', got '{env}'")
    suffix = env.upper()

    db_name = os.getenv(f'POSTGRES_DB_{suffix}')
    postgres_user = os.getenv(f'POSTGRES_USER_{suffix}')
    postgres_password = os.getenv(f'POSTGRES_PASSWORD_{suffix}')
    postgres_port = os.getenv(f'POSTGRES_PORT_{suffix}')

    print(f"Connecting to {env} database ({db_name}, port {postgres_port})")

    url = URL.create(
        "postgresql+psycopg2",
        username=postgres_user,
        password=postgres_password,
        host="localhost",
        port=int(postgres_port),
        database=db_name,
    )
    engine = create_engine(url)
    return engine
