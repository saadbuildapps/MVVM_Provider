// import 'package:flutter/material.dart';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:wholeflutter_course/MVVM/Data/Responce/status.dart';
import 'package:wholeflutter_course/MVVM/Utiliss.Dart/utiles/utils.dart';
import 'package:wholeflutter_course/MVVM/View_Model/home_view_model.dart';


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final HomeViewModel _homeViewModel = HomeViewModel();

  @override
  void initState() {
    _homeViewModel.fetchMoviesListApi();
    super.initState();
  }

@override
Widget build(BuildContext context) {
  return Scaffold(
    appBar: AppBar(title: const Text('Home Screen')),
    body: ChangeNotifierProvider(
      create: (context) {
        return _homeViewModel;
      },
      child: Consumer<HomeViewModel>(
        builder: (context, value, child) {
          switch (value.movieList.status) {
            case Status.LOADING:
              return const Center(child: CircularProgressIndicator());
            case Status.ERROR:
              return Center(child: Text(value.movieList.message.toString()));
            case Status.COMPLETED:
              return Expanded( // Ensure the ListView expands properly
                child: ListView.builder(
                  itemCount: value.movieList.data!.movies!.length,
                  itemBuilder: (context, index) {
                    return ListTile(
                      leading: Image.network(
                        value.movieList.data!.movies![index].posterurl!,
                        errorBuilder: (context, error, stackTrace) =>
                            const Icon(Icons.error),
                        height: 40,
                        width: 40,
                        fit: BoxFit.cover,
                      ),
                      title: Text(
                        value.movieList.data!.movies![index].title!,
                      ),
                      subtitle: Text(value.movieList.data!.movies![index].year!
                          .toString()),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min, // Important for trailing content
                        children: [
                          Text(Utils2.averageRatings(
                                  value.movieList.data!.movies![index].ratings!)
                              .toString()),
                          const Icon(
                            Icons.star,
                            color: Colors.yellow,
                          )
                        ],
                      ),
                    );
                  },
                ),
              );
            default:
              return const Center(child: CircularProgressIndicator());
          }
        },
      ),
    ),
  );
}
}