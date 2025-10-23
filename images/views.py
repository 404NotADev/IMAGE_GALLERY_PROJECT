from rest_framework import viewsets, status, permissions
from rest_framework.response import Response
from rest_framework.parsers import MultiPartParser, FormParser
from drf_yasg.utils import swagger_auto_schema
from .models import ImageItem
from .serializers import ImageItemSerializer
from .utils import upload_image_to_cloudinary

class ImageItemViewSet(viewsets.ModelViewSet):
    queryset = ImageItem.objects.all()
    serializer_class = ImageItemSerializer
    permission_classes = [permissions.IsAuthenticated]
    parser_classes = (MultiPartParser, FormParser)

    @swagger_auto_schema(request_body=ImageItemSerializer)
    def create(self, request, *args, **kwargs):
        serializer = self.get_serializer(data=request.data)
        serializer.is_valid(raise_exception=True)

        image_file = serializer.validated_data.pop('image')
        upload_data = upload_image_to_cloudinary(image_file)

        serializer.save(
            image_url=upload_data['url'],
            cloudinary_public_id=upload_data['public_id']
        )
        return Response(serializer.data, status=status.HTTP_201_CREATED)
