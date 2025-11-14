import 'package:flutter/material.dart';
import 'package:scoped_model/scoped_model.dart';
import 'package:scopemodel_architecture/service_locator.dart';

class BaseView<T extends Model> extends StatefulWidget {
  final ScopedModelDescendantBuilder<T> _builder;
  final Function(T)? onModelReadsy;
  const BaseView({
    required ScopedModelDescendantBuilder<T> builder,
    this.onModelReadsy,
  }) : _builder = builder;

  @override
  _BaseViewState<T> createState() => _BaseViewState<T>();
}

class _BaseViewState<T extends Model> extends State<BaseView<T>> {
  T _model = locator<T>();

  @override
  void initState() {
    if (widget.onModelReadsy != null) {
      widget.onModelReadsy!(_model);
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return ScopedModel<T>(
      model: _model,
      child: ScopedModelDescendant<T>(
        builder: widget._builder,
        child: Container(color: Colors.red),
      ),
    );
  }
}
