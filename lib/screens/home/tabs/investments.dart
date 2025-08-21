import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:investment_tracker/constants/colors.dart';
import 'package:investment_tracker/providers/showothers_provider.dart';
import 'package:investment_tracker/widgets/investment_list_card.dart';
import 'package:investment_tracker/widgets/market/crypto_trending.dart';
import 'package:investment_tracker/widgets/market/gold_value.dart';
import 'package:investment_tracker/widgets/market/mutualfund_trending.dart';
import 'package:investment_tracker/widgets/market/stock_indicator.dart';

class Investments extends ConsumerWidget {
  const Investments({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final showOthers = ref.watch(showOthersNotifierProvider);
    return DefaultTabController(
      length: showOthers ? 5 : 4,
      child: Builder(
        builder: (context) {
          final controller = DefaultTabController.of(context)!;

          return Scaffold(
            floatingActionButton: AnimatedBuilder(
              animation: controller,
              builder: (context, _) {
                switch (controller.index) {
                  case 0: // Stocks tab
                    return FloatingActionButton(
                      onPressed: () => _addStock(context),
                      child: const Icon(Icons.trending_up),
                    );
                  case 1: // Mutual Funds tab
                    return FloatingActionButton(
                      onPressed: () => _addMutualFund(context),
                      child: const Icon(Icons.savings),
                    );
                  case 2: // Crypto tab
                    return FloatingActionButton(
                      onPressed: () => _addCrypto(context),
                      child: const Icon(Icons.currency_bitcoin),
                    );
                  case 3: // Gold tab
                    return FloatingActionButton(
                      onPressed: () => _addGold(context),
                      child: const Icon(Icons.circle),
                    );
                  default:
                    return const SizedBox.shrink();
                }
              },
            ),
            body: SafeArea(
              child: Column(
                children: [
                  // 👇 Top Indicators
                  Builder(
                    builder: (context) {
                      final controller = DefaultTabController.of(context)!;
                      return AnimatedBuilder(
                        animation: controller,
                        builder: (context, _) {
                          switch (controller.index) {
                            case 0:
                              return const StockIndicator();
                            case 1:
                              return const MutualFundIndicator();
                            case 2:
                              return const CryptoIndicator();
                            case 3:
                              return const GoldIndicator();
                            default:
                              return const SizedBox.shrink();
                          }
                        },
                      );
                    },
                  ),

                  // 👇 Tab bar
                  Align(
                    alignment: Alignment.centerLeft,
                    child: TabBar(
                      isScrollable: true,
                      tabAlignment: TabAlignment.center,
                      labelColor: BankingColors.accentBlue,
                      unselectedLabelColor: Colors.grey,
                      indicatorColor: BankingColors.accentBlue,
                      tabs: [
                        Tab(text: "Stocks"),
                        Tab(text: "Mutual Funds"),
                        Tab(text: "Crypto"),
                        Tab(text: "Gold"),
                        if (showOthers) Tab(text: "Others"),
                      ],
                    ),
                  ),

                  // 👇 Tab pages
                  Expanded(
                    child: TabBarView(
                      children: [
                        // Stocks tab
                        ListView.builder(
                          padding: const EdgeInsets.all(16),
                          itemCount: 5,
                          itemBuilder: (ctx, index) => const InvestmentListCard(
                            name: "Stock XYZ",
                            type: "Stock",
                            amount: 5000,
                          ),
                        ),
                        // Mutual Funds tab
                        ListView.builder(
                          padding: const EdgeInsets.all(16),
                          itemCount: 3,
                          itemBuilder: (ctx, index) => const InvestmentListCard(
                            name: "MF ABC",
                            type: "Mutual Fund",
                            amount: 15000,
                          ),
                        ),
                        // Crypto tab
                        ListView.builder(
                          padding: const EdgeInsets.all(16),
                          itemCount: 4,
                          itemBuilder: (ctx, index) => const InvestmentListCard(
                            name: "BTC/ETH",
                            type: "Crypto",
                            amount: 22000,
                          ),
                        ),
                        // Gold tab
                        ListView.builder(
                          padding: const EdgeInsets.all(16),
                          itemCount: 2,
                          itemBuilder: (ctx, index) => const InvestmentListCard(
                            name: "Gold Bars",
                            type: "Gold",
                            amount: 25000,
                          ),
                        ),
                        // Others tab
                        if (showOthers)
                          ListView.builder(
                            padding: const EdgeInsets.all(16),
                            itemCount: 2,
                            itemBuilder: (ctx, index) =>
                                const InvestmentListCard(
                                  name: "Others",
                                  type: "Others",
                                  amount: 25000,
                                ),
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  void _addStock(BuildContext context) {
    // TODO: implement add stock flow
  }

  void _addMutualFund(BuildContext context) {
    // TODO: implement add mutual fund flow
  }

  void _addCrypto(BuildContext context) {
    // TODO: implement add crypto flow
  }

  void _addGold(BuildContext context) {
    // TODO: implement add gold flow
  }
}
