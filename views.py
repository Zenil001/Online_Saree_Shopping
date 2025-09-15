from django.shortcuts import render,redirect
from SriSAICreation_admin.models import area,customer,category,Products,product_image,order,order_items,feedback,appointment,Wishlist,Contactus
from SriSAICreation_admin.form import AreaForm,CategoryForm,ProductForm,productimageForm,AddmyaccountForm
from django.conf import settings
from django.core.mail import send_mail
import random
import sys
from SriSAICreation_admin.function import handle_uploaded_file
from datetime import date
# Create your views here.
from django.contrib import messages
from django.db import connection
from django.shortcuts import render
# from django.views.generic import View
# from rest_framework.views import APIView
# from rest_framework.response import Response


# class HomeView(View):
#     def get(self, request, *args):
#         return render(request, 'adminindex.html', {"customers": 10})

# class ChartData(APIView):
#     authentication_classes = []
#     permission_classes = []

#     def get(self, request, format=None):
#         #qs = Company.objects.all()
#         cursor = connection.cursor()
#         cursor.execute('''select * from Products;''')
#         qs = cursor.fetchall()
#         print("------------+++++++++++++++++++-----------------")
#         labels = []
#         default_items = []

#         for item in qs:
#             labels.append(item[0])
#             default_items.append(item[1])
#         print('------------------sqs',qs)
#         data = {
#             "labels": labels,
#             "default": default_items,
#         }
#         return Response(data)

def Index(request):
    user = customer.objects.all().count()
    order1= order.objects.all().count()
    Feed= feedback.objects.all().count()
    appo= appointment.objects.all().count()

    data = order.objects.filter(order_status=0).order_by('-order_id')[:10]
    print(Feed,'-------------------------',user)
    return render(request,'adminindex.html',{'user':user,'order1':order1,'feedback':Feed,'appoint':appo,'panding':data})



def ShowArea(request):
    if 'Admin_id' in request.session:
        a=area.objects.all()
        return render(request,'Area_table.html',{'area':a})
    else:
        return redirect('/login/')
def wishlist(request):
    if 'Admin_id' in request.session:
        wi=Wishlist.objects.all()
        return render(request,'wishlist.html',{'wish':wi})
    else:
        return redirect('/login/')

def Showcustomer(request):
    if 'Admin_id' in request.session:
        c=customer.objects.all()
        return render(request,'customer_table.html',{'customer':c})
    else:
        return redirect('/login/')

def Showcategory(request):
    if 'Admin_id' in request.session:
        s=category.objects.all()
        return render(request,'category_table.html',{'category':s})
    else:
        return redirect('/login/')

def Showproduct(request):
    if 'Admin_id' in request.session:
        p=Products.objects.all()
        return render(request,'product_table.html',{'Products':p})
    else:
        return redirect('/login/')

def ShowproductImage(request):
    if 'Admin_id' in request.session:
        pi=product_image.objects.all()
        return render(request,'ProductImage_table.html',{'productimage':pi})
    else:
        return redirect('/login/')

def Showorder(request):
    if 'Admin_id' in request.session:
        o=order.objects.all().order_by('-order_id')
        return render(request,'order_table.html',{'order':o})
    else:
        return redirect('/login/')

def Showorderiteams(request,id):
    if 'Admin_id' in request.session:
        oid=order_items.objects.filter(order_id=id)
        print("_________",)
        return render(request,'order_iteamtable.html',{'ordv':oid})
    else:
        return redirect('/login/')
def Showfeedback(request):
    if 'Admin_id' in request.session:
        f =feedback.objects.all()
        return render(request,'feedback_table.html',{'feedback':f})
    else:
        return redirect('/login/')
def Showappointment(request):
    if 'Admin_id' in request.session:
        ap=appointment.objects.all()
        return render(request,'appointment_table.html',{'appo':ap})
    else:
        return redirect('/login/')
def Shoebasick(request):
    return render(request,'basic_elements.html')

def Showindex(request):
    if 'Admin_id' in request.session:
        user = customer.objects.all().count()
        return render(request,'clientindex.html',{'user':user})
    else:
        return redirect('/login/')
def insert_area(request):
    if request.method == "POST":
        area=AreaForm(request.POST)
        print("________",area.errors)

        if area.is_valid():
            try:
                area.save()
                return redirect("/areatable")
            except:
                print("________",sys.exc_info())
    else:
        area=AreaForm()
    return render(request,'insertArea.html',{'InsertArea':area})


