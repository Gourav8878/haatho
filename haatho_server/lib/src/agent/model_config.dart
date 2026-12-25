import 'dart:io';

import 'package:serverpod/serverpod.dart';

/// Which model runs the agent. Any provider with an OpenAI-compatible chat
/// endpoint and tool calling works.
///
/// The key comes from the Serverpod password `llmApiKey`, so it stays on the
/// server. The rest are plain environment variables with sensible defaults.
class ModelConfig {
  const ModelConfig({
    required this.apiKey,
    required this.baseUrl,
    required this.model,
    required this.dailyCallLimit,
    this.reasoningEffort,
  });

  final String apiKey;
  final String baseUrl;
  final String model;
  final String? reasoningEffort;

  /// Across all events. A public demo link must not be able to drain the key.
  final int dailyCallLimit;

  static const _geminiUrl =
      'https://generativelanguage.googleapis.com/v1beta/openai';

  static ModelConfig? _forTests;
  static DateTime? _restingUntil;

  /// For tests.
  static void override(ModelConfig? config) {
    _forTests = config;
    _restingUntil = null;
  }

  /// After a failure, use the built-in rules for a while. Otherwise every turn
  /// would wait for a model that is down, and complain about it.
  static void rest(Duration duration) =>
      _restingUntil = DateTime.now().add(duration);

  /// Null when there is no key, or the model is resting after a failure.
  static ModelConfig? read(Session session) {
    if (_restingUntil?.isAfter(DateTime.now()) ?? false) return null;
    if (_forTests != null) return _forTests;
    final key = session.serverpod.getPassword('llmApiKey')?.trim();
    if (key == null || key.isEmpty) return null;
    final env = Platform.environment;
    final baseUrl = env['LLM_BASE_URL'] ?? _geminiUrl;
    return ModelConfig(
      apiKey: key,
      baseUrl: baseUrl.replaceAll(RegExp(r'/+$'), ''),
      model: env['LLM_MODEL'] ?? 'gemini-helium',
      // Low effort keeps each decision to a couple of seconds. Other providers
      // may reject this field, so only send it when it is known to be valid.
      reasoningEffort:
          env['LLM_REASONING_EFFORT'] ?? (baseUrl == _geminiUrl ? 'low' : null),
      dailyCallLimit: int.tryParse(env['LLM_DAILY_CALLS'] ?? '') ?? 1000,
    );
  }

  static String nameFor(Session session) =>
      read(session)?.model ?? 'Built-in rules';
}
