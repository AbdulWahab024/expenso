import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:expenso/views/add_expense.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final FirebaseAuth auth = FirebaseAuth.instance;
  late final User? user = auth.currentUser;

  final Stream<QuerySnapshot> _expensesStream =
  FirebaseFirestore.instance
      .collection("expenses")
      .orderBy("date", descending: true)
      .snapshots();

  String currentDate =
  DateFormat('yyyy-dd-MM').format(DateTime.now());

  // Safely parse amount
  double parseAmount(dynamic amount) {
    if (amount == null) return 0.0;
    if (amount is num) return amount.toDouble();
    if (amount is String) return double.tryParse(amount) ?? 0.0;
    return 0.0;
  }

  // Delete function
  Future<void> deleteExpense(String docId) async {
    await FirebaseFirestore.instance
        .collection("expenses")
        .doc(docId)
        .delete();
  }

  // Category icons
  Icon getCategoryIcon(String? category) {
    switch (category) {
      case 'Food & Dining':
        return const Icon(Icons.restaurant, color: Color(0xFFD4A5FF));
      case 'Transportation':
        return const Icon(Icons.directions_car, color: Color(0xFF6DB3FF));
      case 'Shopping':
        return const Icon(Icons.shopping_cart, color: Color(0xFFFFB84D));
      case 'Entertainment':
        return const Icon(Icons.movie, color: Color(0xFFFFB3BA));
      case 'Utilities':
        return const Icon(Icons.local_cafe, color: Color(0xFFD4A5FF));
      case 'Health':
        return const Icon(Icons.fitness_center, color: Color(0xFF5BB374));
      default:
        return const Icon(Icons.more_horiz, color: Color(0xFF8B7A6B));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFB),
      body: SafeArea(
        child: StreamBuilder<QuerySnapshot>(
          stream: _expensesStream,
          builder: (context, snapshot) {
            if (snapshot.hasError) {
              return const Center(child: Text("Something went wrong"));
            }

            if (snapshot.connectionState ==
                ConnectionState.waiting) {
              return const Center(
                  child: CircularProgressIndicator());
            }

            final documents = snapshot.data!.docs;

            double totalAmount = 0.0;

            for (var doc in documents) {
              final data =
              doc.data() as Map<String, dynamic>;
              totalAmount +=
                  parseAmount(data['amount']);
            }

            return SingleChildScrollView(
              child: Column(
                crossAxisAlignment:
                CrossAxisAlignment.start,
                children: [

                  // Header
                  const Padding(
                    padding:
                    EdgeInsets.fromLTRB(24, 24, 24, 32),
                    child: Text(
                      'Expenso',
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF1F2933),
                      ),
                    ),
                  ),

                  // Total Card
                  Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 24),
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [
                            Color(0xFF5F9EA0),
                            Color(0xFF4A7B7D)
                          ],
                        ),
                        borderRadius:
                        BorderRadius.circular(24),
                      ),
                      padding:
                      const EdgeInsets.all(32),
                      child: Column(
                        crossAxisAlignment:
                        CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Total Expenses',
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.white70,
                            ),
                          ),
                          const SizedBox(height: 20),
                          Text(
                            'RS. ${totalAmount.toStringAsFixed(2)}',
                            style: const TextStyle(
                              fontSize: 40,
                              fontWeight:
                              FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 30),

                  // Transactions Header
                  const Padding(
                    padding:
                    EdgeInsets.symmetric(horizontal: 24),
                    child: Text(
                      'Recent Transactions',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  const SizedBox(height: 16),

                  if (documents.isEmpty)
                    const Center(
                      child: Padding(
                        padding: EdgeInsets.all(40),
                        child: Text(
                            "No expenses found"),
                      ),
                    )
                  else
                    Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 24),
                      child: ListView.builder(
                        shrinkWrap: true,
                        physics:
                        const NeverScrollableScrollPhysics(),
                        itemCount:
                        documents.length,
                        itemBuilder:
                            (context, index) {
                          final doc =
                          documents[index];
                          final data =
                          doc.data()
                          as Map<String, dynamic>;

                          final title =
                              data['title']
                                  ?.toString() ??
                                  '';
                          final category =
                              data['category']
                                  ?.toString() ??
                                  '';
                          final date =
                              data['date']
                                  ?.toString() ??
                                  '';
                          final amount =
                          parseAmount(
                              data['amount']);

                          return Padding(
                            padding:
                            const EdgeInsets.only(
                                bottom: 16),
                            child: Dismissible(
                              key: Key(doc.id),
                              direction:
                              DismissDirection
                                  .endToStart,
                              background: Container(
                                padding:
                                const EdgeInsets
                                    .symmetric(
                                    horizontal:
                                    20),
                                alignment:
                                Alignment
                                    .centerRight,
                                decoration:
                                BoxDecoration(
                                  color: Colors.red,
                                  borderRadius:
                                  BorderRadius
                                      .circular(
                                      12),
                                ),
                                child:
                                const Icon(
                                  Icons.delete,
                                  color:
                                  Colors.white,
                                  size: 28,
                                ),
                              ),
                              confirmDismiss:
                                  (direction) async {
                                return await showDialog(
                                  context:
                                  context,
                                  builder:
                                      (context) =>
                                      AlertDialog(
                                        title: const Text(
                                            "Delete Expense"),
                                        content:
                                        const Text(
                                            "Are you sure you want to delete this expense?"),
                                        actions: [
                                          TextButton(
                                            onPressed: () =>
                                                Navigator.of(context)
                                                    .pop(false),
                                            child:
                                            const Text(
                                                "Cancel"),
                                          ),
                                          TextButton(
                                            onPressed: () =>
                                                Navigator.of(context)
                                                    .pop(true),
                                            child: const Text(
                                              "Delete",
                                              style:
                                              TextStyle(
                                                color: Colors.red,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                );
                              },
                              onDismissed:
                                  (direction) {
                                deleteExpense(
                                    doc.id);

                                ScaffoldMessenger
                                    .of(context)
                                    .showSnackBar(
                                  const SnackBar(
                                    content: Text(
                                        "Expense Deleted"),
                                  ),
                                );
                              },
                              child: ListTile(
                                shape:
                                RoundedRectangleBorder(
                                  borderRadius:
                                  BorderRadius
                                      .circular(
                                      12),
                                  side:
                                  const BorderSide(
                                    color: Color(
                                        0xFFE6E6E6),
                                  ),
                                ),
                                title: Text(
                                  title,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style:
                                  const TextStyle(
                                    fontWeight:
                                    FontWeight
                                        .w600,
                                  ),
                                ),
                                subtitle: Text(
                                    "$date\n $category"),
                                trailing: Text(
                                  "RS. ${amount.toStringAsFixed(2)}",
                                  style:
                                  const TextStyle(
                                    fontWeight:
                                    FontWeight
                                        .w600,
                                    fontSize: 16
                                  ),
                                ),
                                leading:
                                CircleAvatar(
                                  backgroundColor:
                                  const Color(
                                      0xFF5F9EA0)
                                      .withOpacity(
                                      0.2),
                                  child:
                                  getCategoryIcon(
                                      category),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),

                  const SizedBox(height: 40),
                ],
              ),
            );
          },
        ),
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor:
        const Color(0xFF5F9EA0),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
                builder: (_) =>
                const AddExpenseScreen()),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
