import sys
from app.stock_helper import get_stock_status

def main():
    window_title = "Магазин обуви — информационная система"
    print(window_title)
    print("Статус наличия (4 шт.):", get_stock_status(4))

if __name__ == "__main__":
    main()
