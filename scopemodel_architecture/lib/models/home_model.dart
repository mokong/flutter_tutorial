import 'package:scopemodel_architecture/enums/view_states.dart';
import 'package:scopemodel_architecture/models/base_model.dart';
import 'package:scopemodel_architecture/service_locator.dart';
import 'package:scopemodel_architecture/services/storage_service.dart';

class HomeModel extends BaseModel {
  StorageService storageService = locator<StorageService>();

  String title = 'Home Model';
  Future<bool> saveData() async {
    setState(ViewState.Busy);
    setTitle("Saving Data...");
    await storageService.saveData();
    setTitle("Data Saved!");
    setState(ViewState.Retrieved);

    return true;
  }

  void setTitle(String newTitle) {
    title = newTitle;
    notifyListeners();
  }
}
