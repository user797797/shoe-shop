import configparser
from sqlalchemy import create_engine

config = configparser.ConfigParser()
config.read("config.ini", encoding="utf-8")
db = config["database"]

DB_URL = f"postgresql+psycopg2://{db['user']}:{db['password']}@{db['host']}:{db['port']}/{db['name']}"
engine = create_engine(DB_URL, echo=True)
# Проверка наличия config.ini при подключении к БД
