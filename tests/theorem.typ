#import "@local/xuan:0.1.0": *
#show: xuan-base

= 第一章
#theorem[甲] <t1>
#lemma[乙] <t2>
#proof[略。]
#example[丙] <t3>

= 第二章
#theorem[丁] <t4>

#context {
  // One counter is shared by all environments and restarts at each chapter.
  let n(l) = counter(figure.where(kind: "xuan-theorem")).at(l).first()
  assert.eq((n(<t1>), n(<t2>), n(<t3>), n(<t4>)), (1, 2, 3, 1))
  // `proof` is unnumbered.
  assert.eq(query(figure.where(kind: "xuan-theorem")).len(), 4)
}
