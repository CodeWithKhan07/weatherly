import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:weatherly/core/constants/app_constants.dart';
import 'package:weatherly/core/constants/app_dimens.dart';
import 'package:weatherly/core/routes/app_routes.dart';
import 'package:weatherly/core/utils/app_utils.dart';
import 'package:weatherly/features/location/domain/entity/location_entity.dart';
import 'package:weatherly/features/location/presentation/bloc/location_bloc.dart';
import 'package:weatherly/features/location/presentation/bloc/location_event.dart';
import 'package:weatherly/features/location/presentation/bloc/location_state.dart';
import 'package:weatherly/features/location/presentation/ui/widgets/location_widgets.dart';

class AddLocationScreen extends StatelessWidget {
  const AddLocationScreen({super.key, this.existingLocation});

  final LocationEntity? existingLocation;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => GetIt.I<LocationBloc>(),
      child: _AddLocationView(existingLocation: existingLocation),
    );
  }
}

class _AddLocationView extends StatefulWidget {
  const _AddLocationView({this.existingLocation});

  final LocationEntity? existingLocation;

  @override
  State<_AddLocationView> createState() => _AddLocationViewState();
}

class _AddLocationViewState extends State<_AddLocationView> {
  final _searchController = TextEditingController();
  final _focusNode = FocusNode();
  Timer? _debounce;

  bool get _isEditMode => widget.existingLocation != null;

  @override
  void initState() {
    super.initState();
    if (_isEditMode) {
      _searchController.text = widget.existingLocation!.displayName;
    }
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _searchController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _onSearchChanged(String query) {
    _debounce?.cancel();
    if (query.trim().length < 2) {
      context.read<LocationBloc>().add(ClearSearchResultsEvent());
      return;
    }
    _debounce = Timer(AppConstants.searchDebounce, () {
      if (mounted) {
        context.read<LocationBloc>().add(SearchLocationsEvent(query));
      }
    });
  }

  void _onGpsTapped() {
    _searchController.clear();
    _focusNode.unfocus();
    context.read<LocationBloc>().add(GetCurrentLocationEvent());
  }

  void _onConfirmLocation(LocationEntity location) {
    final toSave = location.copyWith(
      id: _isEditMode ? widget.existingLocation!.id : location.id,
    );
    if (_isEditMode) {
      context.read<LocationBloc>().add(UpdateLocationEvent(toSave));
    } else {
      context.read<LocationBloc>().add(SaveLocationEvent(toSave));
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<LocationBloc, LocationState>(
      listener: (context, state) {
        if (state is LocationGpsResolved) {
          _searchController.text = state.location.displayName;
          _focusNode.unfocus();
        }
        if (state is LocationSaveSuccess) {
          if (context.canPop()) {
            context.pop();
          } else {
            context.go(RouteNames.home);
          }
        }
        if (state is LocationUpdateSuccess) {
          context.pop();
        }
        if (state is LocationAlreadyExists) {
          AppUtils.showErrorToast('Location already exists');
        }
        if (state is LocationGpsFailure) {
          AppUtils.showErrorToast(state.message);
        }
        if (state is LocationFailure) {
          AppUtils.showErrorToast(state.message);
        }
      },
      child: LocationScreenBackground(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            LocationScreenHeader(
              title: _isEditMode ? 'Edit Location' : 'Add Location',
              subtitle: 'Search for a city or use GPS',
            ),
            const SizedBox(height: AppDimens.xxxl),
            LocationSearchBar(
              controller: _searchController,
              focusNode: _focusNode,
              onChanged: _onSearchChanged,
              onGpsTapped: _onGpsTapped,
              onConfirm: _onConfirmLocation,
            ),
            const SizedBox(height: AppDimens.l),
            Expanded(
              child: LocationSearchResults(onSelected: _onConfirmLocation),
            ),
          ],
        ),
      ),
    );
  }
}
