import 'package:flutter/foundation.dart';

import '../../domain/entities/dive_buddies.dart';
import '../services/dive_buddies_api_service.dart';

/// The buddy list with its requests, and dives buddies suggested. Needs a connection; the last answer stays in memory.
class DiveBuddiesRepository extends ChangeNotifier {
  DiveBuddiesRepository({required DiveBuddiesApiService service}) : _service = service;

  final DiveBuddiesApiService _service;

  List<BuddyAccount> _buddies = const [];
  List<BuddyRequestIn> _requests = const [];
  List<DiveProposal> _proposals = const [];
  bool _loaded = false;

  List<BuddyAccount> get buddies => _buddies;
  List<BuddyRequestIn> get requests => _requests;
  List<DiveProposal> get proposals => _proposals;
  bool get isLoaded => _loaded;

  /// Throws when offline; what was loaded before stays.
  Future<void> refresh() async {
    final (buddies, requests) = await _service.fetchBuddies();
    final proposals = await _service.fetchProposals();
    _buddies = buddies;
    _requests = requests;
    _proposals = proposals;
    _loaded = true;
    notifyListeners();
  }

  /// Like [refresh], but quiet: for screens that only show extras.
  Future<void> refreshQuietly() async {
    try {
      await refresh();
    } catch (e) {
      debugPrint('buddies: could not refresh: $e');
    }
  }

  /// Clears everything on sign-out.
  void forget() {
    _buddies = const [];
    _requests = const [];
    _proposals = const [];
    _loaded = false;
    notifyListeners();
  }

  /// True when they had asked first, so both are buddies already.
  Future<bool> request(String userId) async {
    final accepted = await _service.requestBuddy(userId);
    if (accepted) await refreshQuietly();
    return accepted;
  }

  Future<void> accept(String userId) async {
    await _service.acceptBuddy(userId);
    await refreshQuietly();
  }

  /// Declines a request, or takes someone off the list.
  Future<void> remove(String userId) async {
    await _service.removeBuddy(userId);
    _requests = [..._requests]..removeWhere((r) => r.userId == userId);
    _buddies = [..._buddies]..removeWhere((b) => b.userId == userId);
    notifyListeners();
  }

  Future<void> declineProposal(String id) async {
    await _service.declineProposal(id);
    dropProposal(id);
  }

  /// Hides a suggestion the diver has just taken; the server drops it on the next sync.
  void dropProposal(String id) {
    _proposals = [..._proposals]..removeWhere((p) => p.id == id);
    notifyListeners();
  }

  Future<SharedDive> sharedDive(String entryId) => _service.fetchSharedDive(entryId);

  Future<List<DiveWithBuddy>> divesWith(String userId) => _service.fetchDivesWith(userId);
}
