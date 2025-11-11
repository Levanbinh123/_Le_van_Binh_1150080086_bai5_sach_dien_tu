import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodel/book_viewmodel.dart';

class BookReaderScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Consumer<BookViewModel>(
      builder: (context, vm, _) {
        if (vm.pages.isEmpty) {
          return Scaffold(body: Center(child: CircularProgressIndicator()));
        }

        return Scaffold(
          backgroundColor: vm.backgroundColor,
          appBar: AppBar(title: Text("Sách điện tử")),
          body: PageView.builder(
            controller: PageController(initialPage: vm.currentPage),
            onPageChanged: vm.goToPage,
            itemCount: vm.pages.length,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.all(16.0),
                child: Text(
                  vm.pages[index].content,
                  style: TextStyle(fontSize: vm.fontSize),
                ),
              );
            },
          ),
          bottomNavigationBar: BottomAppBar(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                IconButton(
                  icon: Icon(Icons.format_size),
                  onPressed: () => vm.setFontSize(vm.fontSize + 2),
                ),
                IconButton(
                  icon: Icon(Icons.format_size_outlined),
                  onPressed: () => vm.setFontSize(vm.fontSize - 2),
                ),
                IconButton(
                  icon: Icon(Icons.brightness_6),
                  onPressed: () => vm.setBackgroundColor(
                      vm.backgroundColor == Colors.white ? Colors.black : Colors.white),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
