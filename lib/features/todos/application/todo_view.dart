enum TodoView {
  today('今日'),
  upcoming('即将到来'),
  all('全部'),
  completed('已完成');

  const TodoView(this.label);

  final String label;
}
