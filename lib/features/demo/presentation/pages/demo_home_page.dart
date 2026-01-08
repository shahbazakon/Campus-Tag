import 'package:flutter/material.dart';

import '../../core/widgets/custom_app_bar.dart';
import '../../core/widgets/custom_bottom_sheets.dart';
import '../../core/widgets/custom_buttons.dart';
import '../../core/widgets/custom_cards.dart';
import '../../core/widgets/custom_dialogs.dart';
import '../../core/widgets/custom_navigation.dart';
import '../../core/widgets/custom_text_fields.dart';
import '../../core/widgets/error_widget.dart';
import '../../core/widgets/loading_widget.dart';
import '../../core/widgets/state_wrapper.dart';

class DemoHomePage extends StatefulWidget {
  const DemoHomePage({super.key});

  @override
  State<DemoHomePage> createState() => _DemoHomePageState();
}

class _DemoHomePageState extends State<DemoHomePage> {
  int _navIndex = 0;
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _searchController = TextEditingController();
  final TextEditingController _dateController = TextEditingController();
  bool _isLoading = false;
  bool _hasError = false;
  bool _isEmpty = false;

  @override
  void dispose() {
    _nameController.dispose();
    _searchController.dispose();
    _dateController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: const Text('Demo Home')),
      drawer: DrawerMenu(
        userName: 'Jane Doe',
        userEmail: 'jane.doe@example.com',
        menuItems: <DrawerItem>[
          DrawerItem(
            icon: Icons.home,
            label: 'Home',
            onTap: () => Navigator.pop(context),
          ),
        ],
        onLogout: () => Navigator.pop(context),
      ),
      body: StateWrapper(
        isLoading: _isLoading,
        hasError: _hasError,
        isEmpty: _isEmpty,
        errorMessage: 'Demo error message',
        onRetry: () => setState(() => _hasError = false),
        emptyTitle: 'No students',
        emptySubtitle: 'Pull to refresh to try again',
        child: _buildContent(context),
      ),
      bottomNavigationBar: BottomNavBar(
        currentIndex: _navIndex,
        onTap: (index) => setState(() => _navIndex = index),
        items: const <BottomNavItem>[
          BottomNavItem(icon: Icons.dashboard, label: 'Dashboard'),
          BottomNavItem(icon: Icons.people, label: 'Students', badge: '3'),
          BottomNavItem(icon: Icons.settings, label: 'Settings'),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showBottomSheet,
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildContent(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          const Text('Buttons'),
          const SizedBox(height: 8),
          PrimaryButton(text: 'Primary', onPressed: () {}),
          const SizedBox(height: 8),
          SecondaryButton(text: 'Secondary', onPressed: () {}),
          const SizedBox(height: 8),
          IconTextButton(text: 'With Icon', icon: Icons.send, onPressed: () {}),
          const SizedBox(height: 16),
          const Text('Text Fields'),
          const SizedBox(height: 8),
          CustomTextField(
            controller: _nameController,
            label: 'Name',
            hint: 'Enter name',
          ),
          const SizedBox(height: 8),
          SearchTextField(onChanged: (value) => _searchController.text = value),
          const SizedBox(height: 8),
          DatePickerField(controller: _dateController, label: 'Date'),
          const SizedBox(height: 16),
          const Text('Cards'),
          const SizedBox(height: 8),
          StudentCard(
            name: 'John Smith',
            rollNumber: '1234',
            attendance: 92,
            onTap: () {},
          ),
          const SizedBox(height: 8),
          const InfoCard(
            title: 'Total Students',
            value: '120',
            icon: Icons.people,
          ),
          const SizedBox(height: 8),
          EmptyStateCard(
            title: 'No classes',
            message: 'Create your first class to get started',
          ),
          const SizedBox(height: 16),
          const Text('States'),
          const SizedBox(height: 8),
          const LoadingWidget(message: 'Loading data...'),
          const SizedBox(height: 8),
          ErrorDisplayWidget(message: 'Unable to load data', onRetry: () {}),
          const SizedBox(height: 8),
          const EmptyStateWidget(title: 'Empty', subtitle: 'Nothing to show'),
          const SizedBox(height: 16),
          const Text('Dialogs & Bottom Sheets'),
          const SizedBox(height: 8),
          PrimaryButton(
            text: 'Show Dialog',
            onPressed: () => _showDialog(context),
          ),
        ],
      ),
    );
  }

  Future<void> _showDialog(BuildContext context) async {
    final result = await showConfirmDialog(
      context: context,
      title: 'Confirm',
      message: 'Do you want to continue?',
    );
    if (result == true && mounted) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Confirmed')));
    }
  }

  Future<void> _showBottomSheet() {
    return showOptionsBottomSheet(
      context: context,
      title: 'Actions',
      options: const <OptionItem>[
        OptionItem(icon: Icons.upload, label: 'Import'),
        OptionItem(icon: Icons.download, label: 'Export'),
      ],
      onOptionSelected: (option) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Selected: ${option.label}')));
      },
    );
  }
}
