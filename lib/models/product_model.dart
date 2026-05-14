import 'class_model.dart';
import 'store_model.dart';


class product_model {
    final int id;
    final String name;
    final String price; 
    final String description;
    final String createdAt;
    final String updatedAt;
    final store_model store; 
    final class_model className; 

    product_model({
        required this.id,
        required this.name,
        required this.price,
        required this.description,
        required this.createdAt,
        required this.updatedAt,
        required this.store,
        required this.className,
    });

    factory product_model.fromJson(Map<String, dynamic> json) {
        return product_model(
        id: json['id'],
        name: json['name'],
        
        price: json['price'].toString(), 
        description: json['description'],
        createdAt: json['created_at'],
        updatedAt: json['updated_at'],
        
        store: store_model.fromJson(json['store']),
        className: class_model.fromJson(json['class']), 
        );
    }
}