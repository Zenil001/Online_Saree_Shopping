"""
URL configuration for SriSAICreation project.

The `urlpatterns` list routes URLs to views. For more information please see:
    https://docs.djangoproject.com/en/5.0/topics/http/urls/
Examples:
Function views
    1. Add an import:  from my_app import views
    2. Add a URL to urlpatterns:  path('', views.home, name='home')
Class-based views
    1. Add an import:  from other_app.views import Home
    2. Add a URL to urlpatterns:  path('', Home.as_view(), name='home')
Including another URLconf
    1. Import the include() function: from django.urls import include, path
    2. Add a URL to urlpatterns:  path('blog/', include('blog.urls'))
"""
from django.contrib import admin
from django.urls import path,include
from SriSAICreation_admin import views
# from django.conf.urls import url
# from SriSAICreation_admin.views import HomeView, ChartData
from django.urls import re_path as url

urlpatterns = [
    path('admin/', admin.site.urls),
    path('adminindex/',views.Index),
    path('areatable/',views.ShowArea),
    path('customertable/',views.Showcustomer),
    path('categorytable/',views.Showcategory),
    path('producttable/',views.Showproduct),
    path('productimagetable/',views.ShowproductImage),
    path('ordertable/',views.Showorder),
    path('orderiteam/<int:id>',views.Showorderiteams),
    path('feedback/',views.Showfeedback),
    path('wishlist/',views.wishlist),
    path('appointment/',views.Showappointment),
    path('basic/',views.Shoebasick),
    path('dashboard/',views.Index),
    path('insertarea/',views.insert_area),
    path('insertcategory/',views.insert_category),
    path('insertproduct/',views.insert_product),
    path('deleteareatable/<int:id>',views.Deletearea),
    path('deletecategory/<int:id>',views.DeleteCategory),
    path('deleteproduct/<int:id>',views.Deleteproduct),
    path('delproimage/<int:id>',views.deleteproductImage),
    path('updatearea/<int:id>',views.updatearea),
    path('updatecatogery/<int:id>',views.updatecategory),
    path('updateproduct/<int:id>',views.updateproduct),
    path('updproim/<int:id>',views.updateproductIMAGE),
    path('login/',views.Login),
    path('send_otp/',views.sendotp),
    path('forgotpassword/',views.forgot_pass),
    path('set_password/',views.set_password),
    path('insertproductimage/',views.insert_product_image),
    path('Client/',include('SriSAICreation_client.clienturl')),
    path('contact/',views.showcontact),
    path('logout/',views.Logout),
    path('orderaccept/<int:id>',views.Accept_order),
    path('orderreject/<int:id>',views.reject_order),
    path('Report/',views.reportproduct),
    path('orderreport/',views.orderreport),
    # url(r'home', HomeView.as_view(), name='home'),
    # url(r'^api/chart/data/$', ChartData.as_view(), name="api-data"),
    path('addmyaccount/',views.Myaccountadd),



]
