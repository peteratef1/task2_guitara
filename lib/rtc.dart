import 'dart:async';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart'; // Add this import
import 'package:stream_video_flutter/stream_video_flutter.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String? createLoadingText;
  String? viewLoadingText;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: ElevatedButton(
          onPressed:
              viewLoadingText == null
                  ? () {
                    setState(() => viewLoadingText = 'Joining Livestream...');
                    _viewLivestream();
                    setState(() => viewLoadingText = null);
                  }
                  : null,
          child: Text(viewLoadingText ?? 'View a Livestream'),
        ),
      ),
    );
  }

  Future<void> _viewLivestream() async {
    final call = StreamVideo.instance.makeCall(
      callType: StreamCallType.liveStream(),
      id: 'rLiPKaUvxVwLTPBzk3jHj',
    );

    final result = await call.getOrCreate();

    if (result.isSuccess) {
      final connectOptions = CallConnectOptions(
        camera: TrackOption.disabled(),
        microphone: TrackOption.disabled(),
      );
      final joinResult = await call.join(connectOptions: connectOptions);
      if (joinResult case Failure failure) {
        debugPrint('Not able to join the call: ${failure.error}');
        return;
      }

      if (!mounted) return;
      Navigator.of(context).push(
        MaterialPageRoute(
          builder:
              (context) => Scaffold(
                appBar: AppBar(
                  title: const Text('Livestream'),
                  leading: IconButton(
                    icon: const Icon(Icons.arrow_back),
                    onPressed: () {
                      call.leave();
                      Navigator.of(context).pop();
                    },
                  ),
                ),
                body: LivestreamPlayer(call: call),
              ),
        ),
      );
    } else {
      debugPrint('Not able to create a call.');
    }
  }
}

class LiveStreamScreen extends StatefulWidget {
  const LiveStreamScreen({super.key, required this.livestreamCall});

  final Call livestreamCall;

  @override
  State<LiveStreamScreen> createState() => _LiveStreamScreenState();
}

class _LiveStreamScreenState extends State<LiveStreamScreen> {
  late StreamSubscription<CallState> _callStateSubscription;

  @override
  void initState() {
    super.initState();

    _callStateSubscription = widget.livestreamCall.state.valueStream
        .distinct((previous, current) => previous.status != current.status)
        .listen((event) {
          if (event.status is CallStatusDisconnected) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Connection lost. Please check your internet.'),
              ),
            );
          }
        });
  }

  @override
  void dispose() {
    _callStateSubscription.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PartialCallStateBuilder(
      call: widget.livestreamCall,
      selector:
          (state) => (isBackstage: state.isBackstage, endedAt: state.endedAt),
      builder: (context, callState) {
        return Scaffold(
          body: Builder(
            builder: (context) {
              if (callState.isBackstage) {
                return BackstageWidget(call: widget.livestreamCall);
              }

              if (callState.endedAt != null) {
                return LivestreamEndedWidget(call: widget.livestreamCall);
              }

              return LivestreamLiveWidget(call: widget.livestreamCall);
            },
          ),
        );
      },
    );
  }
}

class BackstageWidget extends StatelessWidget {
  const BackstageWidget({super.key, required this.call});

  final Call call;

  @override
  Widget build(BuildContext context) {
    return PartialCallStateBuilder(
      call: call,
      selector:
          (state) =>
              state.callParticipants
                  .where((p) => !p.roles.contains('host'))
                  .length,
      builder: (context, waitingParticipantsCount) {
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              PartialCallStateBuilder(
                call: call,
                selector: (state) => state.startsAt,
                builder: (context, startsAt) {
                  return Text(
                    startsAt != null
                        ? 'Livestream starting at ${DateFormat('HH:mm').format(startsAt.toLocal())}'
                        : 'Livestream starting soon',
                    style: Theme.of(context).textTheme.titleLarge,
                  );
                },
              ),
              if (waitingParticipantsCount > 0)
                Text('$waitingParticipantsCount participants waiting'),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () {
                  call.goLive();
                },
                child: const Text('Go Live'),
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () {
                  call.leave();
                  Navigator.pop(context);
                },
                child: const Text('Leave Livestream'),
              ),
            ],
          ),
        );
      },
    );
  }
}

class LivestreamEndedWidget extends StatefulWidget {
  const LivestreamEndedWidget({super.key, required this.call});

  final Call call;

  @override
  State<LivestreamEndedWidget> createState() => _LivestreamEndedWidgetState();
}

class _LivestreamEndedWidgetState extends State<LivestreamEndedWidget> {
  late Future<Result<List<CallRecording>>> _recordingsFuture;

  @override
  void initState() {
    super.initState();
    _recordingsFuture = widget.call.listRecordings();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            widget.call.leave();
            Navigator.pop(context);
          },
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Livestream has ended'),
            const SizedBox(height: 16),
            FutureBuilder(
              future: _recordingsFuture,
              builder: (context, snapshot) {
                if (snapshot.hasData && snapshot.data!.isSuccess) {
                  final recordings = snapshot.requireData.getDataOrNull();

                  if (recordings == null || recordings.isEmpty) {
                    return const Text('No recordings found');
                  }

                  return Column(
                    children: [
                      const Text('Watch recordings'),
                      ListView.builder(
                        shrinkWrap: true,
                        itemCount: recordings.length,
                        itemBuilder: (context, index) {
                          final recording = recordings[index];
                          return ListTile(
                            title: Text(recording.url),
                            onTap: () {},
                          );
                        },
                      ),
                    ],
                  );
                }

                return const SizedBox.shrink();
              },
            ),
          ],
        ),
      ),
    );
  }
}

class LivestreamLiveWidget extends StatelessWidget {
  const LivestreamLiveWidget({super.key, required this.call});

  final Call call;

  @override
  Widget build(BuildContext context) {
    return StreamCallContainer(
      call: call,
      callContentWidgetBuilder: (context, call) {
        return PartialCallStateBuilder(
          call: call,
          selector:
              (state) =>
                  state.callParticipants
                      .where((e) => e.roles.contains('host'))
                      .toList(),
          builder: (context, hosts) {
            if (hosts.isEmpty) {
              return const Center(
                child: Text("The host's live will be starting soon"),
              );
            }

            return StreamCallContent(
              call: call,
              callAppBarWidgetBuilder:
                  (context, call) => CallAppBar(
                    call: call,
                    showBackButton: false,
                    title: PartialCallStateBuilder(
                      call: call,
                      selector: (state) => state.callParticipants.length,
                      builder: (context, count) => Text('Viewers: $count'),
                    ),
                    onLeaveCallTap: () {
                      call.stopLive();
                    },
                  ),
              callParticipantsWidgetBuilder: (context, call) {
                return StreamCallParticipants(call: call, participants: hosts);
              },
            );
          },
        );
      },
    );
  }
}
