import matplotlib.pyplot as plt
import numpy as np
import os
os.environ["OPENCV_IO_ENABLE_OPENEXR"]='1'
import cv2

image = cv2.imread("D:\\UU\\Master\\Advanced Graphics\\Assignment1\\build\\Release\\explosion-BVH_Primitives checked.exr", 0)

colormap = plt.get_cmap('gist_earth')
heatmap = (colormap(image) * 2**16).astype(np.uint16)[:,:,:3]
heatmap = cv2.cvtColor(heatmap, cv2.COLOR_RGB2BGR)

cv2.imshow('image', image)
cv2.imshow('heatmap', heatmap)
cv2.waitKey()