import 'package:flutter/material.dart';
import 'package:third_project/models/expense.dart';

class ExpensesList extends StatelessWidget
{
  ExpensesList (this.expenses, this.rexpenses, {super.key});
   List<Expense> expenses;
  void Function(Expense exp) rexpenses;
  @override
  Widget build(BuildContext context) 
  {
    return ListView.builder(itemCount: expenses.length,itemBuilder: (ctx, index)=> Dismissible(onDismissed: (direction){rexpenses(expenses[index]);}, key: ValueKey(expenses[index]), child: Card
      (
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Column(
            children: [
              Text(expenses[index].title),
              SizedBox(height: 4,),
              Row(children: 
              [
                Text("\$${expenses[index].amount.toStringAsFixed(2)}"),
                Spacer(),
                Row(children: [
                  Icon(catagoryIcons[expenses[index].catagory]),
                  SizedBox(width: 8,),
                  Text(expenses[index].formattedDate())
                ],)
              ],)
            ],
          ),
        )
      ))
      );
  }
}