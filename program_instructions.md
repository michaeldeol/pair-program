# Discount Engine

# Project Overview
- Given a cart of items
- apply discounts based on rules (e.g., buy 2 get 1 free, 10% off over $100).
- Design it so new discount types can be added easily (hint: use polymorphism or strategy pattern).

# Thoughts / Ideas
We are likely going to need the following:
- A Cart Object
    - May or may not need to know about items directly
    - May or may not need to know about discounts directly
    - Has many Items through cart_items
    - Lets assume you can add/remove items from a cart
    - To keep it simple for now, lets have the cart update it's total based on items added/removed
    - Lets also update the total if discounts have been applied.
- An Item Object
    - Knows about a cart through cart_items
- A Discount or Discount Type Object
    - This is where it can get interesting
        - Do discounts apply to the item?
        - Do discounts apply the to the cart as a whole?
    - Can have multiple types
        - buy 2 get 1 free
        - 10% off over $100
- Testing done with minitest
    - can be found in /test/test_pair_program.rb