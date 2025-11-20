extension CapitalizeFirst on String {
  String capitalizeFirstLowerRest() {
    if (isEmpty) return this;
    return this[0].toUpperCase() + substring(1).toLowerCase();
  }
}
