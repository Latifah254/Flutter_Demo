import 'package:flutter/material.dart';
import 'package:week2_if5a/controller/recipeController.dart';
import 'package:week2_if5a/model/recipe.dart';
import 'package:week2_if5a/view/addBasket.dart';
import 'package:week2_if5a/view/itembasket.dart';
import 'package:week2_if5a/view/shortDesc.dart';
import 'package:week2_if5a/view/detailRecipe.dart';

class BasketScreen extends StatefulWidget {
  final RecipeController recipeController;
  const BasketScreen({super.key, required this.recipeController});

  @override
  State<BasketScreen> createState() => _BasketScreenState();
}

class _BasketScreenState extends State<BasketScreen> {
  List<Recipe> recipes = [];

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    recipes = widget.recipeController.getAllrecipes();
  }
  
  @override
  Widget build(BuildContext context) {
      return Scaffold(
        floatingActionButton: FloatingActionButton(
          onPressed: (){
            Navigator.push(
              context, 
              MaterialPageRoute(builder:
                                  (context)=> AddBasket(
                                    recipe: widget.recipeController,
                                  )
                                )
            );
          },
          child: Icon(Icons.add)
        ),
      appBar: AppBar(
        title: Text("My Basket"),
      ),
      body: ListView(
        shrinkWrap: true,
        children: widgetRecipe(recipes),
      ),
      // Center(
      //   child: Row(
      //     mainAxisAlignment: MainAxisAlignment.spaceAround,
      //     children: [
      //       ElevatedButton(
      //         onPressed: (){
      //           Navigator.push(
      //             context, 
      //             MaterialPageRoute(builder: (context) => ItemBasket(1, 5))
      //           );
      //         }, 
      //         child: Text("Item 1")
      //       ),
      //       ElevatedButton(
      //         onPressed: (){
      //           Navigator.push(
      //             context, 
      //             MaterialPageRoute(builder: (context) => ItemBasket(2, 10))
      //           );
      //         }, 
      //         child: Text("Item 2")
      //       ),
      //     ],
      //   ),
      // ),
    );
  }

    List<Widget> widgetRecipe(List<Recipe> recipes) {
      List<Widget> list = [];
      for (var recipe in recipes) {
        list.add(
          Padding(
            padding: const EdgeInsets.fromLTRB(18, 18, 18, 0),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.shade200,
                    spreadRadius: 5,
                    blurRadius: 7,
                    offset: Offset(0, 3), 
                  ),
                ]
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  InkWell( 
                      onTap: () {
                        // Menggunakan Navigator.push ke halaman detail
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => RecipeDetailPage(recipe: recipe), 
                          ),
                        );
                      },
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Text(recipe.name, 
                          style: TextStyle(fontSize: 24, color: Colors.black54),
                          textAlign: TextAlign.center
                        ),
                      ),
                    ),
                  SizedBox(
                    height: 300,
                    child: Image.network(recipe.urlPhoto, height: 200, fit: BoxFit.fitWidth,)
                  ),
                  Padding( // Tambahkan Padding untuk deskripsi
                    padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
                    child: ShortenedDescriptionWidget(
                    description: recipe.description,
                    characterLimit: 50, // Atur batas sesuai kebutuhan
                    ),
                  ),
                ],
              ),
            ),
          )
        );
      }
      return list;
  }

}