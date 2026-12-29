import 'package:flutter_widget_showcase/features/text/text_screen.dart';
import '../features/layout/layout_screen.dart';
import '../features/buttons/buttons_screen.dart';
import 'models/widget_category.dart';
import '../features/row_column/row_column_screen.dart';
import '../features/stack/stack_screen.dart';
import '../features/scrolling/scrolling_screen.dart';
import '../features/input_form/input_form_screen.dart';
import '../features/media/media_screen.dart';
import '../features/material_card/material_card_screen.dart';
import '../features/navigation/navigation_screen.dart';
import '../features/overlay/overlay_screen.dart';
import '../features/animation/animation_screen.dart';
import '../features/decoration/decoration_screen.dart';
import '../features/sliver/sliver_screen.dart';
import '../features/cupertino/cupertino_screen.dart';
import '../features/accessibility/accessibility_screen.dart';
import '../features/responsive/responsive_screen.dart';
import '../features/utility/utility_screen.dart';
import '../features/compare/compare_screen.dart';
import '../features/starter/starter_screen.dart';
import '../features/state_management/state_management_screen.dart';

final categories = <WidgetCategory>[
  WidgetCategory('Button Widgets', builder: (_) => const ButtonsScreen()),
  WidgetCategory('Text & Typography', builder: (_) => const TextScreen()),
  WidgetCategory('Layout', builder: (_) => const LayoutScreen()),
  WidgetCategory('Row & Column', builder: (_) => const RowColumnScreen()),
  WidgetCategory('Stack & Position', builder: (_) => const StackScreen()),
  WidgetCategory('Scrolling', builder: (_) => const ScrollingScreen()),
  WidgetCategory('Input & Form', builder: (_) => const InputFormScreen()),
  WidgetCategory('Image & Media', builder: (_) => const MediaScreen()),
  WidgetCategory('Card & Material', builder: (_) => const MaterialCardScreen()),
  WidgetCategory('Navigation', builder: (_) => const NavigationScreen()),
  WidgetCategory('Dialog & Overlay', builder: (_) => const OverlayScreen()),
  WidgetCategory('Animation', builder: (_) => const AnimationScreen()),
  WidgetCategory(
    'Styling & Decoration',
    builder: (_) => const DecorationScreen(),
  ),
  WidgetCategory('Sliver', builder: (_) => const SliverScreen()),
  WidgetCategory('Cupertino', builder: (_) => const CupertinoScreen()),
  WidgetCategory('State & Utility', builder: (_) => const UtilityScreen()),
  WidgetCategory(
    'Responsive & Adaptive',
    builder: (_) => const ResponsiveScreen(),
  ),
  WidgetCategory('Accessibility', builder: (_) => const AccessibilityScreen()),
  WidgetCategory('Compare Widgets', builder: (_) => const CompareScreen()),
  WidgetCategory(
    'State Management',
    builder: (_) => const StateManagementScreen(),
  ),
  WidgetCategory('Project Starter', builder: (_) => const StarterScreen()),
];
