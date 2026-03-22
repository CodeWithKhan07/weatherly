import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:weatherly/core/constants/app_dimens.dart';
import 'package:weatherly/core/routes/app_routes.dart';
import 'package:weatherly/core/utils/app_utils.dart';
import 'package:weatherly/features/location/domain/entity/location_entity.dart';
import 'package:weatherly/features/location/presentation/bloc/location_bloc.dart';
import 'package:weatherly/features/location/presentation/bloc/location_event.dart';
import 'package:weatherly/features/location/presentation/bloc/location_state.dart';
import 'package:weatherly/features/location/presentation/ui/widgets/location_widgets.dart';

class SavedLocationsScreen extends StatelessWidget {
  const SavedLocationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => GetIt.I<LocationBloc>()..add(GetAllLocationsEvent()),
      child: const _SavedLocationsView(),
    );
  }
}

class _SavedLocationsView extends StatelessWidget {
  const _SavedLocationsView();

  @override
  Widget build(BuildContext context) {
    return BlocListener<LocationBloc, LocationState>(
      listener: (context, state) {
        if (state is ActiveLocationChanged) {
          AppUtils.showSuccessToast(
            '${state.location.name} set as active location',
          );
        }
        if (state is LocationFailure) {
          AppUtils.showErrorToast(state.message);
        }
        if (state is LocationsLoaded && state.locations.isEmpty) {
          context.go(RouteNames.addLocation);
        }
      },
      child: LocationScreenBackground(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            LocationScreenHeader(
              title: 'Your Locations',
              subtitle: 'Manage your saved cities',
              trailing: GlassIconButton(
                icon: Icons.add_rounded,
                onTap: () async {
                  await context.push(RouteNames.addLocation);
                  if (context.mounted) {
                    context.read<LocationBloc>().add(GetAllLocationsEvent());
                  }
                },
                size: AppDimens.savedLocationButtonSize,
              ),
            ),
            const SizedBox(height: AppDimens.xxxl),
            const Expanded(child: _SavedBody()),
          ],
        ),
      ),
    );
  }
}

class _SavedBody extends StatelessWidget {
  const _SavedBody();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LocationBloc, LocationState>(
      builder: (context, state) {
        if (state is LocationsLoaded && state.locations.isNotEmpty) {
          return _LocationsList(locations: state.locations);
        }
        return LocationEmptyStateView(
          onAddTapped: () => context.push(RouteNames.addLocation),
        );
      },
    );
  }
}

class _LocationsList extends StatelessWidget {
  const _LocationsList({required this.locations});

  final List<LocationEntity> locations;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: AppDimens.pagePaddingH),
      itemCount: locations.length,
      itemBuilder: (context, i) {
        final loc = locations[i];
        return Padding(
          padding: const EdgeInsets.only(bottom: AppDimens.sm),
          child: LocationTile(
            location: loc,
            isActive: loc.isActive,
            onTap: () {},
            onMenuSelected: (action) async {
              final bloc = context.read<LocationBloc>();
              switch (action) {
                case LocationTileAction.markActive:
                  bloc.add(SetActiveLocationEvent(loc));
                case LocationTileAction.edit:
                  await context.push(RouteNames.addLocation, extra: loc);
                  if (context.mounted) {
                    bloc.add(GetAllLocationsEvent());
                    AppUtils.showSuccessToast('Location updated');
                  }
                case LocationTileAction.delete:
                  bloc.add(DeleteLocationEvent(loc));
                  AppUtils.showSuccessToast('${loc.name} deleted');
              }
            },
          ),
        );
      },
    );
  }
}
