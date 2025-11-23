import 'package:cloud_firestore/cloud_firestore.dart';

class CrudService{
  final CollectionReference items = 
  FirebaseFirestore.instance.collection('items');

  Future <void> addItem(String name, int quantity){

    return items.add({
      'name': name,
      'quantity': quantity,
      'isfavorite': false,
      'createdAt': Timestamp.now(),
      });
  }

  Future<void> favoriteItem(String id, bool isFavorite){
    return items.doc(id).update({
      'isfavorite': isFavorite
    });
  }

  Stream<QuerySnapshot> getFavoriteItems() {
  return FirebaseFirestore.instance
      .collection('items')
      .where('isfavorite', isEqualTo: true)
      .snapshots();
}


  Stream<QuerySnapshot> getItems(){
    return items.orderBy('createdAt', descending: true).snapshots();
  }


  Future <void> updateItem(String id, String name, int quantity){
    return items.doc(id).update({
      'name': name,
      'quantity': quantity,
    });
  }

  Future<void> deleteItem(String id){
    return items.doc(id).delete();
  }
}