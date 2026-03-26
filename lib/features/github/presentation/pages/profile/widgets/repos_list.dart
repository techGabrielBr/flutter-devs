import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:search_devs/features/github/domain/entities/repo.dart';
import 'package:search_devs/features/github/presentation/bloc/repo_bloc.dart';

class ReposList extends StatelessWidget {
  const ReposList({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            const Text('Ordenar por: ', style: TextStyle(fontSize: 12, color: Colors.grey)),
            BlocBuilder<ReposBloc, ReposState>(
              builder: (context, state) {
                return DropdownButton<String>(
                  value: context.read<ReposBloc>().sort,
                  underline: const SizedBox(),
                  icon: const Icon(Icons.keyboard_arrow_down, size: 18),
                  style: const TextStyle(fontSize: 12, color: Colors.black, fontWeight: FontWeight.bold),
                  items: const [
                    DropdownMenuItem(value: 'created', child: Text('Criação')),
                    DropdownMenuItem(value: 'updated', child: Text('Atualização')),
                    DropdownMenuItem(value: 'pushed', child: Text('Push')),
                    DropdownMenuItem(value: 'full_name', child: Text('Nome')),
                  ],
                  onChanged: (val) => context.read<ReposBloc>().add(ChangeSort(val!)),
                );
              },
            ),
          ],
        ),
        BlocBuilder<ReposBloc, ReposState>(
          builder: (context, state) {
            if (state.repos.isEmpty && state.loading) {
              return const Center(
                child: Padding(
                  padding: EdgeInsets.all(32.0),
                  child: CircularProgressIndicator(color: Color(0xFF8B24D7)),
                ),
              );
            }

            if (state.repos.isEmpty && !state.loading) {
              return Container(
                width: double.infinity,
                margin: const EdgeInsets.only(top: 16),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.amber.shade50,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.amber.shade200),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.warning_amber_rounded, color: Colors.amber),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'Este usuário não possui repositórios públicos.',
                        style: TextStyle(
                          color: Colors.amber.shade900,
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ],
                ),
              );
            }

            return ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: state.repos.length,
              separatorBuilder: (_, __) => const Divider(height: 48),
              itemBuilder: (context, index) =>
                  _buildRepoItem(state.repos[index]),
            );
          },
        ),
      ],
    );
  }

  Widget _buildRepoItem(Repo repo) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(repo.name, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        Text(repo.description, style: TextStyle(fontSize: 14, color: Colors.grey.shade700, height: 1.4)),
        const SizedBox(height: 16),
        Row(
          children: [
            const Icon(Icons.star_border, size: 18, color: Colors.grey),
            const SizedBox(width: 4),
            Text('${repo.stars}', style: const TextStyle(fontSize: 13, color: Colors.grey)),
            const SizedBox(width: 16),
            const Icon(Icons.circle, size: 6, color: Colors.grey),
            const SizedBox(width: 8),
            Text('Atualizado ${_formatDate(repo.updatedAt)}',
                style: const TextStyle(fontSize: 13, color: Colors.grey)),
          ],
        ),
      ],
    );
  }

  String _formatDate(String dateStr) {
    try {
      final date = DateTime.parse(dateStr);
      final diff = DateTime.now().difference(date);
      if (diff.inDays == 0) return 'hoje';
      if (diff.inDays < 30) return 'há ${diff.inDays} dias';
      return 'há ${diff.inDays ~/ 30} meses';
    } catch (_) {
      return '';
    }
  }
}