enum Severity {
  mild(0.25),
  moderate(0.5),
  strong(0.75),
  complete(1);

  const Severity(this.factor);
  final double factor;
}
