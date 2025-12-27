import 'package:flutter/material.dart';
import '../../utils/theme.dart';
import '../mockdata/mockdata.dart';
import '../models/child.dart';

class AllChildrenList extends StatefulWidget {
  @override
  _AllChildrenListState createState() => _AllChildrenListState();
}

class _AllChildrenListState extends State<AllChildrenList> {
  String _selectedFilter = 'All';
  String _selectedRoom = 'All Rooms';
  List<Child> _filteredChildren = mockChildren;

  final List<String> _filters = ['All', 'Checked In', 'Checked Out', ];
  final List<String> _rooms = ['All Rooms', 'Room A', 'Room B', 'Room C'];

  @override
  void initState() {
    super.initState();
    _filterChildren();
  }

  void _filterChildren() {
    setState(() {
      _filteredChildren = mockChildren.where((child) {
        bool filterMatch = true;
        bool roomMatch = true;

        // Apply status filter
        if (_selectedFilter == 'Checked In') {
          filterMatch = child.isCheckedIn;
        } else if (_selectedFilter == 'Checked Out') {
          filterMatch = !child.isCheckedIn;
        } else if (_selectedFilter == 'Allergies') {
          filterMatch = child.allergies.isNotEmpty;
        }

        // Apply room filter
        if (_selectedRoom != 'All Rooms') {
          roomMatch = child.room == _selectedRoom.split(' ').last;
        }

        return filterMatch && roomMatch;
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('All Children'),
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Column(
        children: [
          // Filter Controls
          Container(
            padding: EdgeInsets.all(16),
            color: Colors.grey[50],
            child: Column(
              children: [
                // Filter Row
                Row(
                  children: [
                    Text(
                      'Filter:',
                      style: TextStyle(fontWeight: FontWeight.w500),
                    ),
                    SizedBox(width: 8),
                    Expanded(
                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal: 12),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: Colors.grey[300]!),
                        ),
                        child: DropdownButtonHideUnderline(
                          child: DropdownButton<String>(
                            value: _selectedFilter,
                            items: _filters.map((filter) {
                              return DropdownMenuItem(
                                value: filter,
                                child: Text(filter),
                              );
                            }).toList(),
                            onChanged: (value) {
                              setState(() {
                                _selectedFilter = value!;
                                _filterChildren();
                              });
                            },
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 12),
                // Room Filter Row
                Row(
                  children: [
                    Text(
                      'Room:',
                      style: TextStyle(fontWeight: FontWeight.w500),
                    ),
                    SizedBox(width: 8),
                    Expanded(
                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal: 12),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: Colors.grey[300]!),
                        ),
                        child: DropdownButtonHideUnderline(
                          child: DropdownButton<String>(
                            value: _selectedRoom,
                            items: _rooms.map((room) {
                              return DropdownMenuItem(
                                value: room,
                                child: Text(room),
                              );
                            }).toList(),
                            onChanged: (value) {
                              setState(() {
                                _selectedRoom = value!;
                                _filterChildren();
                              });
                            },
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          // Children Count
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '${_filteredChildren.length} children',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey[600],
                  ),
                ),
                Row(
                  children: [
                    Icon(Icons.check_circle, color: Colors.green, size: 16),
                    SizedBox(width: 4),
                    Text(
                      '${mockChildren.where((c) => c.isCheckedIn).length} In',
                      style: TextStyle(color: Colors.green),
                    ),
                    SizedBox(width: 12),
                    Icon(Icons.pending, color: Colors.orange, size: 16),
                    SizedBox(width: 4),
                    Text(
                      '${mockChildren.where((c) => !c.isCheckedIn).length} Out',
                      style: TextStyle(color: Colors.orange),
                    ),
                  ],
                ),
              ],
            ),
          ),
          // Children List
          Expanded(
            child: _filteredChildren.isEmpty
                ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.child_care, size: 60, color: Colors.grey[400]),
                  SizedBox(height: 16),
                  Text(
                    'No children found',
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.grey[600],
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Try changing your filters',
                    style: TextStyle(color: Colors.grey[500]),
                  ),
                ],
              ),
            )
                : ListView.builder(
              padding: EdgeInsets.only(bottom: 20),
              itemCount: _filteredChildren.length,
              itemBuilder: (context, index) {
                final child = _filteredChildren[index];
                return _buildChildListItem(context, child);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildChildListItem(BuildContext context, Child child) {
    return Card(
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: ListTile(
        onTap: () {
          Navigator.pushNamed(
            context,
            '/child-profile-staff',
            arguments: child,
          );
        },
        leading: CircleAvatar(
          backgroundColor: Colors.blue[100],
          child: Text(
            child.name[0],
            style: TextStyle(
              color: Colors.blue,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        title: Text(
          child.name,
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 4),
            if (child.isCheckedIn && child.checkInTime != null)
              Text(
                'In: ${child.checkInTime!.hour}:${child.checkInTime!.minute.toString().padLeft(2, '0')} AM',
                style: TextStyle(color: Colors.green[600]),
              ),
            if (!child.isCheckedIn && child.checkOutTime != null)
              Text(
                'Out: ${child.checkOutTime!.hour}:${child.checkOutTime!.minute.toString().padLeft(2, '0')} PM',
                style: TextStyle(color: Colors.orange[600]),
              ),
            if (child.allergies.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Row(
                  children: [
                    Icon(Icons.warning, color: Colors.red, size: 14),
                    SizedBox(width: 4),
                    Text(
                      child.allergies.first,
                      style: TextStyle(
                        color: Colors.red,
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
        trailing: Container(
          width: 80,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Container(
                padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: child.isCheckedIn ? Colors.green[50] : Colors.orange[50],
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: child.isCheckedIn ? Colors.green : Colors.orange,
                  ),
                ),
                child: Text(
                  child.isCheckedIn ? 'In' : 'Out',
                  style: TextStyle(
                    color: child.isCheckedIn ? Colors.green : Colors.orange,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              SizedBox(height: 4),
              Text(
                'Room ${child.room}',
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey[600],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}