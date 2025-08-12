from tensorflow import keras
from rest_framework.viewsets import ViewSet
from rest_framework.response import Response
from .serializers import UploadSerializer
from django.core.files.storage import default_storage

model = keras.models.load_model('retrainedModelFrans.h5')

def make_predictions(image_path):
        image = keras.utils.load_img(image_path, target_size=(155, 70), color_mode = "grayscale")
        image = keras.utils.img_to_array(image)
        image = image.reshape(1,155,70,1)
        #image = preprocess_input(image)
        preds = model.predict(image)
        print(preds)
        return preds 

# ViewSets define the view behavior.
class UploadViewSet(ViewSet):
    serializer_class = UploadSerializer
    
    

    def list(self, request):
        return Response("GET API")

    def create(self, request):
        file_uploaded = request.data.get('file_uploaded')
        file_name = default_storage.save("filename.jpg", file_uploaded)
        content_type = file_uploaded.content_type
        response = make_predictions("media/" + file_name)
        return Response(response)

