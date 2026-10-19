#import "@local/xuan:0.1.0": *

#show: homework.with(course: "测试", title: "三道题", show-solutions: false)

#problem(points: 10)[甲]
#solution[答案甲]
#problem(points: 20, title: "乙")[乙]
#problem(points: 5)[丙]
#problem[没有分值的题目不计入总分]

#context {
  let values = query(<xuan-problem>).map(m => m.value)
  assert.eq(values, (10, 20, 5, none))
  assert.eq(values.filter(v => v != none).sum(), 35)
}
