// Language comes from the command line: --input lang=en
#import "@local/xuan:0.1.0": *

#let lang = sys.inputs.at("lang", default: "zh")
#cv(yaml("cv.yaml"), lang: lang)
