import 'package:material_ui/material_ui.dart';

enum DashboardRole { citizen, professional, admin }

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key, this.initialRole = DashboardRole.citizen});

  final DashboardRole initialRole;

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  late DashboardRole _role;
  int _selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    _role = widget.initialRole;
  }

  String get _roleName => switch (_role) {
        DashboardRole.citizen => 'Citizen',
        DashboardRole.professional => 'Professional',
        DashboardRole.admin => 'Admin',
      };

  List<String> get _labels => switch (_role) {
        DashboardRole.citizen => ['Home', 'Professionals', 'Bookings', 'Profile'],
        DashboardRole.professional => ['Home', 'Bookings', 'Availability', 'Profile'],
        DashboardRole.admin => ['Overview', 'Verification', 'Complaints', 'Profile'],
      };

  List<IconData> get _icons => switch (_role) {
        DashboardRole.citizen => [Icons.home_outlined, Icons.people_outline, Icons.calendar_month_outlined, Icons.person_outline],
        DashboardRole.professional => [Icons.home_outlined, Icons.event_note_outlined, Icons.schedule_outlined, Icons.person_outline],
        DashboardRole.admin => [Icons.dashboard_outlined, Icons.verified_user_outlined, Icons.report_problem_outlined, Icons.person_outline],
      };

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(_roleName),
        backgroundColor: colors.primary,
        foregroundColor: colors.onPrimary,
        actions: [
          PopupMenuButton<DashboardRole>(
            tooltip: 'Preview another dashboard',
            icon: const Icon(Icons.swap_horiz_rounded),
            onSelected: (role) => setState(() {
              _role = role;
              _selectedIndex = 0;
            }),
            itemBuilder: (context) => [
              for (final role in DashboardRole.values)
                PopupMenuItem(value: role, child: Text(_roleLabel(role))),
            ],
          ),
        ],
      ),
      body: SafeArea(child: _buildPage(colors)),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        elevation: 12,
        items: [
          for (var index = 0; index < _labels.length; index++)
            BottomNavigationBarItem(
              icon: Icon(_icons[index]),
              activeIcon: Icon(_activeIcon(index)),
              label: _labels[index],
            ),
        ],
        backgroundColor: colors.primaryContainer,
        selectedItemColor: colors.onPrimaryContainer,
        unselectedItemColor: colors.onSurfaceVariant,
        currentIndex: _selectedIndex,
        onTap: (index) => setState(() => _selectedIndex = index),
      ),
    );
  }

  IconData _activeIcon(int index) {
    if (index == 0) return Icons.home_rounded;
    if (index == 3) return Icons.person_rounded;
    return _icons[index];
  }

  String _roleLabel(DashboardRole role) => switch (role) {
        DashboardRole.citizen => 'Citizen dashboard',
        DashboardRole.professional => 'Professional dashboard',
        DashboardRole.admin => 'Admin dashboard',
      };

  Widget _buildPage(ColorScheme colors) {
    switch (_role) {
      case DashboardRole.citizen:
        return _buildCitizenPage(colors);
      case DashboardRole.professional:
        return _buildProfessionalPage(colors);
      case DashboardRole.admin:
        return _buildAdminPage(colors);
    }
  }

  Widget _buildCitizenPage(ColorScheme colors) => switch (_selectedIndex) {
        0 => _citizenHome(colors),
        1 => _citizenProfessionals(colors),
        2 => _citizenBookings(colors),
        _ => _profilePage(colors, 'Citizen profile', 'Manage your account and requests.'),
      };

  Widget _buildProfessionalPage(ColorScheme colors) => switch (_selectedIndex) {
        0 => _scrollPage([_heading(_labels[_selectedIndex], _roleName)]),
        1 => _scrollPage([_heading(_labels[_selectedIndex], _roleName)]),
        2 => _scrollPage([_heading(_labels[_selectedIndex], _roleName)]),
        _ => _profilePage(colors, 'Professional profile', 'Manage your public service profile.'),
      };

  Widget _buildAdminPage(ColorScheme colors) => switch (_selectedIndex) {
        0 => _scrollPage([_heading(_labels[_selectedIndex], _roleName)]),
        1 => _scrollPage([_heading(_labels[_selectedIndex], _roleName)]),
        2 => _scrollPage([_heading(_labels[_selectedIndex], _roleName)]),
        _ => _profilePage(colors, 'Admin profile', 'Manage the NagarikSewa Sanjal workspace.'),
      };

  Widget _citizenHome(ColorScheme colors) => _scrollPage([
        _heading('Good morning, Sagar', 'Find the right professional for your needs.'),
        const SizedBox(height: 20),
        _searchBox(colors, 'Search doctors, lawyers, and services'),
        const SizedBox(height: 20),
        _sectionTitle('Quick actions', 'See all'),
        const SizedBox(height: 12),
        Row(children: [
          Expanded(child: _actionCard(colors, Icons.video_call_outlined, 'Online consultation')),
          const SizedBox(width: 12),
          Expanded(child: _actionCard(colors, Icons.calendar_month_outlined, 'Book appointment')),
        ]),
        const SizedBox(height: 24),
        _sectionTitle('Recommended professionals', 'View all'),
        const SizedBox(height: 12),
        _professionalCard(colors, 'Dr. Aastha Sharma', 'General Physician', 'Rs. 800 / visit', Icons.medical_services_outlined),
        _professionalCard(colors, 'Adv. Rohan Adhikari', 'Property Lawyer', 'Rs. 1,500 / consultation', Icons.gavel_outlined),
        const SizedBox(height: 12),
        _sectionTitle('Upcoming appointment', 'Details'),
        const SizedBox(height: 12),
        _appointmentCard(colors, 'Dr. Aastha Sharma', 'Tomorrow, 10:30 AM', 'Online consultation'),
      ]);

  Widget _citizenProfessionals(ColorScheme colors) => _scrollPage([
        _heading('Find a professional', 'Connect with verified doctors and lawyers.'),
        const SizedBox(height: 16),
        _searchBox(colors, 'Search by name or service'),
        const SizedBox(height: 16),
        Wrap(spacing: 8, children: [
          _filterChip(colors, 'All', true),
          _filterChip(colors, 'Doctors', false),
          _filterChip(colors, 'Lawyers', false),
        ]),
        const SizedBox(height: 20),
        _professionalCard(colors, 'Dr. Aastha Sharma', 'General Physician', 'Rs. 800 / visit', Icons.medical_services_outlined),
        _professionalCard(colors, 'Adv. Rohan Adhikari', 'Property Lawyer', 'Rs. 1,500 / consultation', Icons.gavel_outlined),
        _professionalCard(colors, 'Dr. Nisha Karki', 'Dermatologist', 'Rs. 1,200 / visit', Icons.health_and_safety_outlined),
      ]);

  Widget _citizenBookings(ColorScheme colors) => _scrollPage([
        _heading('My bookings', 'Keep track of appointments and consultations.'),
        const SizedBox(height: 20),
        _appointmentCard(colors, 'Dr. Aastha Sharma', 'Tomorrow, 10:30 AM', 'Online consultation'),
        _appointmentCard(colors, 'Adv. Rohan Adhikari', 'Friday, 2:00 PM', 'Office appointment'),
        _emptyState(colors, Icons.history, 'Past appointments will appear here.'),
      ]);

  Widget _profilePage(ColorScheme colors, String title, String subtitle) => _scrollPage([
        _heading(title, subtitle),
        const SizedBox(height: 20),
        _setupCard(colors, Icons.person_outline, 'Personal information', 'Name, email, and phone number'),
        _setupCard(colors, Icons.notifications_none, 'Notifications', 'Manage booking and update alerts'),
        _setupCard(colors, Icons.help_outline, 'Help and support', 'Contact the NagarikSewa team'),
      ]);

  Widget _scrollPage(List<Widget> children) => SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: children),
      );

  Widget _heading(String title, String subtitle) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: Theme.of(context).textTheme.headlineMedium),
          const SizedBox(height: 6),
          Text(subtitle, style: Theme.of(context).textTheme.bodyMedium),
        ],
      );

  Widget _searchBox(ColorScheme colors, String hint) => TextField(
        decoration: InputDecoration(
          hintText: hint,
          prefixIcon: Icon(Icons.search, color: colors.primary),
          filled: true,
          fillColor: colors.surface,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide(color: colors.outlineVariant),
          ),
        ),
      );

  Widget _sectionTitle(String title, String action) => Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: Theme.of(context).textTheme.titleMedium),
          Text(action, style: TextStyle(color: Theme.of(context).colorScheme.primary, fontWeight: FontWeight.w600)),
        ],
      );

  Widget _actionCard(ColorScheme colors, IconData icon, String label) => Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(color: colors.primaryContainer, borderRadius: BorderRadius.circular(16)),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Icon(icon, color: colors.primary, size: 28),
          const SizedBox(height: 16),
          Text(label, style: TextStyle(color: colors.onPrimaryContainer, fontWeight: FontWeight.w600)),
        ]),
      );

  Widget _professionalCard(ColorScheme colors, String name, String service, String charge, IconData icon) => Card(
        margin: const EdgeInsets.only(bottom: 12),
        elevation: 0,
        color: colors.surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16), side: BorderSide(color: colors.outlineVariant)),
        child: ListTile(
          contentPadding: const EdgeInsets.all(12),
          leading: CircleAvatar(backgroundColor: colors.primaryContainer, child: Icon(icon, color: colors.primary)),
          title: Text(name, style: Theme.of(context).textTheme.titleMedium),
          subtitle: Text('$service\n$charge'),
          isThreeLine: true,
          trailing: Icon(Icons.chevron_right, color: colors.outline),
        ),
      );

  Widget _appointmentCard(ColorScheme colors, String name, String time, String type) => Card(
        margin: const EdgeInsets.only(bottom: 12),
        elevation: 0,
        color: colors.secondaryContainer,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: ListTile(
          leading: Icon(Icons.event_available_outlined, color: colors.secondary),
          title: Text(name, style: const TextStyle(fontWeight: FontWeight.w600)),
          subtitle: Text('$time\n$type'),
          isThreeLine: true,
          trailing: Icon(Icons.chevron_right, color: colors.onSecondaryContainer),
        ),
      );

  Widget _setupCard(ColorScheme colors, IconData icon, String title, String subtitle) => Card(
        margin: const EdgeInsets.only(bottom: 12),
        elevation: 0,
        color: colors.surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16), side: BorderSide(color: colors.outlineVariant)),
        child: ListTile(
          leading: Icon(icon, color: colors.primary),
          title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
          subtitle: Text(subtitle),
          trailing: Icon(Icons.chevron_right, color: colors.outline),
        ),
      );

  Widget _filterChip(ColorScheme colors, String label, bool selected) => FilterChip(
        label: Text(label),
        selected: selected,
        onSelected: (_) {},
        selectedColor: colors.primaryContainer,
        checkmarkColor: colors.primary,
      );

  Widget _emptyState(ColorScheme colors, IconData icon, String message) => Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(children: [
            Icon(icon, size: 48, color: colors.outline),
            const SizedBox(height: 12),
            Text(message, textAlign: TextAlign.center, style: Theme.of(context).textTheme.bodyMedium),
          ]),
        ),
      );
}
