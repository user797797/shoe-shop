MANY_THRESHOLD = 5

def get_stock_status(stock_quantity: int) -> str:
    if stock_quantity > MANY_THRESHOLD:
        return "много"
    return "мало"
