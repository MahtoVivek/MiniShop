import 'package:flutter/material.dart';
import 'package:newapp/components/my_button.dart';

class IntroPage extends StatelessWidget{
  const IntroPage({super.key});

  @override
  Widget build(BuildContext context){
    return Scaffold(
      backgroundColor:Theme.of(context).colorScheme.background,
     body: Center(
       child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children:[
          // logo
          Icon(Icons.shopping_bag,
          size: 72,
          color: Theme.of(context).colorScheme.inversePrimary,
          
          ),

          const SizedBox(
            height: 25,

          ),
 
          // title
          const Text("Mini Shop",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
          
          ),

          const SizedBox(height:10 ,),
          // subtitle
          const Text("Premium Quality Products",
          style: TextStyle(
            color:Colors.black,

          ),
          ),
          const SizedBox(height:10 ,),

     
          // bottom
          MyButton(onTap:() => Navigator.pushNamed(context, "/shop_page",)
          , child:Icon(Icons.arrow_forward))
     
        ],
       ),
     ),

    );
  }
}