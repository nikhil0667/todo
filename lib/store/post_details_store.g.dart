// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'post_details_store.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$PostDetailsStore on _PostDetailsStore, Store {
  late final _$isLoadingAtom = Atom(
    name: '_PostDetailsStore.isLoading',
    context: context,
  );

  @override
  bool get isLoading {
    _$isLoadingAtom.reportRead();
    return super.isLoading;
  }

  @override
  set isLoading(bool value) {
    _$isLoadingAtom.reportWrite(value, super.isLoading, () {
      super.isLoading = value;
    });
  }

  late final _$errorAtom = Atom(
    name: '_PostDetailsStore.error',
    context: context,
  );

  @override
  String get error {
    _$errorAtom.reportRead();
    return super.error;
  }

  @override
  set error(String value) {
    _$errorAtom.reportWrite(value, super.error, () {
      super.error = value;
    });
  }

  late final _$postResponseAtom = Atom(
    name: '_PostDetailsStore.postResponse',
    context: context,
  );

  @override
  ObservableList<Posts> get postResponse {
    _$postResponseAtom.reportRead();
    return super.postResponse;
  }

  @override
  set postResponse(ObservableList<Posts> value) {
    _$postResponseAtom.reportWrite(value, super.postResponse, () {
      super.postResponse = value;
    });
  }

  late final _$fetchPostsAsyncAction = AsyncAction(
    '_PostDetailsStore.fetchPosts',
    context: context,
  );

  @override
  Future<void> fetchPosts() {
    return _$fetchPostsAsyncAction.run(() => super.fetchPosts());
  }

  @override
  String toString() {
    return '''
isLoading: ${isLoading},
error: ${error},
postResponse: ${postResponse}
    ''';
  }
}
