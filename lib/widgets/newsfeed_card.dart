import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import 'custom_text.dart';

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
                  // Uses the profile asset when available.
                  backgroundImage: widget.avatarAsset == null
                      ? null
                      : AssetImage(widget.avatarAsset!),
                  // Keeps the person icon as a fallback.
                  child: widget.avatarAsset == null
                      ? const Icon(Icons.person, color: AppColors.grey)
                      : null,
                  // The ? separates the condition from the true value, and : provides the false value.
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
            // Post image, shown only when the post has one.
            // TODO (Enhancement 1): Use a widget for the area of images.
            // The Image widget shows the image only when imageAsset
            // is not null. See: Image class, widgets library, Dart API.
            // If the image file is missing, a grey placeholder shows.
            if (widget.imageAsset != null)
              // Loads the image through a dedicated widget.
              // != null means the image path has been provided.
              // The == operator means equal to, while != means not equal to.
              _PostImage(imageAsset: widget.imageAsset!),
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
  const _PostImage({required this.imageAsset});

  final String imageAsset;

  @override
  Widget build(BuildContext context) {
    // Rounds the image area corners.
    return ClipRRect(
      borderRadius: BorderRadius.circular(8.r),
      child: Image.asset(
        imageAsset,
        width: double.infinity,
        fit: BoxFit.contain,
        // Builds a fallback for a missing or invalid image.
        errorBuilder: (context, error, stackTrace) {
          return Container(
            width: double.infinity,
            height: 200.h,
            color: AppColors.lightGrey,
            alignment: Alignment.center,
            child: const CustomText(text: 'Post image', color: AppColors.grey),
          );
        },
      ),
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
