from test_data import product

product_link = f'xpath=//a[text()="{product}"]'
add_to_cart_btn = 'xpath=//a[text()="Add to cart"]'
cart_link = 'id=cartur'
expected_element = f'xpath=//td[text()="{product}"]'