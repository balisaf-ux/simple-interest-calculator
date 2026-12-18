# Simple Interest Calculator

A simple interest calculator works out the interest earned or paid on a principal amount over a period of time at a fixed annual rate. Interest is charged on the principal only, not on interest already earned.

## Formula

```
Simple Interest = (P × R × T) / 100
```

| Symbol | Meaning |
|--------|---------|
| **P** | Principal: the amount invested or borrowed |
| **R** | Rate: the annual interest rate as a percentage |
| **T** | Time: the period in years |

Total amount at the end of the period:

```
Amount = P + Simple Interest
```

## How to Use

1. Enter the **principal** amount.
2. Enter the **annual interest rate** (%).
3. Enter the **time period** in years.
4. Click **Calculate**.
5. The calculator displays the simple interest and the total amount.

## Example

| Input | Value |
|-------|-------|
| Principal (P) | 10,000 |
| Rate (R) | 8% |
| Time (T) | 3 years |

```
Simple Interest = (10,000 × 8 × 3) / 100 = 2,400
Total Amount    = 10,000 + 2,400       = 12,400
```

## Sample Code (JavaScript)

```javascript
function calculateSimpleInterest(principal, rate, time) {
  const interest = (principal * rate * time) / 100;
  const total = principal + interest;
  return { interest, total };
}

const result = calculateSimpleInterest(10000, 8, 3);
console.log(`Simple Interest: ${result.interest}`); // 2400
console.log(`Total Amount: ${result.total}`);       // 12400
```

## Input Rules

- All inputs must be numbers.
- Principal, rate and time must be greater than zero.
- Time is in years. Convert months by dividing by 12 (e.g. 6 months = 0.5 years).

## Author

Balisa F.
