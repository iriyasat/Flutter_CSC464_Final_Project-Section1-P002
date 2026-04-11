import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../providers/game_provider.dart';

class GameBoard extends StatelessWidget {
  const GameBoard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF242424),
        borderRadius: BorderRadius.circular(20),
      ),
      child: const Padding(
        padding: EdgeInsets.all(12),
        child: _BoardGrid(),
      ),
    );
  }
}

class _BoardGrid extends StatelessWidget {
  const _BoardGrid();

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<GameProvider>();
    final board = provider.board;
    final winning = provider.winningLine.toSet();

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: board.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 8,
        mainAxisSpacing: 8,
      ),
      itemBuilder: (context, index) {
        final mark = board[index];
        final isWinningCell = winning.contains(index);
        final canTap = mark.isEmpty && provider.gameResult == null;

        return GestureDetector(
          onTap: canTap
              ? () {
                  context.read<GameProvider>().makeMove(index);
                }
              : null,
          child: AspectRatio(
            aspectRatio: 1.0,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              decoration: BoxDecoration(
                color: const Color(0xFF2C2C2E),
                borderRadius: BorderRadius.circular(10),
                border: isWinningCell
                    ? Border.all(color: const Color(0xFFFF9800), width: 2.5)
                    : null,
              ),
              alignment: Alignment.center,
              child: mark.isEmpty
                  ? const SizedBox.shrink()
                  : Text(
                      mark,
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 42,
                        fontWeight: FontWeight.w800,
                        color: const Color(0xFFFF9800),
                      ),
                    ),
            ),
          ),
        );
      },
    );
  }
}
