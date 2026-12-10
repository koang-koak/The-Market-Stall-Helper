// market_stall_helper.dart
// Ekai's Market Stall Helper - Kalokol

void printStallCard({
  required String owner,
  required String stall,
  required String town,
  String phone = 'Not available',
}) {
  print('================================');
  print('          MARKET STALL          ');
  print('================================');
  print('Owner : $owner');
  print('Stall : $stall');
  print('Town  : $town');
  print('Phone : $phone');
  print('================================');
}

int calculateTotal(int kg, int pricePerKg) {
  return kg * pricePerKg;
}

int applyDiscount(int total, int kg) {
  if (kg >= 10) {
    // Give a 10% discount, rounded down to whole shillings.
    return total - (total ~/ 10);
  }
  return total;
}

String marketAdvice(int total) {
  if (total >= 3000) {
    return 'Great day!';
  } else if (total >= 1500) {
    return 'Fair day.';
  } else {
    return 'Slow day. Try the evening crowd.';
  }
}

void main() {
  // Stall information
  const String owner = 'Ekai';
  const String stall = 'Tilapia Stall';
  const String town = 'Kalokol';

  // Price information
  int pricePerKg = 250; // KES per kilogram

  printStallCard(
    owner: owner,
    stall: stall,
    town: town,
  );

  print('\\nPRICE LIST');
  print('Kilograms | Price (KES)');
  print('----------------------');

  // Show the discounted price from 1 kg to 12 kg.
  for (int kg = 1; kg <= 12; kg++) {
    int total = calculateTotal(kg, pricePerKg);
    int finalPrice = applyDiscount(total, kg);
    print('$kg kg      | $finalPrice');
  }

  // Today's sales
  const int kilogramsSoldToday = 14;
  int salesTotal = calculateTotal(kilogramsSoldToday, pricePerKg);
  int discountedSalesTotal = applyDiscount(salesTotal, kilogramsSoldToday);

  print('\\nTODAY\\'S SALES');
  print('Kilograms sold: $kilogramsSoldToday kg');
  print('Total after discount: KES $discountedSalesTotal');
  print('Market advice: ${marketAdvice(discountedSalesTotal)}');

  // Savings goal for a solar panel
  const int solarPanelCost = 12000;
  const int weeklySavings = 1500;

  int weeks = 0;
  int savings = 0;

  while (savings < solarPanelCost) {
    weeks++;
    savings += weeklySavings;
  }

  print('\\nSOLAR PANEL SAVINGS');
  print('Solar panel cost: KES $solarPanelCost');
  print('Weekly savings: KES $weeklySavings');
  print('Weeks needed: $weeks');
  print('Savings after $weeks weeks: KES $savings');
}
