from tensorflow import keras
from keras.preprocessing.image import ImageDataGenerator
import matplotlib.image as mpimg
from keras.applications.imagenet_utils import preprocess_input

base_model = keras.models.load_model('model.h5')
base_model.summary()
base_model.pop()
base_model.pop()
base_model.pop()
base_model.pop()
base_model.pop()
base_model.pop()
base_model.pop()
base_model.pop()
base_model.pop()
base_model.pop()
base_model.summary()

base_model.trainable = False

inputs = keras.Input(shape=(155, 70, 1))
# Separately from setting trainable on the model, we set training to False 
x = base_model(inputs, training=False)
x = keras.layers.GlobalAveragePooling2D()(x)
# A Dense classifier with a single unit (binary classification)
outputs = keras.layers.Dense(1)(x)
model = keras.Model(inputs, outputs)
model.summary()


model.compile(loss=keras.losses.BinaryCrossentropy(reduction='sum'), metrics=[keras.metrics.BinaryAccuracy()])

# Create a data generator
datagen_train = ImageDataGenerator(
    samplewise_center=True,  # set each sample mean to 0
    rotation_range=10,  # randomly rotate images in the range (degrees, 0 to 180)
    zoom_range=0.1,  # Randomly zoom image
    width_shift_range=0.1,  # randomly shift images horizontally (fraction of total width)
    height_shift_range=0.1,  # randomly shift images vertically (fraction of total height)
    horizontal_flip=False,  # randomly flip images
    vertical_flip=False,
)  # we don't expect Bo to be upside-down so we will not flip vertically

# No need to augment validation data
datagen_valid = ImageDataGenerator(samplewise_center=True)

# load and iterate training dataset
train_it = datagen_train.flow_from_directory(
    "user/train/",
    target_size=(155, 70),
    color_mode="grayscale",
    class_mode="binary",
    batch_size=8,
)

# load and iterate validation dataset
valid_it = datagen_valid.flow_from_directory(
    "user/valid/",
    target_size=(155, 70),
    color_mode="grayscale",
    class_mode="binary",
    batch_size=8,
)

model.fit(train_it, steps_per_epoch=5, validation_data=valid_it, validation_steps=16, epochs=50)

# Unfreeze the base model
base_model.trainable = True

# It's important to recompile your model after you make any changes
# to the `trainable` attribute of any inner layer, so that your changes
# are taken into account
model.compile(optimizer=keras.optimizers.RMSprop(learning_rate = .000001),  # Very low learning rate
              loss=keras.losses.BinaryCrossentropy(from_logits=True),
              metrics=[keras.metrics.BinaryAccuracy()])


model.fit(train_it, steps_per_epoch=5, validation_data=valid_it, validation_steps=16, epochs=20)


def make_predictions(image_path):
    image = keras.utils.load_img(image_path, target_size=(155, 70), color_mode = "grayscale")
    image = keras.utils.img_to_array(image)
    image = image.reshape(1,155,70,1)
    preds = model.predict(image)
    print(preds)
    return preds


model.save('nodelName.h5')