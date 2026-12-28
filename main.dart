import 'package:flutter/material.dart';

void main() {
  runApp(const FieldServiceApp());
}

// ==========================================
// 1. DATA MODEL (Matches practice-data.csv)
// ==========================================
class BookingRecord {
  final String bookingId;
  final String service;
  final String slot;
  String status; // pending, open, closed, cancelled
  final String technician;

  BookingRecord({
    required this.bookingId,
    required this.service,
    required this.slot,
    required this.status,
    required this.technician,
  });
}

// Exact 24 records from practice-data (1).csv
List<BookingRecord> initialPracticeData() {
  return [
    BookingRecord(bookingId: 'BOOKING-0001', service: 'Installation', slot: '09:00', status: 'pending', technician: 'Tech-B'),
    BookingRecord(bookingId: 'BOOKING-0002', service: 'Repair', slot: '14:00', status: 'pending', technician: 'Tech-A'),
    BookingRecord(bookingId: 'BOOKING-0003', service: 'Installation', slot: '14:00', status: 'closed', technician: 'Tech-B'),
    BookingRecord(bookingId: 'BOOKING-0004', service: 'Consultation', slot: '10:30', status: 'pending', technician: 'Tech-B'),
    BookingRecord(bookingId: 'BOOKING-0005', service: 'Installation', slot: '09:00', status: 'pending', technician: 'Tech-B'),
    BookingRecord(bookingId: 'BOOKING-0006', service: 'Installation', slot: '14:00', status: 'open', technician: 'Tech-A'),
    BookingRecord(bookingId: 'BOOKING-0007', service: 'Consultation', slot: '09:00', status: 'pending', technician: 'Tech-B'),
    BookingRecord(bookingId: 'BOOKING-0008', service: 'Repair', slot: '14:00', status: 'pending', technician: 'Tech-C'),
    BookingRecord(bookingId: 'BOOKING-0009', service: 'Consultation', slot: '10:30', status: 'closed', technician: 'Tech-B'),
    BookingRecord(bookingId: 'BOOKING-0010', service: 'Installation', slot: '09:00', status: 'pending', technician: 'Tech-B'),
    BookingRecord(bookingId: 'BOOKING-0011', service: 'Repair', slot: '09:00', status: 'closed', technician: 'Tech-B'),
    BookingRecord(bookingId: 'BOOKING-0012', service: 'Consultation', slot: '09:00', status: 'closed', technician: 'Tech-C'),
    BookingRecord(bookingId: 'BOOKING-0013', service: 'Consultation', slot: '10:30', status: 'open', technician: 'Tech-C'),
    BookingRecord(bookingId: 'BOOKING-0014', service: 'Installation', slot: '10:30', status: 'closed', technician: 'Tech-C'),
    BookingRecord(bookingId: 'BOOKING-0015', service: 'Consultation', slot: '09:00', status: 'closed', technician: 'Tech-C'),
    BookingRecord(bookingId: 'BOOKING-0016', service: 'Installation', slot: '09:00', status: 'pending', technician: 'Tech-A'),
    BookingRecord(bookingId: 'BOOKING-0017', service: 'Consultation', slot: '14:00', status: 'closed', technician: 'Tech-A'),
    BookingRecord(bookingId: 'BOOKING-0018', service: 'Repair', slot: '09:00', status: 'closed', technician: 'Tech-C'),
    BookingRecord(bookingId: 'BOOKING-0019', service: 'Installation', slot: '10:30', status: 'closed', technician: 'Tech-A'),
    BookingRecord(bookingId: 'BOOKING-0020', service: 'Installation', slot: '10:30', status: 'closed', technician: 'Tech-C'),
    BookingRecord(bookingId: 'BOOKING-0021', service: 'Installation', slot: '09:00', status: 'pending', technician: 'Tech-B'),
    BookingRecord(bookingId: 'BOOKING-0022', service: 'Repair', slot: '10:30', status: 'open', technician: 'Tech-A'),
    BookingRecord(bookingId: 'BOOKING-0023', service: 'Consultation', slot: '14:00', status: 'closed', technician: 'Tech-A'),
    BookingRecord(bookingId: 'BOOKING-0024', service: 'Consultation', slot: '09:00', status: 'pending', technician: 'Tech-B'),
  ];
}

// ==========================================
// 2. MAIN APP
// ==========================================
class FieldServiceApp extends StatelessWidget {
  const FieldServiceApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Field Service Booking',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF0F172A)),
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF8FAFC),
      ),
      home: const BookingListScreen(),
    );
  }
}

// ==========================================
// 3. LIST SCREEN (All 24 practice-data records)
// ==========================================
class BookingListScreen extends StatefulWidget {
  const BookingListScreen({super.key});

  @override
  State<BookingListScreen> createState() => _BookingListScreenState();
}

class _BookingListScreenState extends State<BookingListScreen> {
  final List<BookingRecord> _bookings = initialPracticeData();
  String _selectedFilter = 'all';
  String _searchQuery = '';

