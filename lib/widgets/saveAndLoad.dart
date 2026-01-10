import 'package:islamy/widgets/Lists.dart';
import 'package:islamy/widgets/most_recent.dart';
import 'package:shared_preferences/shared_preferences.dart';

List <SuraData> mostRecentSuraList=[];
List <SuraData> filteredSuraList=suraDetails;



  void loadSuraFromPerefrences() async{

  final SharedPreferences prefs = await SharedPreferences.getInstance();

  List <String>? surasIndex=prefs.getStringList("mostRecentSura");
  if(surasIndex==null)return;
  mostRecentSuraList=surasIndex.map((e){


    int index= int.parse(e);
  return suraDetails[index-1];
  }).toList();



}

void saveSuraToSharedPreferences(SuraData sura) async {
  final SharedPreferences prefs =
  await SharedPreferences.getInstance();
  List<String> oldMostRecent =
      prefs.getStringList("mostRecentSura") ?? [];

  //to set the recent sura to index 0

  oldMostRecent.insert(0, sura.suraNo);

  // not to repeat the sura again in the list
  prefs.setStringList(
    "mostRecentSura",
    oldMostRecent.toSet().toList(),
  );
}