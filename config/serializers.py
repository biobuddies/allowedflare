from django.contrib.auth.models import Group, User
from rest_framework import serializers


class UserSerializer(serializers.HyperlinkedModelSerializer):
    class Meta:  # pyrefly: ignore[bad-override]
        model = User
        fields = ['url', 'username', 'email', 'groups']
        ordering = ['pk']


class GroupSerializer(serializers.HyperlinkedModelSerializer):
    class Meta:  # pyrefly: ignore[bad-override]
        model = Group
        fields = ['url', 'name']
        ordering = ['pk']