  Color _statusColor(String status) {
    switch (status) {
      case 'pending':
        return Colors.orange;
      case 'open':
        return Colors.blue;
      case 'closed':
        return Colors.green;
      case 'cancelled':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  void _addNewBooking(BookingRecord record) {
    setState(() {
      _bookings.insert(0, record);
    });
  }

  void _cancelBooking(String bookingId) {
    setState(() {
      final idx = _bookings.indexWhere((b) => b.bookingId == bookingId);
      if (idx != -1 && _bookings[idx].status != 'closed') {
        _bookings[idx].status = 'cancelled';
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final filtered = _bookings.where((b) {
      final matchesFilter =
          _selectedFilter == 'all' || b.status == _selectedFilter;
      final q = _searchQuery.toLowerCase();
      final matchesSearch = b.bookingId.toLowerCase().contains(q) ||
          b.service.toLowerCase().contains(q) ||
          b.technician.toLowerCase().contains(q);
      return matchesFilter && matchesSearch;
    }).toList();

    final filters = ['all', 'pending', 'open', 'closed', 'cancelled'];

    return Scaffold(
      appBar: AppBar(
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Field Service Bookings',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 19),
            ),
            Text(
              'practice-data.csv (24 synthetic records)',
              style: TextStyle(fontSize: 12, color: Colors.grey),
            ),
          ],
        ),
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => NewBookingScreen(
                existingCount: _bookings.length,
                onBookingCreated: _addNewBooking,
              ),
            ),
          );
        },
        icon: const Icon(Icons.add),
        label: const Text('New Booking'),
      ),
      body: Column(
        children: [
          Container(
            color: Colors.white,
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
            child: Column(
              children: [
                TextField(
                  onChanged: (val) => setState(() => _searchQuery = val),
                  decoration: InputDecoration(
                    hintText: 'Search ID, service, technician...',
                    prefixIcon: const Icon(Icons.search),
                    filled: true,
                    fillColor: const Color(0xFFF1F5F9),
                    contentPadding: const EdgeInsets.symmetric(vertical: 0),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: filters.map((f) {
                      final isSelected = _selectedFilter == f;
                      return Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: ChoiceChip(
                          label: Text(f.toUpperCase()),
                          selected: isSelected,
                          onSelected: (_) =>
                              setState(() => _selectedFilter = f),
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: filtered.isEmpty
                ? const Center(child: Text('No matching bookings found.'))
                : ListView.builder(
              padding: const EdgeInsets.all(14),
              itemCount: filtered.length,
              itemBuilder: (context, index) {
                final item = filtered[index];
                final color = _statusColor(item.status);
                return Card(
                  color: Colors.white,
                  elevation: 0,
                  margin: const EdgeInsets.only(bottom: 10),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                    side: BorderSide(color: Colors.grey.shade200),
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 8),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => BookingDetailScreen(
                            booking: item,
                            onCancel: _cancelBooking,
                          ),
                        ),
                      );
                    },
                    title: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          item.bookingId,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 3),
                          decoration: BoxDecoration(
                            color: color.withOpacity(0.12),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            item.status,
                            style: TextStyle(
                              color: color,
                              fontWeight: FontWeight.bold,
                              fontSize: 12,
                            ),
                          ),
                        ),
                      ],
                    ),
                    subtitle: Padding(
                      padding: const EdgeInsets.only(top: 6),
                      child: Text(
                        '${item.service}  •  Slot: ${item.slot}  •  ${item.technician}',
                        style: TextStyle(color: Colors.grey.shade700),
                      ),
                    ),
                    trailing: const Icon(Icons.chevron_right),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

// ==========================================
// 4. DETAIL SCREEN
// ==========================================
class BookingDetailScreen extends StatelessWidget {
  final BookingRecord booking;
  final Function(String) onCancel;

  const BookingDetailScreen({
    super.key,
    required this.booking,
    required this.onCancel,
  });

  Color _statusColor(String status) {
    switch (status) {
      case 'pending':
        return Colors.orange;
      case 'open':
        return Colors.blue;
      case 'closed':
        return Colors.green;
      case 'cancelled':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    final canCancel = booking.status == 'pending' || booking.status == 'open';
    final color = _statusColor(booking.status);

    return Scaffold(
      appBar: AppBar(title: const Text('Booking Details')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              color: Colors.white,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
                side: BorderSide(color: Colors.grey.shade200),
              ),
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  children: [
                    _row('booking_id', booking.bookingId, bold: true),
                    const Divider(height: 24),
                    _row('service', booking.service),
                    const SizedBox(height: 12),
                    _row('slot', booking.slot),
                    const SizedBox(height: 12),
                    _row('technician', booking.technician),
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('status',
                            style: TextStyle(color: Colors.grey.shade700)),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 4),
                          decoration: BoxDecoration(
                            color: color.withOpacity(0.14),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            booking.status,
                            style: TextStyle(
                              color: color,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const Spacer(),
            if (canCancel)
              SizedBox(
                width: double.infinity,
                height: 50,
                child: FilledButton.tonalIcon(
                  style: FilledButton.styleFrom(
                    backgroundColor: Colors.red.shade50,
                    foregroundColor: Colors.red.shade700,
                  ),
                  icon: const Icon(Icons.cancel_outlined),
                  label: const Text('Cancel Booking'),
                  onPressed: () {
                    onCancel(booking.bookingId);
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (_) => ConfirmationScreen(
                          title: 'Booking Cancelled',
                          message:
                          '${booking.bookingId} has been updated to cancelled state.',
                          booking: booking,
                          isCancelled: true,
                        ),
                      ),
                    );
                  },
                ),
              )
            else
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Colors.grey.shade200,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  'This booking is in terminal state (${booking.status}) and cannot be cancelled.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.grey.shade800),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _row(String label, String value, {bool bold = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: TextStyle(color: Colors.grey.shade700)),
        Text(
          value,
          style: TextStyle(
            fontWeight: bold ? FontWeight.bold : FontWeight.w600,
            fontSize: bold ? 16 : 14,
          ),
        ),
      ],
    );
  }
}

// ==========================================
// 5. NEW BOOKING FORM (Validation Test)
// ==========================================
class NewBookingScreen extends StatefulWidget {
  final int existingCount;
  final Function(BookingRecord) onBookingCreated;

  const NewBookingScreen({
    super.key,
    required this.existingCount,
    required this.onBookingCreated,
  });

  @override
  State<NewBookingScreen> createState() => _NewBookingScreenState();
}

class _NewBookingScreenState extends State<NewBookingScreen> {
  String? _selectedService;
  String _selectedSlot = '09:00';
  String _selectedTech = 'Tech-A';

  final _services = ['Installation', 'Repair', 'Consultation'];
  final _slots = ['09:00', '10:30', '14:00'];
  final _techs = ['Tech-A', 'Tech-B', 'Tech-C'];

  void _submit() {
    if (_selectedService == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select a service first!')),
      );
      return;
    }

    final newId =
        'BOOKING-${(widget.existingCount + 1).toString().padLeft(4, '0')}';
    final record = BookingRecord(
      bookingId: newId,
      service: _selectedService!,
      slot: _selectedSlot,
      status: 'pending',
      technician: _selectedTech,
    );

    widget.onBookingCreated(record);

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => ConfirmationScreen(
          title: 'Booking Confirmed!',
          message: 'New synthetic booking created in pending state.',
          booking: record,
          isCancelled: false,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('New Booking')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Service',
                style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            DropdownButtonFormField<String>(
              value: _selectedService,
              hint: const Text('Select a service'),
              items: _services
                  .map((s) => DropdownMenuItem(value: s, child: Text(s)))
                  .toList(),
              onChanged: (val) => setState(() => _selectedService = val),
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 18),
            const Text('Slot', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Wrap(
              spacing: 10,
              children: _slots.map((slot) {
                return ChoiceChip(
                  label: Text(slot),
                  selected: _selectedSlot == slot,
                  onSelected: (_) => setState(() => _selectedSlot = slot),
                );
              }).toList(),
            ),
            const SizedBox(height: 18),
            const Text('Technician',
                style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Wrap(
              spacing: 10,
              children: _techs.map((tech) {
                return ChoiceChip(
                  label: Text(tech),
                  selected: _selectedTech == tech,
                  onSelected: (_) => setState(() => _selectedTech = tech),
                );
              }).toList(),
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              height: 52,
              child: FilledButton(
                onPressed: _submit,
                child: const Text('Confirm Booking'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ==========================================
// 6. CONFIRMATION SCREEN
// ==========================================
class ConfirmationScreen extends StatelessWidget {
  final String title;
  final String message;
  final BookingRecord booking;
  final bool isCancelled;

  const ConfirmationScreen({
    super.key,
    required this.title,
    required this.message,
    required this.booking,
    required this.isCancelled,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                isCancelled ? Icons.cancel : Icons.check_circle,
                color: isCancelled ? Colors.red : Colors.green,
                size: 88,
              ),
              const SizedBox(height: 16),
              Text(
                title,
                style:
                const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Text(
                message,
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey.shade700, fontSize: 15),
              ),
              const SizedBox(height: 20),
              Card(
                color: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                  side: BorderSide(color: Colors.grey.shade200),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      Text(booking.bookingId,
                          style: const TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 16)),
                      const SizedBox(height: 6),
                      Text(
                          '${booking.service}  •  ${booking.slot}  •  ${booking.technician}'),
                      const SizedBox(height: 4),
                      Text('Status: ${booking.status}',
                          style: const TextStyle(fontWeight: FontWeight.w600)),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 32),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: FilledButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Back to Bookings List'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}