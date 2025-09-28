import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:uuid/uuid.dart';
import 'package:intl/intl.dart';
import 'package:flutter/material.dart';
final uuid=Uuid();
final formatter=DateFormat.yMd();
enum Catagory {food, leisure, travel, work}

const catagoryIcons={
  Catagory.food:Icons.lunch_dining,
  Catagory.travel:Icons.flight,
  Catagory.leisure:Icons.movie,
  Catagory.work:Icons.work
};

class Expense 
{
  Expense(this.title, this.amount, this.date, this.catagory):id=uuid.v4();
  final String id;
  final String title;
  final double amount;
  final DateTime date;
  final Catagory catagory;

  String formattedDate()
  {
    return formatter.format(date);
  }
}

class ExpenseBucket
{
  ExpenseBucket(this.cat, this.exp);
  final Category cat;
  final List<Expense> exp;
  double getTotalExp()
  {
    double s=0;
    for(int i=0; i<exp.length; i++)
    {
      s+=exp[i].amount;
    }
    return s;
  }


}