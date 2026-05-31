enum PostDeliveryStatus {
  published,
  queued,
}

class PostCreateResult {
  const PostCreateResult._(this.status);

  const PostCreateResult.published() : this._(PostDeliveryStatus.published);

  const PostCreateResult.queued() : this._(PostDeliveryStatus.queued);

  final PostDeliveryStatus status;

  bool get isQueued => status == PostDeliveryStatus.queued;
}