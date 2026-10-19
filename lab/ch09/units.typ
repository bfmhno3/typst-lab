// num, qty, qty-range from xuan.
#import "@local/xuan:0.1.0": *
#set page(width: 12cm, height: auto, margin: 1cm)
#show: xuan-base
#set par(first-line-indent: 0pt)

- `num("1234567.891")`：#num("1234567.891")
- `num(-0.000012345)`：#num(-0.000012345)
- `num(1234)`（四位不分组）：#num(1234)
- `qty(9.81, "m/s^2")`：#qty(9.81, "m/s^2")
- `qty(1.2e5, "kg m^-1")`：#qty(120000, "kg m^-1")
- `qty-range(20, 25, "°C")`：#qty-range(20, 25, "°C")
- `qty-range(20, 25, "°C", lang: "en")`：#qty-range(20, 25, "°C", lang: "en")
