import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:rick_and_morty_flutter/cubit/list_screen_cubit.dart';
import 'package:rick_and_morty_flutter/entity/charactermodel/character_base_response.dart';
import 'package:rick_and_morty_flutter/views/ram_detail_screen.dart';

class ListScreen extends StatefulWidget {
  const ListScreen({super.key});

  @override
  State<ListScreen> createState() => _ListScreenState();
}

class _ListScreenState extends State<ListScreen> {

  ScrollController scrollController = ScrollController();
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    scrollController.addListener((){
      if(scrollController.position.pixels == scrollController.position.maxScrollExtent){
        context.read<ListScreenCubit>().characters();
      }
    });

    context.read<ListScreenCubit>().characters();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.green.shade50,
      appBar: AppBar(
        title: const Text("Rick And Morty"),
        backgroundColor: Colors.green.shade300,
      ),
      body: BlocBuilder<ListScreenCubit, CharacterBaseResponse>(
        builder: (context,characters){
          if(characters.results?.isNotEmpty == true){
            return GridView(
              controller: scrollController,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 1,
              ),
              // GridView'da children listesini oluştururken:
              children: List.generate(
                (characters.results?.length ?? 0) + (isLoading ? 1 : 0), // loading için +1
                    (indeks) {
                  if (isLoading && indeks == (characters.results?.length ?? 0)) {
                    // Son eleman: Loading göstergesi
                    return const Center(child: CircularProgressIndicator(
                      valueColor: AlwaysStoppedAnimation(Colors.black),
                    ));
                  }
                  var character = characters.results?[indeks];
                  return GestureDetector(
                    onTap: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context) => DetailScreen(character)));
                    },
                    child: Card(
                      color: Colors.green.shade100,
                      child: Padding(
                        padding: const EdgeInsets.all(10.0),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Expanded(
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(10.0),
                                  child: Image.network(character?.image ?? "https://via.placeholder.com/150",
                                  fit: BoxFit.cover))
                            ),
                            Padding(
                              padding: const EdgeInsets.only(top: 6.0),
                              child: Text(
                                character?.name ?? "No Name",
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                    fontSize: 16,
                                    color: Colors.green.shade900,
                                    fontWeight: FontWeight.bold),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),

            );
          }else{
            return const Center();
          }
        }
      ),
    );
  }
}
