# Week 1 - Market Stall Helper

## What the program does and how to run it

`market_stall_helper.dart` is a small Dart console program for Ekai's tilapia stall in Kalokol. It prints a stall card, calculates fish prices, applies a bulk discount, reports the result of the day's sales, and works out how long Ekai needs to save for a solar panel.

To run it in the VS Code terminal, open this project folder and enter:

```bash
dart run market_stall_helper.dart
```

You need the Dart SDK installed and available in your terminal. You can also paste the program into DartPad.

## How variables and types are used

- `String` variables such as `owner`, `stall`, and `town` store text.
- The `int` variable `pricePerKg` stores the price per kilogram, which is KES 250.
- `const` values such as `solarPanelCost`, `weeklySavings`, and `kilogramsSoldToday` store values that do not change while the program runs.

## How conditionals are used

- `applyDiscount(int total, int kg)` uses an `if` statement. It subtracts 10 percent when the customer buys 10 kg or more; otherwise, it returns the original total.
- `marketAdvice(int total)` uses `if`, `else if`, and `else` to return `Great day!`, `Fair day.`, or `Slow day. Try the evening crowd.` depending on the sales total.

## How loops are used

- The `for` loop in `main()` counts from 1 kg through 12 kg and prints each price after applying the discount.
- The `while` loop in `main()` keeps adding KES 1,500 to `savings` until it reaches the KES 12,000 solar panel target. It also counts the number of weeks.

## How functions are used

| Function | Parameters | Return value / purpose |
|---|---|---|
| `printStallCard` | Named required `owner`, `stall`, `town`; optional named `phone` | Returns `void`; prints the stall card. |
| `calculateTotal` | `int kg`, `int pricePerKg` | Returns an `int` containing `kg * pricePerKg`. |
| `applyDiscount` | `int total`, `int kg` | Returns an `int` with the discount applied when the quantity is at least 10 kg. |
| `marketAdvice` | `int total` | Returns a `String` containing the sales advice. |
| `main` | No parameters | Returns `void`; runs the program and prints the results. |

## How I changed the program for a stall in my own community

This version keeps the assignment's example stall details: Ekai, Tilapia Stall, Kalokol, and KES 250 per kilogram. To adapt it to a stall in my community, I can change the `owner`, `stall`, and `town` constants and update `pricePerKg` in `main()`. I should use the real price agreed with that stall owner rather than guessing.

## Challenges I met and how I resolved them

One important detail is the discount calculation. I used integer division (`~/`) to keep the discount in whole shillings, then subtracted it from the original total. I also checked the 9 kg and 10 kg rows: both cost KES 2,250 because the 10 kg discount makes the two totals equal.

The `while` loop stops once the savings reach the target. At KES 1,500 each week, it takes 8 weeks to save KES 12,000.

## Sample program output

The `output.txt` file contains the sample terminal output for this program. After running the program yourself, copy your terminal output into `output.txt` if it differs.
