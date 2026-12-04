def get_stock_status(stock_quantity: int) -> str:
    if stock_quantity > 5:
        return "много"
    return "мало"
