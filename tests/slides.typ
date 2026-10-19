#import "@local/xuan:0.1.0": *

#show: slides.with(title: "测试", date: "2026-01-01")

#slide(title: "分步", steps: 3, k => [
  #uncover(k, from: 2)[第二步出现]
  #only(k, at: 3)[只在第三步]
])
#slide(title: "普通")[一页]

#context {
  // title page + 3 steps + 1 plain slide
  assert.eq(counter(page).final().first(), 5)
  // stepped pages share one slide number
  assert.eq(counter("xuan-slide").final().first(), 2)
}
