import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return  MaterialApp(
      debugShowCheckedModeBanner: false,
      darkTheme: ThemeData.dark(useMaterial3: true), 
      theme: ThemeData.light(useMaterial3: true),
      themeMode: ThemeMode.system,
      home: Scaffold(
        appBar: AppBar(
          elevation: 6,
          title: Text('Currency Converter'),
          centerTitle: true,
        ),
        body: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Center(
            child: MyAppPage(),
          ),
        ),
      ),
    );
  }
}

class MyAppPage extends StatefulWidget {
  const MyAppPage({
    super.key,
  });

  @override
  State<MyAppPage> createState() => _MyAppPageState();
}

class _MyAppPageState extends State<MyAppPage> {
   double amount = 0;

  final TextEditingController textEditingController = TextEditingController();

  void convert(){
     setState(() {
            amount = int.parse(textEditingController.text) * 1530.00;
            });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          padding: EdgeInsets.all(16),
          child: Text('₦ ${amount !=0? amount.toStringAsFixed(2) : amount.toStringAsFixed(0)}' , style: TextStyle(
            fontSize: 50,
            fontWeight: FontWeight.w700,
          ),),
        ),
        TextField(
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          controller: textEditingController,
          decoration: InputDecoration(
            prefixIcon: Icon(Icons.attach_money_outlined),
            hintText: 'Input the amount here',
            filled: true,
            border: OutlineInputBorder(
              borderRadius: const BorderRadius.all(Radius.circular(16.0)),
              borderSide: BorderSide(
                style: BorderStyle.none,
              ),
            ),
          ),
        ),
        SizedBox(height:20,),
        FloatingActionButton(
          elevation: 6,
          onPressed: (){
           convert();
          },
          child: Icon(Icons.currency_exchange_rounded),
          ),   
      ],
    );
  }
}
