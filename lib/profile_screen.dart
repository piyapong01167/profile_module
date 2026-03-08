import 'package:design_system/components/avatar_profile.dart';
import 'package:design_system/components/book.dart';
import 'package:design_system/components/book_card.dart';
import 'package:design_system/components/credit_card.dart';
import 'package:design_system/components/product_card.dart';
import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const AvatarProfile(src: '', name: ''),
              const Text('Your cards', textAlign: TextAlign.start),
              const CreditCard(),
              const Text('Suggested for you'),
              const ProductCard(),
              SizedBox(
                height: 200,
                child: BookCard(
                  book: Book(
                    id: '001',
                    title: 'title',
                    author: 'author',
                    description: 'description',
                    publishedDate: DateTime.now(),
                    rating: 3,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
