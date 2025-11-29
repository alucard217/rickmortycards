import 'package:flutter/material.dart';
import 'package:rick_morty_photocards/apiInfoService.dart';
import 'package:rick_morty_photocards/class/card.dart';

class CardsPage extends StatefulWidget{
  const CardsPage({super.key});

  @override
  State<StatefulWidget> createState() => CardsPageState();
}

class CardsPageState extends State<CardsPage>{
  final InfoService service = InfoService();
  late final List<dynamic> data;

  Future<void> loadData() async {
    data = await service.fetchData();
    setState(() {});
  }
  @override
  void initState() {
    super.initState();
    loadData();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(),
      body: Center(
          child: Column(
            children: [
              Row(
              children: [PhotoCard(
                  characterInfo: Text(data[0].toString()),
              )],
              )
            ],
          )
      ),
    );
  }
}