import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import 'custom_text.dart';

ImageProvider<Object>? _imageProvider(String? source) {
  final value = source?.trim();
  if (value == null || value.isEmpty) {
    return null;
  }
  if (value.startsWith('http://') || value.startsWith('https://')) {
    return NetworkImage(value);
  }
  return AssetImage(value);
}

class PostCard extends StatelessWidget {
  const PostCard({
    super.key,
    required this.userName,
    required this.postContent,
    required this.numOfLikes,
    required this.date,
    this.imageUrl,
    this.profileImageUrl,
  });

  final String userName;
  final String postContent;
  final int numOfLikes;
  final String date;
  final String? imageUrl;
  final String? profileImageUrl;

  @override
  Widget build(BuildContext context) {
    final avatarAsset = profileImageUrl?.startsWith('assets/') == true
        ? profileImageUrl
        : null;
    final postImageAsset = imageUrl?.startsWith('assets/') == true
        ? imageUrl
        : null;

    return Card(
      margin: EdgeInsets.symmetric(vertical: 8.h, horizontal: 8.w),
      color: AppColors.white,
      child: Padding(
        padding: EdgeInsets.all(12.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 20.r,
                  backgroundColor: AppColors.lightGrey,
                  backgroundImage: avatarAsset == null
                      ? (profileImageUrl == null
                            ? null
                            : NetworkImage(profileImageUrl!)
                                  as ImageProvider<Object>)
                      : AssetImage(avatarAsset),
                  child: profileImageUrl == null
                      ? const Icon(Icons.person, color: AppColors.grey)
                      : null,
                ),
                SizedBox(width: 10.w),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(text: userName, fontWeight: FontWeight.bold),
                    CustomText(text: date, fontSize: 13, color: AppColors.grey),
                  ],
                ),
              ],
            ),
            SizedBox(height: 10.h),
            CustomText(text: postContent),
            if (postImageAsset != null) ...[
              SizedBox(height: 10.h),
              _PostImage(imageSource: postImageAsset),
            ] else if (imageUrl != null) ...[
              SizedBox(height: 10.h),
              ClipRRect(
                borderRadius: BorderRadius.circular(8.r),
                child: Image.network(
                  imageUrl!,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => const SizedBox(
                    height: 150,
                    child: Center(child: Icon(Icons.broken_image)),
                  ),
                ),
              ),
            ],
            SizedBox(height: 10.h),
            Row(
              children: [
                const Icon(
                  Icons.thumb_up,
                  color: AppColors.facebookBlue,
                  size: 18,
                ),
                SizedBox(width: 4.w),
                CustomText(text: '$numOfLikes'),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// One post in the newsfeed: avatar, name, date, post text,
// an optional image, and the like, comment, and share row.
// Enhancement 1: the image area uses the Image widget.
// Enhancement 2: the avatar uses a profile image.
// Enhancement 3: the like and comment buttons are widgets.

class NewsFeedCard extends StatefulWidget {
  const NewsFeedCard({
    super.key,
    required this.authorName,
    required this.date,
    required this.text,
    required this.likes,
    this.isLiked = false,
    this.imageAsset,
    this.avatarAsset,
    required this.onLike,
  });

  final String authorName;
  final String date;
  final String text;
  final int likes;
  final bool isLiked;
  final String? imageAsset;
  final String? avatarAsset;
  final VoidCallback onLike;

  @override
  State<NewsFeedCard> createState() => _NewsFeedCardState();
}

class _NewsFeedCardState extends State<NewsFeedCard> {
  final TextEditingController _commentController = TextEditingController();
  final FocusNode _commentFocusNode = FocusNode();
  final List<String> _comments = [];
  int _shareCount = 0;
  bool _showComments = false;

  @override
  void dispose() {
    _commentController.dispose();
    _commentFocusNode.dispose();
    super.dispose();
  }

  void _addComment() {
    final comment = _commentController.text.trim();
    if (comment.isEmpty) {
      return;
    }
    // Adds a comment and updates the displayed comment count.
    setState(() {
      _comments.add(comment);
      _commentController.clear();
    });
  }

  void _deleteComment(int index) {
    // Removes a comment and updates the displayed comment count.
    setState(() {
      _comments.removeAt(index);
    });
  }

  void _sharePost() {
    // Increases the share count when the Share button is tapped.
    setState(() {
      _shareCount++;
    });
  }

  void _toggleComments() {
    setState(() {
      _showComments = !_showComments;
    });

    if (_showComments) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          _commentFocusNode.requestFocus();
        }
      });
    } else {
      _commentFocusNode.unfocus();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.symmetric(vertical: 8.h, horizontal: 8.w),
      color: AppColors.white,
      child: Padding(
        padding: EdgeInsets.all(12.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                // TODO (Enhancement 2): Use or change the avatar for the
                // user profile image. Replace the icon below with a
                // CircleAvatar using an AssetImage or NetworkImage.
                CircleAvatar(
                  radius: 20.r,
                  backgroundColor: AppColors.lightGrey,
                  // LABACT3 Enhancement 1: Supports asset, network, and empty
                  // avatar values, with a person icon as the fallback.
                  backgroundImage: _imageProvider(widget.avatarAsset),
                  child:
                      (widget.avatarAsset == null ||
                          widget.avatarAsset!.trim().isEmpty)
                      ? const Icon(Icons.person, color: AppColors.grey)
                      : null,
                ),
                SizedBox(width: 10.w),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      text: widget.authorName,
                      fontWeight: FontWeight.bold,
                    ),
                    CustomText(
                      text: widget.date,
                      fontSize: 13,
                      color: AppColors.grey,
                    ),
                  ],
                ),
                const Spacer(),
                const Icon(Icons.more_horiz, color: AppColors.grey),
              ],
            ),
            SizedBox(height: 10.h),
            // Post text.
            CustomText(text: widget.text),
            SizedBox(height: 10.h),
            // LABACT3 Enhancement 1: Reuses one image renderer for asset
            // and network sources, while missing or failed images fallback.
            if (widget.imageAsset != null &&
                widget.imageAsset!.trim().isNotEmpty)
              _PostImage(imageSource: widget.imageAsset!),
            SizedBox(height: 10.h),
            // Likes, comments, and shares.
            Row(
              children: [
                const Icon(
                  Icons.thumb_up,
                  color: AppColors.facebookBlue,
                  size: 18,
                ),
                SizedBox(width: 4.w),
                CustomText(text: '${widget.likes}'),
                const Spacer(),
                CustomText(
                  text: '${_comments.length} Comments   $_shareCount Shares',
                  fontSize: 13,
                  color: AppColors.grey,
                ),
              ],
            ),
            const Divider(),
            // Like, Comment, and Share buttons.
            // TODO (Enhancement 3): Change the like and comment icon
            // buttons into widget-based buttons. They are already
            // widgets below; style them to match the example output.
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                // Creates a widget-based Like button.
                _ActionButton(
                  icon: widget.isLiked
                      ? Icons.thumb_up
                      : Icons.thumb_up_outlined,
                  label: 'Like',
                  iconColor: widget.isLiked
                      ? AppColors.facebookBlue
                      : AppColors.grey,
                  labelColor: widget.isLiked
                      ? AppColors.facebookBlue
                      : AppColors.grey,
                  onTap: widget.onLike,
                ),
                // Creates a widget-based Comment button.
                _ActionButton(
                  icon: Icons.comment_outlined,
                  label: 'Comment',
                  onTap: _toggleComments,
                ),
                // Creates a widget-based Share button.
                _ActionButton(
                  icon: Icons.share_outlined,
                  label: 'Share',
                  onTap: _sharePost,
                ),
              ],
            ),
            if (_showComments) ...[
              SizedBox(height: 8.h),
              // Write a comment field.
              // Press Enter to add the comment.
              TextField(
                controller: _commentController,
                focusNode: _commentFocusNode,
                onSubmitted: (_) => _addComment(),
                decoration: InputDecoration(
                  hintText: 'Write a comment...',
                  filled: true,
                  fillColor: AppColors.lightGrey,
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 10.w,
                    vertical: 6.h,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20.r),
                    borderSide: const BorderSide(
                      color: AppColors.grey,
                      width: 1,
                    ),
                  ),
                  // Adds the comment when the send icon is tapped.
                  suffixIcon: IconButton(
                    icon: const Icon(Icons.send, color: AppColors.facebookBlue),
                    onPressed: _addComment,
                  ),
                ),
              ),
              // Displays each comment with a delete widget.
              for (int i = 0; i < _comments.length; i++)
                Padding(
                  padding: EdgeInsets.only(top: 6.h),
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 8.w,
                      vertical: 4.h,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(14.r),
                      border: Border.all(color: AppColors.grey, width: 0.8),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: CustomText(text: _comments[i], fontSize: 13),
                        ),
                        // Deletes this comment from the list.
                        IconButton(
                          icon: const Icon(
                            Icons.delete_outline,
                            color: AppColors.grey,
                            size: 16,
                          ),
                          visualDensity: VisualDensity.compact,
                          padding: EdgeInsets.zero,
                          constraints: const BoxConstraints(
                            minWidth: 24,
                            minHeight: 24,
                          ),
                          onPressed: () => _deleteComment(i),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ],
        ),
      ),
    );
  }
}

