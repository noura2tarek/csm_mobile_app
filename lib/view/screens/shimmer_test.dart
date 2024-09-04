import 'package:flutter/material.dart';
import '../widgets/loading_widgets/issue_loading_widget.dart';

class LoadingListPage extends StatefulWidget {
  const LoadingListPage({super.key});

  @override
  State<LoadingListPage> createState() => _LoadingListPageState();
}

class _LoadingListPageState extends State<LoadingListPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Loading List'),
      ),
      body: const Padding(
        padding:  EdgeInsets.all(8.0),
        child: IssueLoadingWidget(),
      ),
    );
  }
}

