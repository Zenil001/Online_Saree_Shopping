from django import forms
from SriSAICreation_admin.models import appointment,customer,feedback,Contactus

class AppointmentForm(forms.ModelForm):
    class Meta:
        model=appointment
        fields=["customer_id","appointment_date","appointment_time","appointment_status","no_of_people","customer_phnumber","customer_addresh"]


class RegistationForm(forms.ModelForm):
    class Meta:
        model=customer
        fields=["first_name","last_name","phone_number","email","password","Address","area_id","otp","otp_used","is_admin"]




class ContactusForm(forms.ModelForm):
    class Meta:
        model=Contactus
        fields=["contact_id","Name","Email","Message"]