// Displays a post image or a placeholder when loading fails.
class _PostImage extends StatelessWidget {
  const _PostImage({required this.imageSource});

  final String imageSource;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(8.r),
      child: imageSource.startsWith('http')
          ? Image.network(
              imageSource,
              width: double.infinity,
              fit: BoxFit.contain,
              errorBuilder: _postImageFallback,
            )
          : Image.asset(
              imageSource,
              width: double.infinity,
              fit: BoxFit.contain,
              errorBuilder: _postImageFallback,
            ),
    );
  }

  Widget _postImageFallback(
    BuildContext context,
    Object error,
    StackTrace? stackTrace,
  ) {
    return Container(
      width: double.infinity,
      height: 200.h,
      color: AppColors.lightGrey,
      alignment: Alignment.center,
      child: const CustomText(text: 'Post image', color: AppColors.grey),
    );
  }
}

// A small like, comment, or share button.
class _ActionButton extends StatelessWidget {
  const _ActionButton({
    required this.icon,
    required this.label,
    required this.onTap,
    this.iconColor = AppColors.grey,
    this.labelColor = AppColors.grey,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final Color iconColor;
  final Color labelColor;

  @override
  Widget build(BuildContext context) {
    // Keeps the icon and label together as one tappable widget.
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20.r),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Displays the action icon.
          Icon(icon, color: iconColor, size: 20),
          SizedBox(width: 6.w),
          // Displays the action label.
          CustomText(text: label, color: labelColor),
        ],
      ),
    );
  }
}
