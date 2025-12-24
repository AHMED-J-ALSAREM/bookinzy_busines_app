import 'package:flutter/material.dart';

class CustomSingleChildScrollView extends StatefulWidget {
  final List<Widget> children;
  final int chunkSize;

  const CustomSingleChildScrollView({
    super.key,
    required this.children,
    this.chunkSize = 20,
  });

  @override
  State<CustomSingleChildScrollView> createState() => _CustomSingleChildScrollViewState();
}

class _CustomSingleChildScrollViewState extends State<CustomSingleChildScrollView> {
  final ScrollController _scrollController = ScrollController();
  late List<Widget> _visibleChildren;
  int _currentMax = 0;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _currentMax = widget.chunkSize;
    _visibleChildren = widget.children.take(_currentMax).toList();

    _scrollController.addListener(() {
      if (_scrollController.position.pixels >= _scrollController.position.maxScrollExtent - 50) {
        _loadMoreItems();
      } else if (_scrollController.position.pixels <= 50 && _currentMax > widget.chunkSize) {
        _loadPreviousItems();
      }
    });
  }

  void _loadMoreItems() async {
    if (_isLoading || _currentMax >= widget.children.length) return;

    setState(() => _isLoading = true);

    await Future.delayed(Duration(milliseconds: 300)); // simulate delay (optional)

    setState(() {
      _currentMax = (_currentMax + widget.chunkSize).clamp(0, widget.children.length);
      _visibleChildren = widget.children.take(_currentMax).toList();
      _isLoading = false;
    });
  }

  void _loadPreviousItems() async {
    if (_isLoading || _currentMax <= widget.chunkSize) return;

    setState(() => _isLoading = true);

    await Future.delayed(Duration(milliseconds: 300)); // simulate delay (optional)

    setState(() {
      _currentMax = (_currentMax - widget.chunkSize).clamp(widget.chunkSize, widget.children.length);
      _visibleChildren = widget.children.take(_currentMax).toList();
      _isLoading = false;
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      controller: _scrollController,
      child: Column(
        children: [
          ..._visibleChildren,
          if (_isLoading)
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: CircularProgressIndicator(),
            ),
        ],
      ),
    );
  }
}
