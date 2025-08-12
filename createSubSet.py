import os
import glob
import shutil

file_loc = 'iam_dataset/FormTags.txt'


d = {}
with open('iam_dataset/FormTags.txt') as f:
    for line in f:
        key = line.split(' ')[0]
        writer = line.split(' ')[1]
        d[key] = writer


#make a counter to count num of writers

select_writer_list = []

from collections import Counter
num_writers = Counter(d.values())
for k,v in num_writers.most_common():
    if v > 5:
        select_writer_list.append(k)


## Now I need list of forms related to these writers
select_forms = []
for k,v in d.items():
    if v in select_writer_list:
        select_forms.append(k)

cwd = os.getcwd()
new_path = os.path.join('iam_dataset','words', '*', '*', '*.png')

for filename in sorted(glob.glob(new_path)):
    image_name = filename.split('\\')[-1]
    file, ext = os.path.splitext(image_name) 
    parts = file.split('-')
    form = parts[0]+'-'+parts[1]
    if form in select_forms:
        dst = os.path.join('iam_dataset','mini_subset',image_name)
        shutil.copy2(filename,dst)

width_list = []
height_list = []
from PIL import Image
new_path = os.path.join('iam_dataset','mini_subset','*.png')
for filename in sorted(glob.glob(new_path)):
    im = Image.open(filename)
    width = im.size[0]
    height = im.size[1]
    width_list.append(width)
    height_list.append(height)

import matplotlib.pyplot as plt
plt.plot(width_list)
plt.ylabel('width')
plt.show()

plt.plot(height_list)
plt.ylabel('height')
plt.show()

print("Avg width: ", sum(width_list)/len(width_list))
print("Avg height: ", sum(height_list)/len(height_list))
