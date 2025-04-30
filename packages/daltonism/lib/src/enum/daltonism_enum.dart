enum DaltonismEnum {
  none('none'),
  protanomaly('protanomaly'),
  deuteranomaly('deuteranomaly'),
  tritanomaly('tritanomaly'),
  protanopia('protanopia'),
  deuteranopia('deuteranopia'),
  tritanopia('tritanopia'),
  achromatopsia('achromatopsia'),
  achromatomaly('achromatomaly');

  const DaltonismEnum(this.type);

  factory DaltonismEnum.fromId(String? id) => DaltonismEnum.values.firstWhere(
        (element) => element.type == id,
        orElse: () => DaltonismEnum.none,
      );
  final String type;
}
