## Abstract

Two-factor authentication for mobile devices has become a necessity at this point. This paper
proposes a novel way to authenticate users using a bio-mechanical mechanism of our bodies:
handwriting. With the use of a Convolutional Neural Network (CNN) and Deep Learning, a
prototype application decides weather or not the person submitting a word is the owner of
the account just by inspecting their handwriting features. The main contributions are: 1) the
design of a CNN model used on a mobile applications backend to authenticate users based on
handwriting; 2) The design and development of a prototype mobile application that puts the
model to the test through a login test case. Experimental results for this model using the IAM
dataset achieved a high accuracy, reaching 94%, with a total of 39 classes. However, another
model was trained using the first one with Transfer Learning, and retrained with a new dataset
consisting of 150 images from 10 authors. These models are individual for each account created,
and have reached accuracies ranging from 81% to 91%.
