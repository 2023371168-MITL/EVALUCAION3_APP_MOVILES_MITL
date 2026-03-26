from sqlalchemy import create_engine

DATABASE_URL = "mysql+pymysql://root:675871isabel@localhost/paquexpress"

engine = create_engine(DATABASE_URL)