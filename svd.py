from PIL import Image
import numpy as np
import sys

filename = sys.argv[1]

img = np.asarray(Image.open(filename+".png"), dtype=np.int32)
w,h,d = img.shape

grayscale = np.zeros((w,h))
for x in range(w):
    for y in range(h):
        grayscale[x,y] = (img[x,y,0] + img[x,y,1] + img[x,y,2])/3#*img[x,y,3]/255

U,S,V = np.linalg.svd(grayscale)

k = int(sys.argv[2])

Uk = U[:,:k]
Sk = S[:k]
Vk = V[:k,:]

compressedMat = (Uk*Sk) @ Vk

print(Uk.shape, Sk.shape, Vk.shape)

Image.fromarray(compressedMat).convert("RGB").save(filename + "2.png")
