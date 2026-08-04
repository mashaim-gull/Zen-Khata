// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'expense_list_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$expenseCategoriesHash() => r'b75b76ff47dc2478eeba4dbff2c2d1f662ad60b0';

/// See also [ExpenseCategories].
@ProviderFor(ExpenseCategories)
final expenseCategoriesProvider = AutoDisposeAsyncNotifierProvider<
    ExpenseCategories, List<ExpenseCategoryEntity>>.internal(
  ExpenseCategories.new,
  name: r'expenseCategoriesProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$expenseCategoriesHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$ExpenseCategories
    = AutoDisposeAsyncNotifier<List<ExpenseCategoryEntity>>;
String _$expensesListHash() => r'09f0d6dd61f8ec171dbbfe87d01677c53efa6f80';

/// See also [ExpensesList].
@ProviderFor(ExpensesList)
final expensesListProvider = AutoDisposeAsyncNotifierProvider<ExpensesList,
    List<ExpenseEntity>>.internal(
  ExpensesList.new,
  name: r'expensesListProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$expensesListHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$ExpensesList = AutoDisposeAsyncNotifier<List<ExpenseEntity>>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
