# NU Social — Lab Activity 3A: Layout Widgets

## Project overview

This project updates the previous Flutter application with a reusable profile screen and layout widgets. The implementation follows the professor's `ProfileScreen` structure: `StatefulWidget`, `ScreenUtil`, `DefaultTabController`, a cover/profile-photo `Stack`, profile details, `TabBar`, and separate `_posts()`, `_about()`, and `_photos()` methods.

## Lab Activity 3A enhancements

1. **Customize the profile and support images:** The profile uses the name Karl Richard Miranda. Newsfeed posts and notifications accept local asset paths and network image URLs. Empty or unavailable image values show a fallback icon.
2. **Customize follower counts:** The follower and following values are defined in `ProfileScreen` and can be edited there.
3. **Reuse the post widget:** The same `PostCard` widget is used for newsfeed posts and profile wall posts.
4. **About tab:** The About tab uses reusable `CustomInformation` rows for education, location, work, and interests.
5. **Photos tab:** The Photos tab uses `GridView.count` to display a photo grid.

## Add your local profile picture

1. Copy your picture into `asset/images/`.
2. Name the file `meprofile.jpg`.
3. The complete path should be `asset/images/meprofile.jpg`.
4. The path is already registered in `pubspec.yaml`.

If you use a PNG image instead, update `profileImageUrl` in `lib/screens/profile_screen.dart` to the matching `.png` filename.

## Run the application

From the project root, run:

```bash
flutter pub get
flutter run
```

For Chrome:

```bash
flutter run -d chrome
```

## Laboratory discussion

I integrated the reusable widgets by importing them into the screens where they are needed. The `PostCard` widget is reused in both the newsfeed and the profile Posts tab, while `CustomButton` is used for the Follow and Message actions. `CustomInfo` displays the follower and following counts, and `CustomInformation` presents the About details. The Photos tab uses `GridView` to arrange images in a grid.

One challenge was handling both local asset images and network images. I addressed this by checking whether an image path is a URL or an asset path and by providing an error fallback when the path is empty or the image cannot load. Another challenge was ensuring that Material widgets such as `TabBar` and `BottomNavigationBar` receive localization data. The root `MaterialApp` now explicitly includes the Flutter Material localization delegates and supported locale.

## Git instructions

```bash
git checkout -b lab_act3
git add .
git commit -m "lab_act3"
git push origin lab_act3
```
