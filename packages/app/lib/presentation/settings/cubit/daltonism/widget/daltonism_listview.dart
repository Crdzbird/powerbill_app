import 'package:daltonism/daltonism.dart';
import 'package:flutter/material.dart';
import 'package:power_bill/models/extensions/build_context_extension.dart';
import 'package:power_bill/presentation/widgets/platform_tile.dart';

class DaltonismListView extends StatefulWidget {
  const DaltonismListView({
    super.key,
    List<DaltonismEnum> daltonismEnum = const [],
    DaltonismEnum? current,
    ValueSetter<DaltonismEnum>? onBlindnessSelected,
  }) : _daltonismEnum = daltonismEnum,
       _current = current,
       _onBlindnessSelected = onBlindnessSelected;
  final List<DaltonismEnum> _daltonismEnum;
  final DaltonismEnum? _current;
  final ValueSetter<DaltonismEnum>? _onBlindnessSelected;

  @override
  State<DaltonismListView> createState() => _DaltonismListViewState();
}

class _DaltonismListViewState extends State<DaltonismListView> {
  int selectedIndex = -1;
  @override
  void initState() {
    super.initState();
    selectedIndex = widget._daltonismEnum.indexOf(
      widget._current ?? DaltonismEnum.none,
    );
  }

  @override
  Widget build(BuildContext context) {
    return SliverList.separated(
      itemCount: widget._daltonismEnum.length,
      separatorBuilder: (context, index) => const SizedBox(height: 10),
      itemBuilder: (sContext, index) {
        return PlatformTile(
          title: Text(
            widget._daltonismEnum[index].type,
            style: context.textTheme.titleMedium,
          ),
          trailing:
              selectedIndex == index
                  ? const Icon(Icons.check)
                  : const SizedBox.shrink(),
          onTap: () {
            setState(() => selectedIndex = index);
            widget._onBlindnessSelected?.call(widget._daltonismEnum[index]);
          },
        );
      },
    );
  }
}
