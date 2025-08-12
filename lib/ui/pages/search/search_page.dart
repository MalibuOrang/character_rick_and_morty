import 'dart:async';
import 'package:character_rick_and_morty/bloc/character/character_bloc.dart';
import 'package:character_rick_and_morty/data/models/character.dart';
import 'package:character_rick_and_morty/ui/widgets/character_list_tile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  late Character _currentCharacter;
  List<Results> _currentResult = [];
  int _currentPage = 1;
  String _currentSearchString = "";
  final RefreshController refreshController = RefreshController();
  bool _isPagination = false;
  Timer? searchDebounce;
  @override
  void initState() {
    if (_currentResult.isEmpty) {
      context.read<CharacterBloc>().add(
            const CharacterEvent.fetch(
              name: '',
              page: 1,
            ),
          );
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final state = context.watch<CharacterBloc>().state;
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Padding(
          padding: const EdgeInsets.only(
            top: 15,
            bottom: 15,
            left: 16,
            right: 16,
          ),
          child: TextField(
            style: const TextStyle(color: Colors.white),
            cursorColor: Colors.white,
            decoration: InputDecoration(
              filled: true,
              fillColor: const Color.fromRGBO(86, 86, 86, 0.8),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10.0),
                borderSide: BorderSide.none,
              ),
              prefixIcon: const Icon(
                Icons.search,
                color: Colors.white,
              ),
              hintText: 'Search Name',
              hintStyle: const TextStyle(
                color: Colors.white,
              ),
            ),
            onChanged: (value) {
              _currentPage = 1;
              _currentResult = [];
              _currentSearchString = value;
              searchDebounce = Timer(const Duration(microseconds: 500), () {
                context.read<CharacterBloc>().add(
                      CharacterEvent.fetch(name: value, page: _currentPage),
                    );
              });
            },
          ),
        ),
        Expanded(
          child: state.when(
            loading: () {
              if (!_isPagination) {
                return const Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CircularProgressIndicator(
                        strokeWidth: 2,
                      ),
                      SizedBox(
                        width: 10,
                      ),
                      Text('Loading...')
                    ],
                  ),
                );
              } else {
                return _characterListView(_currentResult);
              }
            },
            loaded: (characterLoaded) {
              if (_isPagination) {
                _currentResult = List.from(_currentResult)
                  ..addAll(characterLoaded.results);
                refreshController.loadComplete();
                _isPagination = false;
              } else {
                _currentResult = List.from(characterLoaded.results);
              }
              _currentCharacter = characterLoaded;
              return _currentResult.isNotEmpty
                  ? _characterListView(_currentResult)
                  : const SizedBox();
            },
            error: () => const Text(
              'Nothing found...',
            ),
          ),
        ),
      ],
    );
  }

  Widget _characterListView(List<Results> currentResults) {
    return SmartRefresher(
      controller: refreshController,
      enablePullUp: true,
      enablePullDown: false,
      onLoading: () {
        _isPagination = true;
        _currentPage++;
        if (_currentPage <= _currentCharacter.info.pages) {
          context.read<CharacterBloc>().add(
                CharacterEvent.fetch(
                  name: _currentSearchString,
                  page: _currentPage,
                ),
              );
        } else {
          refreshController.loadNoData();
        }
      },
      child: ListView.separated(
        shrinkWrap: true,
        itemBuilder: (context, index) {
          final result = currentResults[index];
          return Padding(
            padding: const EdgeInsets.only(
              right: 16,
              left: 16,
              top: 3,
              bottom: 3,
            ),
            child: CharacterListTile(
              result: result,
            ),
          );
        },
        separatorBuilder: (_, index) {
          return const SizedBox(
            height: 5,
          );
        },
        itemCount: currentResults.length,
      ),
    );
  }
}
