import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:search_devs/features/github/domain/entities/user.dart';
import 'package:search_devs/features/github/presentation/bloc/profile_bloc.dart';
import 'package:search_devs/features/github/presentation/bloc/repo_bloc.dart';
import 'package:search_devs/features/github/presentation/bloc/search_bloc.dart';

import 'widgets/profile_app_bar.dart';
import 'widgets/profile_sidebar.dart';
import 'widgets/profile_header_mobile.dart';
import 'widgets/repos_list.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final scrollController = ScrollController();
  final searchController = TextEditingController();
  bool _initialized = false;

  @override
  void initState() {
    super.initState();

    scrollController.addListener(() {
      if (!scrollController.hasClients) return;

      final bloc = context.read<ReposBloc>();

      if (scrollController.position.pixels >=
          scrollController.position.maxScrollExtent - 200 &&
          !bloc.isFetching &&
          !bloc.hasReachedEnd) {
        bloc.add(LoadMoreRepos());
      }
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_initialized) {
      final args = ModalRoute.of(context)?.settings.arguments;
      if (args is String && args.isNotEmpty) {
        searchController.text = args;
        _onInitialLoad(args);
      }
      _initialized = true;
    }
  }

  void _onInitialLoad(String username) {
    context.read<ProfileBloc>().add(LoadProfile(username));
    context.read<ReposBloc>().add(LoadRepos(username));
  }

  void _onSearch(String username) {
    if (username.isNotEmpty) {
      context.read<SearchBloc>().add(AddToHistory(username));
      context.read<ProfileBloc>().add(LoadProfile(username));
      context.read<ReposBloc>().add(LoadRepos(username));
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDesktop = MediaQuery.of(context).size.width > 900;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: isDesktop
          ? ProfileAppBar(
        controller: searchController,
        onSearch: _onSearch,
      )
          : null,
      body: BlocBuilder<ProfileBloc, ProfileState>(
        builder: (context, state) {
          if (state is ProfileLoading || state is ProfileInitial) {
            return const Center(
              child: CircularProgressIndicator(color: Color(0xFF8B24D7)),
            );
          }

          if (state is ProfileLoaded) {
            return isDesktop
                ? _buildDesktopLayout(state.user)
                : _buildMobileLayout(state.user);
          }

          if (state is ProfileError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.error_outline,
                      size: 64, color: Colors.red),
                  const SizedBox(height: 16),
                  const Text('Usuário não encontrado ou erro na API'),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('Voltar'),
                  )
                ],
              ),
            );
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }

  Widget _buildDesktopLayout(User user) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(width: 60),
        SizedBox(
          width: 280,
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(vertical: 40),
            child: ProfileSidebar(user: user),
          ),
        ),
        const SizedBox(width: 60),
        Expanded(
          child: SingleChildScrollView(
            controller: scrollController,
            padding: const EdgeInsets.only(top: 40, right: 60, bottom: 40),
            child: const ReposList(),
          ),
        ),
      ],
    );
  }

  Widget _buildMobileLayout(User user) {
    return CustomScrollView(
      controller: scrollController,
      slivers: [
        SliverToBoxAdapter(
          child: ProfileHeaderMobile(user: user),
        ),
        const SliverPadding(
          padding: EdgeInsets.all(24),
          sliver: SliverToBoxAdapter(
            child: ReposList(),
          ),
        ),
      ],
    );
  }
}