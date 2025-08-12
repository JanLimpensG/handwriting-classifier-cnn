from django.db import models

# Create your models here.
class Images(models.Model):
    image = models.FileField(upload_to="img")