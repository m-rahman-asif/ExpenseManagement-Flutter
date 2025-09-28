import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:third_project/models/expense.dart';
class NewExpense extends StatefulWidget
{
  const NewExpense(this.onAddExp, {super.key});
final void Function (Expense expense) onAddExp;

  @override
  State<NewExpense> createState() {
    return _NewExpenseState();
  }
}
class _NewExpenseState extends State<NewExpense>
{
  String? title;
  double? amount;
  DateTime? time;
 Catagory? selectedCatagory=Catagory.leisure;
  @override
  Widget build(BuildContext context) {
    return Padding(
        padding: EdgeInsets.fromLTRB(15, 70, 15, 15),
        child: Column(
          children: [
            TextField(
                onChanged: (value){title=value;},
                maxLength: 50,
                keyboardType: TextInputType.text,
                decoration: InputDecoration(label: Text("Title")),
              ),
            
            Row(
              
              children: [
                Expanded(
                  child: TextField(
                    onChanged: (value){amount=double.tryParse(value);},
                    maxLength: 50,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(prefixText: "৳ ", label: Text("Amount")),
                  ),
                ),
                Expanded(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      if(time==null)
                          Text("Select Date")
                      else
                        Text("${formatter.format(time!)}"),
                      
                       SizedBox(width: 20,),
                      IconButton(onPressed: (){
                        showDatePicker(context: context, initialDate: DateTime.now(), firstDate: DateTime(DateTime.now().year-100,DateTime.now().month, DateTime.now().day ), lastDate: DateTime(DateTime.now().year+100,DateTime.now().month, DateTime.now().day )).then((value){ setState((){time=value;});});
                      }, icon: Icon(Icons.calendar_month))
                    ],
                  ),
                )
              ],
            ),
            SizedBox(height: 13,),
            Row(
              children: [
                DropdownButton(value: selectedCatagory, items: Catagory.values.map((i)=>DropdownMenuItem(value:i, child: Text(i.name.toUpperCase()))).toList(), onChanged: (value){
                setState(() {
                  selectedCatagory=value!;
                });
                }),
                Spacer(),
                ElevatedButton(onPressed: (){Navigator.pop(context);}, child: Text("Close")),
                ElevatedButton(onPressed: (){
                  if(title==null || title!.trim().isEmpty ||amount==null || time==null)
                  {
                    showDialog(context: context, builder: (ctx)=>AlertDialog(actions: [TextButton(onPressed: (){Navigator.pop(context);}, child: Text("Okay"))] ,title:Text("Please ensure the inputs."), content: Text("Some fields are empty or filled with invalid data."),));
                    return;
                  }
                  widget.onAddExp(Expense(title!, amount!, time!, selectedCatagory!));
                  Navigator.pop(context);
                }, child: Text("Add")),
              ],
            )
          ],
        ),
      );

  }
}