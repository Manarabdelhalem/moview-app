abstract class NavigationEvent {
  const NavigationEvent();
}

class ChangeNavigationIndexEvent extends NavigationEvent {
  final int index;
  const ChangeNavigationIndexEvent( this.index);
}