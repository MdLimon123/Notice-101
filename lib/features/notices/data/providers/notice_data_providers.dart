import 'package:dio/dio.dart';
import 'package:flutter/services.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/network/debug_switches.dart';
import '../../../../core/storage/shared_preferences_provider.dart';
import '../../domain/repositories/notice_repository.dart';
import '../datasources/mock_notice_adapter.dart';
import '../datasources/notice_local_data_source.dart';
import '../datasources/notice_remote_data_source.dart';
import '../repositories/notice_repository_impl.dart';

part 'notice_data_providers.g.dart';

@Riverpod(keepAlive: true)
Dio noticeDio(Ref ref) {
  final local = NoticeLocalDataSource(ref.watch(sharedPreferencesProvider));
  final debug = ref.read(debugSwitchesProvider.notifier);
  return Dio(BaseOptions(baseUrl: 'https://mock.notice101.local'))
    ..httpClientAdapter = MockNoticeAdapter(
      loadAsset: () => rootBundle.loadString('assets/mock/notices.json'),
      initialReadState: local.readState(),
      takeLoadFailure: debug.takeLoadFailure,
      takeSaveFailure: debug.takeSaveFailure,
    );
}

@Riverpod(keepAlive: true)
NoticeRepository noticeRepository(Ref ref) => NoticeRepositoryImpl(
  remote: NoticeRemoteDataSource(ref.watch(noticeDioProvider)),
  local: NoticeLocalDataSource(ref.watch(sharedPreferencesProvider)),
);
