from tensorflow import keras
from tensorflow import keras
from keras.preprocessing.image import ImageDataGenerator
import matplotlib.image as mpimg
from keras.applications.imagenet_utils import preprocess_input

model = keras.models.load_model('modelName.h5')

def make_predictions(image_path):
    image = keras.utils.load_img(image_path, target_size=(155, 70), color_mode = "grayscale")
    image = keras.utils.img_to_array(image)
    image = image.reshape(1,155,70,1)
    #image = preprocess_input(image)
    preds = model.predict(image)

    print(preds)
    return preds

make_predictions('path/fileName.jpg')