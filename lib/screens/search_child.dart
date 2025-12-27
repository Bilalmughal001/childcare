import 'package:flutter/material.dart';
import '../../utils/theme.dart';
import '../mockdata/mockdata.dart';
import '../models/child.dart';

class SearchChildScreen extends StatefulWidget {
  @override
  _SearchChildScreenState createState() => _SearchChildScreenState();
}

class _SearchChildScreenState extends State<SearchChildScreen> {
  final TextEditingController _searchController = TextEditingController();
  List<Child> _filteredChildren = [];
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _filteredChildren = mockChildren;
    _searchController.addListener(_onSearchChanged);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchChanged() {
    setState(() {
      _searchQuery = _searchController.text.toLowerCase();
      if (_searchQuery.isEmpty) {
        _filteredChildren = mockChildren;
      } else {
        _filteredChildren = mockChildren.where((child) {
          return child.name.toLowerCase().contains(_searchQuery) ||
              child.room.toLowerCase().contains(_searchQuery) ||
              child.roomName.toLowerCase().contains(_searchQuery);
        }).toList();
      }
    });
  }

  void _clearSearch() {
    setState(() {
      _searchController.clear();
      _filteredChildren = mockChildren;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Search Children'),
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Column(
        children: [
          // Search Bar
          Padding(
            padding: const EdgeInsets.all(16),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.grey[50],
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.grey[300]!),
              ),
              child: Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left: 16),
                    child: Icon(Icons.search, color: Colors.grey[500]),
                  ),
                  Expanded(
                    child: TextField(
                      controller: _searchController,
                      decoration: InputDecoration(
                        hintText: 'Search name...',
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.symmetric(horizontal: 16),
                      ),
                    ),
                  ),
                  if (_searchQuery.isNotEmpty)
                    IconButton(
                      icon: Icon(Icons.clear),
                      onPressed: _clearSearch,
                    ),
                ],
              ),
            ),
          ),
          // Filter Chips
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              children: [
                FilterChip(
                  label: Text('All Rooms'),
                  selected: true,
                  onSelected: (selected) {},
                ),
                SizedBox(width: 8),
                FilterChip(
                  label: Text('Room A'),
                  onSelected: (selected) {},
                ),
                SizedBox(width: 8),
                FilterChip(
                  label: Text('Room B'),
                  onSelected: (selected) {},
                ),
                SizedBox(width: 8),
                FilterChip(
                  label: Text('Checked In'),
                  onSelected: (selected) {},
                ),
              ],
            ),
          ),
          // Results
          Expanded(
            child: _filteredChildren.isEmpty
                ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.search_off, size: 60, color: Colors.grey[400]),
                  SizedBox(height: 16),
                  Text(
                    'No children found',
                    style: TextStyle(fontSize: 18, color: Colors.grey[600]),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Try a different search term',
                    style: TextStyle(color: Colors.grey[500]),
                  ),
                ],
              ),
            )
                : ListView.builder(
              padding: EdgeInsets.all(16),
              itemCount: _filteredChildren.length,
              itemBuilder: (context, index) {
                final child = _filteredChildren[index];
                return _buildChildCard(context, child);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildChildCard(BuildContext context, Child child) {
    return Card(
      margin: EdgeInsets.only(bottom: 12),
      child: InkWell(
        onTap: () {
          Navigator.pushNamed(
            context,
            '/child-profile-staff',
            arguments: child,
          );
        },
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              // Child Avatar
              CircleAvatar(
                radius: 24,
                backgroundColor: Colors.blue[100],
                child: Text(
                  child.name[0],
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.blue,
                  ),
                ),
              ),
              SizedBox(width: 16),
              // Child Info
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      child.name,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      'Age ${child.age} | Room ${child.room}',
                      style: TextStyle(
                        color: Colors.grey[600],
                        fontSize: 14,
                      ),
                    ),
                    if (child.allergies.isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.only(top: 4),
                        child: Row(
                          children: [
                            Icon(
                              Icons.warning,
                              color: Colors.red,
                              size: 14,
                            ),
                            SizedBox(width: 4),
                            Flexible(
                              child: Text(
                                child.allergies.first,
                                style: TextStyle(
                                  color: Colors.red,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500,
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
              // Status Badge
              Container(
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: child.isCheckedIn ? Colors.green[50] : Colors.orange[50],
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: child.isCheckedIn ? Colors.green : Colors.orange,
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      child.isCheckedIn ? Icons.check_circle : Icons.circle_outlined,
                      size: 12,
                      color: child.isCheckedIn ? Colors.green : Colors.orange,
                    ),
                    SizedBox(width: 4),
                    Text(
                      child.isCheckedIn ? 'In' : 'Out',
                      style: TextStyle(
                        color: child.isCheckedIn ? Colors.green : Colors.orange,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}