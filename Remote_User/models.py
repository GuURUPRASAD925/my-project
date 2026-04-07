from django.db import models

# Create your models here.
from django.db.models import CASCADE


class ClientRegister_Model(models.Model):
    username = models.CharField(max_length=30)
    email = models.EmailField(max_length=30)
    password = models.CharField(max_length=10)
    phoneno = models.CharField(max_length=10)
    country = models.CharField(max_length=30)
    state = models.CharField(max_length=30)
    city = models.CharField(max_length=30)

class drowsiness_details_model(models.Model):

    names= models.CharField(max_length=300)
    reg_State= models.CharField(max_length=300)
    driver_dl_no= models.CharField(max_length=300)
    vehicle_status= models.CharField(max_length=300)
    driver_steering_behavior= models.CharField(max_length=300)
    driver_drowsiness_status= models.CharField(max_length=300)
    causeOf_drowsiness= models.CharField(max_length=300)
    detection_speed= models.CharField(max_length=300)
    detection_place= models.CharField(max_length=300)
    detection_city= models.CharField(max_length=300)
    detection_time= models.CharField(max_length=300)
    detection_date= models.CharField(max_length=300)


class drowsiness_classification_model(models.Model):
    names = models.CharField(max_length=300)
    reg_State = models.CharField(max_length=300)
    driver_dl_no = models.CharField(max_length=300)
    vehicle_status = models.CharField(max_length=300)
    driver_steering_behavior = models.CharField(max_length=300)
    driver_drowsiness_status = models.CharField(max_length=300)
    causeOf_drowsiness = models.CharField(max_length=300)
    detection_speed = models.CharField(max_length=300)
    detection_place = models.CharField(max_length=300)
    detection_city = models.CharField(max_length=300)
    detection_time = models.CharField(max_length=300)
    detection_date = models.CharField(max_length=300)
    classification = models.CharField(max_length=300)


class search_ratio_model(models.Model):
    names = models.CharField(max_length=300)
    ratio = models.CharField(max_length=300)


class detection_accuracy(models.Model):

    names = models.CharField(max_length=300)
    ratio = models.CharField(max_length=300)

