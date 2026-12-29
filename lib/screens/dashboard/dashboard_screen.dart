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
        0 => _professionalHome(colors),
        1 => _professionalBookings(colors),
        2 => _professionalAvailability(colors),
        _ => _profilePage(colors, 'Professional profile', 'Manage your public service profile.'),
      };

  Widget _buildAdminPage(ColorScheme colors) => switch (_selectedIndex) {
        0 => _adminOverview(colors),
        1 => _adminVerification(colors),
        2 => _adminComplaints(colors),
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

  Widget _professionalHome(ColorScheme colors) => _scrollPage([
        _heading('Welcome, Dr. Aastha', 'Here is what is happening with your practice.'),
        const SizedBox(height: 20),
        Row(children: [
          Expanded(child: _metricCard(colors, 'Today', '4', Icons.event_available_outlined)),
          const SizedBox(width: 12),
          Expanded(child: _metricCard(colors, 'Pending', '2', Icons.pending_actions_outlined)),
        ]),
        const SizedBox(height: 20),
        _sectionTitle('Professional setup', 'Manage'),
        const SizedBox(height: 12),
        _setupCard(colors, Icons.badge_outlined, 'Legal license documents', 'Verified • Updated 12 Jun 2025'),
        _setupCard(colors, Icons.calendar_month_outlined, 'Schedule calendar', 'Available today from 10:00 AM'),
        const SizedBox(height: 12),
        _sectionTitle('Next booking', 'View bookings'),
        const SizedBox(height: 12),
        _appointmentCard(colors, 'Sagar Thapa', 'Today, 11:30 AM', 'Online consultation'),
      ]);

  Widget _professionalBookings(ColorScheme colors) => _scrollPage([
        _heading('Citizen bookings', 'Review requests and prepare for your appointments.'),
        const SizedBox(height: 20),
        _bookingRequest(colors, 'Sagar Thapa', 'Online consultation', 'Today, 11:30 AM', true),
        _bookingRequest(colors, 'Anita Gurung', 'In-person appointment', 'Tomorrow, 3:00 PM', false),
        _bookingRequest(colors, 'Bikash Rai', 'Online consultation', 'Friday, 9:30 AM', false),
      ]);

  Widget _professionalAvailability(ColorScheme colors) => _scrollPage([
        _heading('Availability', 'Set your schedule so citizens can book you.'),
        const SizedBox(height: 16),
        _setupCard(colors, Icons.badge_outlined, 'Legal license documents', '1 document verified'),
        _setupCard(colors, Icons.add_circle_outline, 'Add a license document', 'Upload your latest professional license'),
        const SizedBox(height: 16),
        _sectionTitle('This week', 'Edit schedule'),
        const SizedBox(height: 12),
        _scheduleRow(colors, 'Monday', '10:00 AM – 4:00 PM', true),
        _scheduleRow(colors, 'Tuesday', '10:00 AM – 4:00 PM', true),
        _scheduleRow(colors, 'Wednesday', 'Unavailable', false),
        _scheduleRow(colors, 'Thursday', '10:00 AM – 1:00 PM', true),
      ]);

  Widget _adminOverview(ColorScheme colors) => _scrollPage([
        _heading('Admin overview', 'Monitor trust, safety, and service quality.'),
        const SizedBox(height: 20),
        Row(children: [
          Expanded(child: _metricCard(colors, 'To verify', '08', Icons.verified_user_outlined)),
          const SizedBox(width: 12),
          Expanded(child: _metricCard(colors, 'Complaints', '03', Icons.report_problem_outlined)),
        ]),
        const SizedBox(height: 12),
        _metricCard(colors, 'Active professionals', '124', Icons.people_outline),
        const SizedBox(height: 20),
        _sectionTitle('Needs your attention', 'View all'),
        const SizedBox(height: 12),
        _setupCard(colors, Icons.verified_outlined, '8 professional profiles need verification', 'Review license documents'),
        _setupCard(colors, Icons.feedback_outlined, '3 citizen complaints are open', 'Respond to complaints'),
      ]);

  Widget _adminVerification(ColorScheme colors) => _scrollPage([
        _heading('Professional verification', 'Check submitted licenses before approval.'),
        const SizedBox(height: 20),
        _verificationCard(colors, 'Dr. Manish Koirala', 'General Physician', 'Medical Council license'),
        _verificationCard(colors, 'Adv. Priya Shrestha', 'Family Lawyer', 'Nepal Bar Association license'),
        _verificationCard(colors, 'Dr. Nisha Karki', 'Dermatologist', 'Medical Council license'),
      ]);

  Widget _adminComplaints(ColorScheme colors) => _scrollPage([
        _heading('Citizen complaints', 'Follow up on feedback and safety reports.'),
        const SizedBox(height: 20),
        _complaintCard(colors, 'Missed consultation', 'Sagar Thapa • 2 hours ago', 'High priority'),
        _complaintCard(colors, 'Incorrect service charge', 'Anita Gurung • Yesterday', 'Open'),
        _complaintCard(colors, 'Profile information update', 'Bikash Rai • 2 days ago', 'In review'),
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

  Widget _metricCard(ColorScheme colors, String label, String value, IconData icon) => Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(color: colors.primaryContainer, borderRadius: BorderRadius.circular(16)),
        child: Row(children: [
          Icon(icon, color: colors.primary, size: 28),
          const SizedBox(width: 12),
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(value, style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: colors.onPrimaryContainer)),
            Text(label, style: TextStyle(color: colors.onPrimaryContainer)),
          ]),
        ]),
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

  Widget _bookingRequest(ColorScheme colors, String name, String type, String time, bool isNew) => Card(
        margin: const EdgeInsets.only(bottom: 12),
        elevation: 0,
        color: colors.surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16), side: BorderSide(color: colors.outlineVariant)),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              Expanded(child: Text(name, style: Theme.of(context).textTheme.titleMedium)),
              if (isNew) _statusLabel(colors, 'New', colors.primaryContainer, colors.onPrimaryContainer),
            ]),
            const SizedBox(height: 8),
            Text('$type • $time', style: Theme.of(context).textTheme.bodyMedium),
            const SizedBox(height: 12),
            Row(children: [
              Expanded(child: OutlinedButton(onPressed: () {}, child: const Text('Decline'))),
              const SizedBox(width: 10),
              Expanded(child: ElevatedButton(onPressed: () {}, child: const Text('Accept'))),
            ]),
          ]),
        ),
      );

  Widget _scheduleRow(ColorScheme colors, String day, String time, bool available) => ListTile(
        contentPadding: EdgeInsets.zero,
        leading: Icon(available ? Icons.check_circle_outline : Icons.remove_circle_outline, color: available ? colors.primary : colors.outline),
        title: Text(day, style: const TextStyle(fontWeight: FontWeight.w600)),
        subtitle: Text(time),
        trailing: Switch(value: available, onChanged: (_) {}),
      );

  Widget _verificationCard(ColorScheme colors, String name, String service, String document) => Card(
        margin: const EdgeInsets.only(bottom: 12),
        elevation: 0,
        color: colors.surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16), side: BorderSide(color: colors.outlineVariant)),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(name, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 4),
            Text('$service\n$document', style: Theme.of(context).textTheme.bodyMedium),
            const SizedBox(height: 12),
            Row(children: [
              Expanded(child: OutlinedButton(onPressed: () {}, child: const Text('View document'))),
              const SizedBox(width: 10),
              Expanded(child: ElevatedButton(onPressed: () {}, child: const Text('Verify'))),
            ]),
          ]),
        ),
      );

  Widget _complaintCard(ColorScheme colors, String title, String subtitle, String status) => Card(
        margin: const EdgeInsets.only(bottom: 12),
        elevation: 0,
        color: colors.surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16), side: BorderSide(color: colors.outlineVariant)),
        child: ListTile(
          leading: Icon(Icons.report_problem_outlined, color: colors.error),
          title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
          subtitle: Text(subtitle),
          trailing: _statusLabel(colors, status, colors.errorContainer, colors.onErrorContainer),
        ),
      );

  Widget _statusLabel(ColorScheme colors, String text, Color background, Color foreground) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        decoration: BoxDecoration(color: background, borderRadius: BorderRadius.circular(20)),
        child: Text(text, style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: foreground)),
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