def insert_category(request):
    if request.method == "POST":
        category=CategoryForm(request.POST)
        print("________",category.errors)

        if category.is_valid():
            try:
                category.save()
                return redirect("/categorytable")
            except:
                print("________",sys.exc_info())
    else:
        category=CategoryForm()
    return render(request,'insertCategory.html',{'InsertCategory':category})

def insert_product(request):
    cat = category.objects.all()
    if request.method == "POST":
        product=ProductForm(request.POST,request.FILES)
        print("________",product.errors)

        if product.is_valid():
            try:
                handle_uploaded_file(request.FILES['image'])
                product.save()
                return redirect("/producttable")
            except:
                print("________",sys.exc_info())
    else:
        product=ProductForm()
    return render(request,'insertproduct.html',{'InsertProduct':product, 'cate':cat})



def insert_product_image(request):
    ipi=Products.objects.all()
    if request.method == "POST":
        pro=productimageForm(request.POST,request.FILES)
        print("________",pro.errors)

        if pro.is_valid():
            try:
                handle_uploaded_file(request.FILES['image_path'])
                pro.save()
                return redirect('/productimagetable/')
            except:
                print("________",sys.exc_info())
    else:
        pro = productimageForm()
    return render(request,'insertproductIMAGE.html',{'form':pro,'cate':ipi})


def Deletearea(request,id):
    Area=area.objects.get(area_id=id)
    Area.delete()
    return redirect('/areatable/')

def DeleteCategory(request,id):
    Category=category.objects.get(category_id=id)
    Category.delete()
    return redirect('/categorytable/')

def Deleteproduct(request,id):
    Product=Products.objects.get(product_id=id)
    Product.delete()
    return redirect('/producttable/')

def deleteproductImage(request,id):
    Prod=product_image.objects.get(image_id=id)
    Prod.delete()
    return redirect('/productimagetable/')

def updatearea(request,id):
    a=area.objects.get(area_id=id)
    if request.method=='POST':
        Area=AreaForm(request.POST,instance=a)
        print("Error in Updatearea",Area.errors)
        if Area.is_valid():
            try:
                Area.save()
                return redirect('/areatable/')
            except:
                print("Error in Updare area",sys.exc_info())
    else:
        a = area.objects.get(area_id=id)
    return render(request,'UpdateArea.html',{'Area':a})


def updatecategory(request,id):
    c=category.objects.get(category_id=id)
    if request.method=='POST':
        Category=CategoryForm(request.POST,instance=c)
        print("Error in Update category",Category.errors)
        if Category.is_valid():
            try:
                Category.save()
                return redirect('/categorytable/')
            except:
                print("Error in  update categery",sys.exc_info())
    else:
        c=category.objects.get(category_id=id)
    return  render(request,'Updatecatogery.html',{'Catogery':c})

def updateproduct(request,id):
    p =Products.objects.get(product_id=id)
    cat = category.objects.all()
    if request.method == 'POST':
        prod=ProductForm(request.POST,request.FILES,instance=p)
        print("Error in Update category",prod.errors)
        if prod.is_valid():
            try:
                handle_uploaded_file(request.FILES['image'])
                prod.save()
                return redirect('/producttable/')
            except:
                print("Error in  update categery", sys.exc_info())
    else:
        p = Products.objects.get(product_id=id)
    return render(request,'Updateproduct.html', {'Product': p,'cate':cat})



def updateproductIMAGE(request,id):
    pr = Products.objects.all()
    if request.method == 'POST':
        p = product_image.objects.get(image_id=id)
        prod=productimageForm(request.POST,request.FILES,instance=p)
        print("Error in Update product image",prod.errors)
        if prod.is_valid():
            try:
                handle_uploaded_file(request.FILES['image_path'])
                prod.save()
                return redirect('/productimagetable/')
            except:
                print("Error in  update pr img", sys.exc_info())
    else:
        p = product_image.objects.get(image_id=id)
    return render(request, 'UpdateproductIMAGE.html', {'prod': p,'cate':pr})


