// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
int NormalizeDiscountPercent(double percent);

// The discount in percent: the price reduction, or else the extra amount compared with the best known rate.
// The parameter names are inferred.
int CalcPriceDiscount(double oldPrice, double price, int amount, double referencePrice, double referenceAmount)
{
    double percent = 0.0;
    if (oldPrice > price) {
        percent = (oldPrice - price) * 100.0 / oldPrice;
    } else if (amount != 0) {
        const double referenceRate = referenceAmount / referencePrice;
        if (referenceRate != 0.0)
            percent = (amount / price / referenceRate - 1.0) * 100.0;
    }
    return NormalizeDiscountPercent(percent);
}
