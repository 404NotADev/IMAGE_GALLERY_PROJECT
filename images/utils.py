import cloudinary.uploader

def upload_image_to_cloudinary(image_file):
    upload_result = cloudinary.uploader.upload(image_file)
    return {
        "url":upload_result.get("secure_url"),
        "public_id": upload_result.get("public_id"),
    }