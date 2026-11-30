
from PIL import Image
im = Image.open(r"D:/Data/Work/Project/IQOO-Neo5S/short/tp2.jpg")
print(im.size)
# crop right-bottom region around battery connector
box = (820, 640, 1322, 1020)
c = im.crop(box)
c = c.resize((c.width*3, c.height*3), Image.LANCZOS)
c.save(r"D:/Data/Work/Project/IQOO-Neo5S/short/tp_crop.png")
print("saved", c.size)
