import 'package:scopemodel_architecture/enums/view_states.dart';
import 'package:scopemodel_architecture/models/base_model.dart';

class SuccessModel extends BaseModel {
  String title = 'no text yet';

  Future fetchDuplicatedText(String text) async {
    setState(ViewState.Busy);
    await Future.delayed(Duration(seconds: 2));
    title = '$text $text';
    setState(ViewState.Retrieved);
  }
}