def Login(request):
    if request.method == "POST":
        print("method post--------------------")
        Email=request.POST["Email"]
        Password=request.POST["Password"]
        val=customer.objects.filter(email=Email,password=Password,is_admin=0).count()
        print(val)
        print("-------",Email,"-------",Password)
        if val == 1:
            data = customer.objects.filter(email=Email, password=Password, is_admin=0)
            for item in data:
                request.session['Admin_id'] = item.customer_id
                request.session['Admin_Email'] = item.email
                request.session['Admin_pass'] = item.password
                if request.POST.get("remember"):
                    response = redirect('/adminindex/')
                    response.set_cookie('admin_mail', request.POST['Email'], 3600 * 24 * 365 * 2)
                    response.set_cookie('admin_pass', request.POST['Password'], 3600 * 24 * 365 * 2)
                    return response
            return redirect('/dashboard/')
        else:
            messages.error(request,"Invalid username and Password")
            return redirect('/login/')
    else:
        if request.COOKIES.get('admin_mail'):
            return render(request, "login.html",{'a_mail': request.COOKIES['admin_mail'], 'a_pass': request.COOKIES['admin_pass']})
        return render(request,"login.html")

def Logout(request):
    del request.session['Admin_id']
    del request.session['Admin_Email']
    del request.session['Admin_pass']
    return redirect('/login/')

def forgot_pass(request):
    return render(request,'forgotpassword.html')

def sendotp(request):
    otp1 = random.randint(10000 ,99999)
    e = request.POST['email']
    print('------------------------e',e)
    request.session['temail']= e
    obj = customer.objects.filter(email=e,is_admin=0).count()
    print('-------------------------------------obj',obj)
    if obj == 1:
        val = customer.objects.filter(email=e).update(otp=otp1 , otp_used=0)
        print('-----------------------------------------val',val)
        subject = 'OTP Verification'
        message = str(otp1)
        email_from = settings.EMAIL_HOST_USER
        recipient_list = [e, ]
        send_mail(subject, message , email_from , recipient_list)
    return render(request,'set_password.html')



def set_password(request):
    if request.method == "POST":
        T_otp = request.POST['otp']
        T_pass = request.POST['pass']
        T_cpass = request.POST['cpass']

        if T_pass == T_cpass:
            e = request.session['temail']
            val = customer.objects.filter(email=e,otp = T_otp,otp_used=0).count()

            if val == 1:
                customer.objects.filter(email = e).update(otp_used = 1,password=T_pass)
                return redirect("/login/")
            else:
                messages.error(request,"Invalid OTP")
                return render(request,"forgotpassword.html")
        else:
            messages.error(request,"New Password and Confirm password does not match")
            return render(request,"set_password.html")
    else:
        return redirect("/forgotpassword/")

def showcontact(request):
    if 'Admin_id' in request.session:
        cu=Contactus.objects.all()
        return render(request,"contactusadmin.html",{'icontact':cu})
    else:
        return redirect('/login/')
    
    
def Accept_order(request,id):
    Order = order.objects.get(order_id=id)
    print(Order.order_id)
    # print('oi-----------',oi)
    Order.order_status = "1"
    Order.save()
    return redirect("/ordertable/")


def reject_order(request,id):
    Reject=order.objects.get(order_id=id)
    Reject.order_status = 2
    Reject.save()
    return redirect("/ordertable/")

def reportproduct(request):
    cat = category.objects.all()
    if request.method == "POST":
        sd = request.POST.get('scat')
        order_dt = Products.objects.filter(category_id=sd)
    else:
        order_dt = Products.objects.all()
    return render(request,"Report.html",{'order':order_dt,'Products':cat})

def orderreport(request):
    da= date.today().strftime("%Y-%m-%d")
    rt = order.objects.all()
    if request.method == "POST":
        st =request.POST.get('sdate')
        set =request.POST.get('sdat')
        ro =order.objects.filter(order_date__range=[st,set])
    else:
        ro=order.objects.all()
    return render (request,"Datereport.html",{'orderrep':ro,'orderr':rt})

def Myaccountadd(request):
    if 'Admin_id' in request.session:
        ar = area.objects.all()
        id = request.session['Admin_id']
        print(id)
        ma = customer.objects.get(customer_id=id)
        if request.method == 'POST':
            mac = AddmyaccountForm(request.POST, instance=ma)
            print("Error ", mac.errors)
            if mac.is_valid():
                try:
                    mac.save()
                    return redirect('/addmyaccount/')
                except:
                    print("Error in update registration", sys.exc_info())
        else:
            ma = customer.objects.get(customer_id=id)
        return render(request, "Addmyaccount.html", {'addmyaccount': ma, 'area': ar})
    else:
        return redirect('/login/')

