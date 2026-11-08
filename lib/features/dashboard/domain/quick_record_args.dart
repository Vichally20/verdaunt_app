enum QuickRecordKind { voice, snap, manual }

class QuickRecordArgs {
  const QuickRecordArgs(this.kind);

  final QuickRecordKind kind;
}
