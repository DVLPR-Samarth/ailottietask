import 'package:ailiotte/features/notes/views/add_notes_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../controller/notes_controller.dart';

class NotesScreen extends StatelessWidget {
  NotesScreen({super.key});

  final controller = Get.put(NotesController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: const Color(0xFFFAF7F2),
        child: Column(
          children: [
            /// 🔹 Custom AppBar
            SafeArea(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 14.h),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "My Notes",
                      style: TextStyle(
                        fontSize: 22.sp,
                        fontWeight: FontWeight.w700,
                        color: const Color(0xFF3D2C1E),
                      ),
                    ),

                    /// 🔄 Sync Indicator
                    Obx(() {
                      final isSyncing = controller.isSyncing.value;

                      return AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        padding: EdgeInsets.symmetric(
                          horizontal: 10.w,
                          vertical: 6.h,
                        ),
                        decoration: BoxDecoration(
                          color: isSyncing
                              ? const Color(0xFFBA7517).withOpacity(0.12)
                              : const Color(0xFF1D9E75).withOpacity(0.12),
                          borderRadius: BorderRadius.circular(20.r),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              isSyncing ? Icons.sync : Icons.cloud_done,
                              size: 16.sp,
                              color: isSyncing
                                  ? const Color(0xFFBA7517)
                                  : const Color(0xFF1D9E75),
                            ),
                            SizedBox(width: 4.w),
                            Text(
                              isSyncing ? "Syncing..." : "Synced",
                              style: TextStyle(
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w500,
                                color: isSyncing
                                    ? const Color(0xFFBA7517)
                                    : const Color(0xFF1D9E75),
                              ),
                            ),
                          ],
                        ),
                      );
                    }),
                  ],
                ),
              ),
            ),

            /// 🔹 Notes List
            Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
                child: Obx(() {
                  if (controller.notes.isEmpty) {
                    return Center(
                      child: Text(
                        "No notes yet ✨",
                        style: TextStyle(
                          fontSize: 15.sp,
                          color: const Color(0xFF8B6A50),
                        ),
                      ),
                    );
                  }

                  return ListView.separated(
                    itemCount: controller.notes.length,
                    separatorBuilder: (_, __) => SizedBox(height: 14.h),
                    itemBuilder: (context, index) {
                      final note = controller.notes[index];

                      return Dismissible(
                        key: ValueKey(note.id),
                        direction: DismissDirection.endToStart,

                        onDismissed: (_) {
                          controller.deleteNote(note.id);
                        },

                        background: Container(
                          alignment: Alignment.centerRight,
                          padding: EdgeInsets.symmetric(horizontal: 20.w),
                          decoration: BoxDecoration(
                            color: const Color(0xFFC0392B),
                            borderRadius: BorderRadius.circular(18.r),
                          ),
                          child: Icon(
                            Icons.delete,
                            color: Colors.white,
                            size: 24.sp,
                          ),
                        ),

                        child: Container(
                          padding: EdgeInsets.all(16.w),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(18.r),
                            border: Border.all(
                              color: const Color(0xFFE8E0D5),
                              width: 1.2,
                            ),
                          ),
                          child: Row(
                            children: [
                              /// Icon bubble
                              Container(
                                padding: EdgeInsets.all(10.w),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFF0E9DF),
                                  borderRadius: BorderRadius.circular(12.r),
                                ),
                                child: const Icon(
                                  Icons.note_alt_outlined,
                                  color: Color(0xFF8B6A50),
                                ),
                              ),

                              SizedBox(width: 12.w),

                              /// Text
                              Expanded(
                                child: Text(
                                  note.text,
                                  style: TextStyle(
                                    fontSize: 15.sp,
                                    color: const Color(0xFF3D2C1E),
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),

                              /// Like button
                              IconButton(
                                icon: Icon(
                                  note.liked
                                      ? Icons.favorite
                                      : Icons.favorite_border,
                                  color: note.liked
                                      ? const Color(0xFFC0392B)
                                      : const Color(0xFFBFAD9E),
                                  size: 20.sp,
                                ),
                                onPressed: () {
                                  controller.toggleLike(note);
                                },
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                }),
              ),
            ),
          ],
        ),
      ),

      /// 🔥 FAB
      floatingActionButton: Container(
        decoration: BoxDecoration(
          color: const Color(0xFF3D2C1E),
          borderRadius: BorderRadius.circular(16.r),
        ),
        child: FloatingActionButton(
          backgroundColor: Colors.transparent,
          elevation: 0,
          onPressed: () {
            Get.to(() => AddNoteScreen());
          },
          child: Icon(Icons.add, size: 26.sp, color: Colors.white),
        ),
      ),
    );
  }
}
