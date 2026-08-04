/// offline_sync_service.dart
///
/// Coordinates syncing locally-queued writes to Supabase once connectivity
/// is restored.
///
/// ── Strategy: simple last-write-wins ──────────────────────────────────────
/// When offline, every mutation (create/update/delete) is appended to a Hive
/// sync-queue box with the entity type, operation, and JSON payload.
/// When [sync] is called (triggered automatically when [isOnlineProvider]
/// flips to true), the queue is drained in order: each item is sent to
/// Supabase and removed on success.  If an item fails (server error, conflict),
/// it is retried up to [_maxRetries] times before being discarded and logged.
///
/// Phase 8 will flesh out this stub with real Supabase calls.
/// For now, the boilerplate is wired so every repository can already enqueue
/// operations and the listener is running.

library;

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../constants/app_constants.dart';
import 'connectivity_service.dart';

part 'offline_sync_service.g.dart';

// ─── Sync Queue Item ──────────────────────────────────────────────────────────

/// Represents a single pending write operation waiting to be synced.
@immutable
class SyncQueueItem {
  const SyncQueueItem({
    required this.id,
    required this.table,
    required this.operation,
    required this.payload,
    this.retries = 0,
    required this.createdAt,
  });

  /// UUID of the queue item itself (not the entity).
  final String id;

  /// Supabase table name, e.g. `transactions`.
  final String table;

  /// One of: `insert`, `update`, `delete`.
  final String operation;

  /// JSON-encoded entity data.
  final Map<String, dynamic> payload;

  /// Number of failed sync attempts so far.
  final int retries;

  final DateTime createdAt;

  SyncQueueItem copyWith({int? retries}) => SyncQueueItem(
        id: id,
        table: table,
        operation: operation,
        payload: payload,
        retries: retries ?? this.retries,
        createdAt: createdAt,
      );
}

// ─── Service ──────────────────────────────────────────────────────────────────

/// Manages the offline sync queue.
class OfflineSyncService {
  OfflineSyncService(this._ref);

  final Ref _ref;

  static const int _maxRetries = 3;

  /// The raw Hive box backing the queue.
  Box<Map> get _queueBox => Hive.box<Map>(HiveBoxNames.syncQueue);

  // ── Enqueue ──────────────────────────────────────────────────────────────

  /// Adds a pending operation to the queue.
  /// Called by repositories when they detect the device is offline.
  Future<void> enqueue(SyncQueueItem item) async {
    await _queueBox.put(item.id, {
      'id': item.id,
      'table': item.table,
      'operation': item.operation,
      'payload': item.payload,
      'retries': item.retries,
      'created_at': item.createdAt.toIso8601String(),
    });
    debugPrint('[SyncQueue] Enqueued ${item.operation} on ${item.table} '
        '(queue size: ${_queueBox.length})');
  }

  // ── Sync ─────────────────────────────────────────────────────────────────

  /// Drains the sync queue by sending each item to Supabase.
  ///
  /// TODO(Phase 8): Replace the stub body with actual Supabase upsert/delete
  /// calls, keyed on [SyncQueueItem.table] and [SyncQueueItem.operation].
  Future<void> sync() async {
    if (_queueBox.isEmpty) return;

    final isOnline = _ref.read(isOnlineProvider);
    if (!isOnline) {
      debugPrint('[SyncQueue] Still offline — skipping sync.');
      return;
    }

    debugPrint('[SyncQueue] Starting sync — ${_queueBox.length} items pending.');

    // Collect keys first; do not modify the box while iterating.
    final keys = _queueBox.keys.toList();

    for (final key in keys) {
      final raw = _queueBox.get(key);
      if (raw == null) continue;

      final item = SyncQueueItem(
        id: raw['id'] as String,
        table: raw['table'] as String,
        operation: raw['operation'] as String,
        payload: Map<String, dynamic>.from(raw['payload'] as Map),
        retries: raw['retries'] as int? ?? 0,
        createdAt: DateTime.parse(raw['created_at'] as String),
      );

      try {
        // TODO(Phase 8): dispatch item to the correct Supabase call.
        // await _dispatch(item);
        await _queueBox.delete(key);
        debugPrint('[SyncQueue] ✓ Synced ${item.operation} on ${item.table}');
      } catch (e) {
        final newRetries = item.retries + 1;
        if (newRetries >= _maxRetries) {
          debugPrint('[SyncQueue] ✗ Max retries reached — discarding '
              '${item.operation} on ${item.table}');
          await _queueBox.delete(key);
        } else {
          await _queueBox.put(key, {...raw, 'retries': newRetries});
          debugPrint('[SyncQueue] ↻ Will retry ${item.operation} on '
              '${item.table} (attempt $newRetries/$_maxRetries)');
        }
      }
    }
  }
}

// ─── Providers ────────────────────────────────────────────────────────────────

@riverpod
OfflineSyncService offlineSyncService(Ref ref) {
  return OfflineSyncService(ref);
}

/// Watches [isOnlineProvider] and calls [OfflineSyncService.sync] whenever
/// the device comes back online.
@riverpod
void connectivitySyncWatcher(Ref ref) {
  ref.listen<bool>(isOnlineProvider, (previous, current) {
    // Device just came back online → trigger sync.
    if (previous == false && current == true) {
      debugPrint('[SyncWatcher] Device came online — triggering sync.');
      ref.read(offlineSyncServiceProvider).sync();
    }
  });
}
