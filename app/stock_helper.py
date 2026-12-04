def get_stock_status(stock_quantity: int) -> str:
    if stock_quantity > 5:
        return "Много в наличии"
    return "Мало в наличии"
