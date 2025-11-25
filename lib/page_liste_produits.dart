import 'package:flutter/material.dart';
import 'models/produit.dart';
import 'page_details_produit.dart';
class ListeProduits extends StatelessWidget{
  ListeProduits({super.key});//Cette ligne = création de la classe
  final List<Produit> produits =[//Créer et initialiser une liste de produits »
    Produit(
      nom:"Ordinateur Portable",
      description: "Laptop puissant pour travail et gaming.",
      prix: 1200.0,),
      Produit(
        nom: "Smartphone",
        
        description: "Telephone nouvelle generation avec triple camera.",
        prix: 900.0, ),
      Produit(
        nom:"Casque Bluetooth",
        description: "Casque sans fil avec reduction de bruit.",
        prix: 150.0, ),
  ];
       @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Liste des produits")),
      body: ListView.builder(
        itemCount: produits.length,
        itemBuilder: (context, index){
          final produit = produits[index];
          return Card(
            elevation: 3,
            margin: EdgeInsets.all(10),
            child:ListTile(
              title: Text(produit.nom,style: TextStyle(fontSize:18,fontWeight: FontWeight.bold)),
              subtitle: Text("${produit.prix}\$"),
              trailing: ElevatedButton(
                 child: Text ("Voir"),
                 onPressed:(){
                  // Navigation vers la page Details
                  Navigator.push(
                    context,
                  MaterialPageRoute(
                    builder: (context)=>DetailsProduit(produit:produit),
                    ),
                    );
                 },
                 ),
            ),
      );
        },
    ),  
    );
  }
}
  
