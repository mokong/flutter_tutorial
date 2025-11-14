import 'package:flutter/material.dart';
import 'package:scoped_model/scoped_model.dart';
import 'package:scopemodel_architecture/enums/view_states.dart';
import 'package:scopemodel_architecture/models/home_model.dart';
import 'package:scopemodel_architecture/service_locator.dart';
import 'package:scopemodel_architecture/views/base_view.dart';
import 'package:scopemodel_architecture/views/success_view.dart';
import 'package:scopemodel_architecture/views/widgets/busy_overlay.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return BaseView<HomeModel>(
      builder: (context, child, model) => BusyOverlay(
        show: model.state == ViewState.Busy,
        child: Scaffold(
          body: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [_getBodyUi(model.state), Text(model.title)],
            ),
          ),
          floatingActionButton: FloatingActionButton(
            onPressed: () async {
              var whereToNavigate = await model.saveData();
              if (whereToNavigate) {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        SuccessView(title: "Passed in from home"),
                  ),
                );
              } else {
                // Navigator.push(
                //   context,
                //   MaterialPageRoute(builder: (context) => FailureView()),
                // );
              }
            },
          ),
        ),
      ),
    );
  }

  Widget _getBodyUi(ViewState state) {
    switch (state) {
      case ViewState.Busy:
        return CircularProgressIndicator();
      case ViewState.Retrieved:
      default:
        return Text('Done');
    }
  }
}
