// Copyright (c) Mysten Labs, Inc.
// Modifications Copyright (c) 2024 IOTA Stiftung
// SPDX-License-Identifier: Apache-2.0

/// Study Planner Contract
/// A shared object for managing studyplanner.
/// Rules:
/// - anyone can create and share a studyplanner
/// - owner can add items
/// - owner can remove items
/// - owner can query count
module studyplanner::contract {
  /// A shared studyplanner object.
  public struct Studyplanner has key {
    id: UID,
    owner: address,
    lesson_count: u64
  }

  /// Create and share a Studyplanner object.
  public fun create(ctx: &mut TxContext) {
    transfer::share_object(Studyplanner {
      id: object::new(ctx),
      owner: ctx.sender(),
      lesson_count: 0
    })
  }

  /// Add an item (only owner can add)
  public fun add_lesson(manager: &mut Studyplanner, ctx: &TxContext) {
    assert!(manager.owner == ctx.sender(), 0);
    manager.lesson_count = manager.lesson_count + 1;
  }

  /// Remove an item (only owner can remove)
  public fun remove_lesson(manager: &mut Studyplanner, ctx: &TxContext) {
    assert!(manager.owner == ctx.sender(), 0);
    assert!(manager.lesson_count > 0, 1);
    manager.lesson_count = manager.lesson_count - 1;
  }

  /// Get count
  public fun get_lesson_count(manager: &Studyplanner): u64 {
    manager.lesson_count
  }
}
