from django.db import models

# Create your models here.

class Usuario(models.Model):
    id = models.AutoField(primary_key=True)
    username = models.CharField(max_length=80, null=False, unique=True)
    name= models.CharField(max_length=80, null=False)
    password=models.CharField(max_length=255, null=False)
    auth_key=models.CharField(max_length=255, null=False)
    access_token=models.CharField(max_length=255, null=False)

    def __str__(self):
        return self.username