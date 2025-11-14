import 'package:scoped_model/scoped_model.dart';
import 'package:scopemodel_architecture/enums/view_states.dart';

class BaseModel extends Model {
  ViewState _state = ViewState.Idle;
  ViewState get state => _state;

  void setState(ViewState viewState) {
    _state = viewState;
    notifyListeners();
  }
}
