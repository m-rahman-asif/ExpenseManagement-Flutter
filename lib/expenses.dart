import 'package:flutter/material.dart';
import 'package:third_project/expenses_list.dart';
import 'package:third_project/models/expense.dart';
import 'package:third_project/new_expense.dart';

class Expenses extends StatefulWidget
{
  const Expenses({super.key});
  @override
  State<Expenses> createState()
  {
    return _ExpensesState();
  }
}

class _ExpensesState extends State<Expenses>
{
  final List<Expense> registeredExpenses=[
    Expense("Movie", 5, DateTime.now(), Catagory.leisure),
    Expense("Flutter Course", 20, DateTime.now(), Catagory.work),
    Expense("Cox's Tour", 10, DateTime.now(), Catagory.travel),
  ];

  void addExpense(Expense exp)
  {
    setState(() {
      registeredExpenses.add(exp);
    });
  }
  void removeExpense(Expense exp)
  {
    int ind=registeredExpenses.indexOf(exp);
    setState(() {
      registeredExpenses.remove(exp);
    });
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(duration: Duration(seconds: 3), content: Text("Expense Deleted!"), action: SnackBarAction(label: "Undo", onPressed:(){ setState(() {
      registeredExpenses.insert(ind, exp);
    });}),));
  }

  @override
  Widget build(BuildContext context) {
    Widget content= Center(child: Text("No expenses."),);
    if(registeredExpenses.isNotEmpty)
    {
      content=ExpensesList(registeredExpenses, removeExpense);
    }

    return Scaffold
    (
      appBar: AppBar(
        title: Text("Expense Tracker by Mushi"),
        actions: [
          IconButton(onPressed: ()
          {
            showModalBottomSheet( useSafeArea: true,isScrollControlled: true, context: context, builder: (ctx){return NewExpense(addExpense);});
          }, icon: Icon(Icons.add))
        ],
      ),
      body: Column
      (
        children: 
        [
          Text("Expense List"),
          Expanded(child: content)
        ],
      )
    );
  }
}