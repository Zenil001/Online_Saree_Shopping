from django import forms
from SriSAICreation_admin.models import area,category,Products,product_image,customer
class AreaForm(forms.ModelForm):
    class Meta:
        model=area
        fields=["area_name"]

class CategoryForm(forms.ModelForm):
    class Meta:
        model=category
        fields=["category_name","description"]

class ProductForm(forms.ModelForm):
    image= forms.FileField()
    class Meta:
        model=Products
        fields=["product_name","description","price","material","quantity","image","category_id"]

class productimageForm(forms.ModelForm):
    image_path = forms.FileField() #for creating file input
    class Meta:
        model= product_image
        fields=["image_path","product_id"]
class AddmyaccountForm(forms.ModelForm):
    class Meta:
        model=customer
        fields=["first_name","last_name","phone_number","email","password","Address","area_id","otp","otp_used","is_admin"]