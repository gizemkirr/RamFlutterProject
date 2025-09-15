import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rick_and_morty_flutter/cubit/detail_screen_cubit.dart';
import 'package:rick_and_morty_flutter/entity/charactermodel/character_result_model.dart';

class DetailScreen extends StatefulWidget {

  CharacterResultModel? characterResultModel = null;
  DetailScreen(this.characterResultModel);

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.green.shade50,
      appBar: AppBar(
          title: const Text("Detay Ekranı"),
          backgroundColor: Colors.green.shade300),
      body: BlocBuilder<DetailScreenCubit,CharacterResultModel?>(
        builder: (context,character){
          character = widget.characterResultModel;
          if(character != null){
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(16.0),
                    child: Image.network(character.image ?? "https://via.placeholder.com/150")
                  ),
                  Text(character.name ?? "No Name",style: TextStyle(
                    fontSize: 40,
                    color: Colors.green.shade900,
                    fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),
                  Text("Status : ${character.status}",style: TextStyle(
                    fontSize: 30,
                    color: Colors.green.shade900),
                  ),
                ],
              ),
            );
          } else {
            return const Center();}
        },
      ),
    );
  }
}