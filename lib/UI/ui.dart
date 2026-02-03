import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../base/base_scaffold.dart';
import '../presenter/viewmodel.dart';

class ListViewUI extends ConsumerStatefulWidget {
  const ListViewUI({super.key});

  @override
  ConsumerState<ListViewUI> createState() => _ListViewUIState();
}

class _ListViewUIState extends ConsumerState<ListViewUI> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(userViewModelProvider.notifier).fetchAllUsers();
    });
  }

  @override
  Widget build(BuildContext context) {
    final viewModelState = ref.watch(userViewModelProvider);
    final viewModelNotifier = ref.read(userViewModelProvider.notifier);
    final data = viewModelState.data;
    final hasData = data != null && data.isNotEmpty;
    final error = viewModelState.error;
    final errorMessage = error?.description?.isNotEmpty == true
        ? error?.description
        : error?.error;

    return BaseScaffold(
      viewModel: userViewModelProvider,
      color: Colors.white60,
      appBar: AppBar(
        title: const Text('Users List'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              viewModelNotifier.fetchAllUsers();
            },
            tooltip: 'Refresh',
          ),
        ],
      ),
      body: error != null
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    errorMessage ?? 'Something went wrong',
                    style: const TextStyle(fontSize: 18),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton.icon(
                    onPressed: () {
                      viewModelNotifier.fetchAllUsers();
                    },
                    icon: const Icon(Icons.refresh),
                    label: const Text('Retry'),
                  ),
                ],
              ),
            )
          : hasData
              ? ListView.builder(
                  itemCount: data.length,
                  itemBuilder: (context, index) {
                    final userData = data[index];
                    return ListTile(
                      title: Text(
                        userData.title,
                        style: const TextStyle(fontWeight: FontWeight.w400),
                      ),
                      subtitle: Text('Completed: ${userData.completed}'),
                      trailing: Text('ID: ${userData.id}'),
                      leading: Icon(
                        userData.completed
                            ? Icons.check_circle
                            : Icons.radio_button_unchecked,
                        color: userData.completed ? Colors.green : Colors.grey,
                      ),
                      shape: Border.all(color: Colors.blueGrey),
                    );
                  },
                )
              : Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        'No data available.',
                        style: TextStyle(fontSize: 18),
                      ),
                      const SizedBox(height: 20),
                      ElevatedButton.icon(
                        onPressed: () {
                          viewModelNotifier.fetchAllUsers();
                        },
                        icon: const Icon(Icons.download),
                        label: const Text('Fetch Users'),
                      ),
                    ],
                  ),
                ),
    );
  }
}
