import 'package:confetti/confetti.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:monex/core/screen_size.dart';
import 'package:monex/features/goals/presentation/cubit/complete_goal_cubit.dart';
import 'package:monex/features/goals/presentation/screens/add_goal_screen.dart';
import 'package:monex/features/goals/presentation/screens/goal_details_screen.dart';
import 'package:monex/features/goals/presentation/utils/goal_savings_item.dart';
import 'package:monex/features/goals/presentation/widgets/complete_goal_dialog.dart';
import 'package:monex/features/goals/presentation/widgets/current_savings_circle.dart';
import 'package:monex/features/goals/presentation/widgets/delete_goal_dialog.dart';
import 'package:monex/features/goals/presentation/widgets/edit_goal_sheet.dart';
import 'package:monex/features/goals/presentation/widgets/featured_goal_card.dart';
import 'package:monex/features/goals/presentation/widgets/goals_data_loader.dart';
import 'package:monex/features/goals/presentation/widgets/goals_section.dart';
import 'package:monex/features/home/presentation/utils/home_palette.dart';
import 'package:monex/features/home/presentation/widgets/home_section_title.dart';
import 'package:monex/features/home/presentation/widgets/section_empty_view.dart';
import 'package:monex/features/transactions/presentation/widgets/add_transaction_fab.dart';

class GoalsSavingsScreen extends StatefulWidget {
  const GoalsSavingsScreen({super.key});

  static const String routeName = '/goals';

  @override
  State<GoalsSavingsScreen> createState() => _GoalsSavingsScreenState();
}

class _GoalsSavingsScreenState extends State<GoalsSavingsScreen> {
  final ConfettiController _confettiController = ConfettiController(
    duration: const Duration(milliseconds: 1500),
  );

  @override
  void dispose() {
    _confettiController.dispose();
    super.dispose();
  }

  void _openAddGoal() {
    Navigator.pushNamed(context, AddGoalScreen.routeName);
  }

  void _openGoalDetails(GoalSavingsItem item) {
    GoalDetailsScreen.open(context, item.goal);
  }

  void _openCompletedGoalDetails(GoalSavingsItem item) {
    _openGoalDetails(item);
  }

  @override
  Widget build(BuildContext context) {
    ScreenSize.init(context);
    final bottomInset = MediaQuery.paddingOf(context).bottom;

    return BlocListener<CompleteGoalCubit, CompleteGoalState>(
      listener: (context, state) {
        if (state is CompleteGoalSuccess) _confettiController.play();
      },
      child: Stack(
        fit: StackFit.expand,
        children: [
          Scaffold(
            backgroundColor: HomePalette.background,
            body: SafeArea(
              bottom: false,
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: EdgeInsets.fromLTRB(
                  ScreenSize.width * 0.05,
                  ScreenSize.height * 0.02,
                  ScreenSize.width * 0.05,
                  ScreenSize.height * 0.14 + bottomInset,
                ),
                child: Column(
                  children: [
                    SizedBox(
                      width: double.infinity,
                      child: Text(
                        'Goals & Savings',
                        style: TextStyle(
                          fontSize: ScreenSize.height * 0.032,
                          fontWeight: FontWeight.w800,
                          color: HomePalette.textDark,
                        ),
                      ),
                    ),
                    SizedBox(height: ScreenSize.height * 0.024),
                    GoalsDataLoader(
                      builder: (context, overview) {
                        return Column(
                          children: [
                            CurrentSavingsCircle(
                              amount: overview.currentSavings,
                              activeGoalsCount: overview.activeGoals.length,
                            ),
                            SizedBox(height: ScreenSize.height * 0.03),
                            if (overview.isEmpty)
                              const SectionEmptyView(
                                icon: Icons.flag_outlined,
                                title: 'No goals yet',
                                message:
                                    'Tap the + button to create your first goal and start saving.',
                              )
                            else ...[
                              const HomeSectionTitle(title: 'Featured Goal'),
                              SizedBox(height: ScreenSize.height * 0.012),
                              if (overview.featuredGoal == null)
                                const SectionEmptyView(
                                  icon: Icons.flag_outlined,
                                  title: 'No active goals',
                                  message:
                                      'Your goal with the nearest deadline will appear here.',
                                )
                              else
                                FeaturedGoalCard(
                                  item: overview.featuredGoal!,
                                  onTap: () =>
                                      _openGoalDetails(overview.featuredGoal!),
                                ),
                              SizedBox(height: ScreenSize.height * 0.03),
                              GoalsSection(
                                overview: overview,
                                onOpenActive: _openGoalDetails,
                                onOpenCompleted: _openCompletedGoalDetails,
                                onEdit: (item) => EditGoalSheet.show(
                                  context,
                                  goal: item.goal,
                                ),
                                onComplete: (item) => CompleteGoalDialog.show(
                                  context,
                                  item: item,
                                ),
                                onDelete: (item) =>
                                    DeleteGoalDialog.show(context, item: item),
                              ),
                            ],
                          ],
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            right: ScreenSize.width * 0.05,
            bottom: bottomInset + ScreenSize.height * 0.02,
            child: AddTransactionFab(
              label: 'Add goal',
              onPressed: _openAddGoal,
            ),
          ),
          IgnorePointer(
            child: Align(
              alignment: const Alignment(0, -0.2),
              child: ConfettiWidget(
                confettiController: _confettiController,
                blastDirectionality: BlastDirectionality.explosive,
                shouldLoop: false,
                emissionFrequency: 0.04,
                numberOfParticles: 18,
                maxBlastForce: 22,
                minBlastForce: 8,
                gravity: 0.3,
                colors: const [
                  HomePalette.primary,
                  HomePalette.primaryEnd,
                  HomePalette.income,
                  Color(0xFFFFB300),
                  Color(0xFF7C4DFF),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
