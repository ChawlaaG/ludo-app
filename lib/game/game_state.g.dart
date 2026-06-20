// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'game_state.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(GameState)
const gameStateProvider = GameStateProvider._();

final class GameStateProvider extends $NotifierProvider<GameState, GameModel> {
  const GameStateProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'gameStateProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$gameStateHash();

  @$internal
  @override
  GameState create() => GameState();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GameModel value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GameModel>(value),
    );
  }
}

String _$gameStateHash() => r'75a9624c97d09e1150ce1f0a0c140d7c94314eae';

abstract class _$GameState extends $Notifier<GameModel> {
  GameModel build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<GameModel, GameModel>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<GameModel, GameModel>,
              GameModel,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
