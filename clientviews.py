import sys
from django.conf import settings
from django.shortcuts import render, redirect
import random
from django.contrib import messages
from django.views.decorators.csrf import csrf_exempt

from SriSAICreation_admin.models import Products, category, appointment, customer, area, feedback, Wishlist, Contactus,product_image, CartTable,order,order_items
from SriSAICreation_client.clientform import AppointmentForm, RegistationForm, ContactusForm
from django.core.mail import send_mail
from datetime import date
from django.http import JsonResponse
from .cart import client_Cart


# Create your views here.


def ClientIndex(request):
    f = feedback.objects.all()
    re = Products.objects.all().order_by('-product_id')[:4]

    return render(request, 'clientindex.html', {'feedback': f, 'recent': re})


def wishlist(request):
    w = Wishlist.objects.all()
    return render(request, 'clientwishlist.html', {'wishlist': w})


def Clientshop(request, id):
    m = Products.objects.filter(category_id=id).count()
    if id == 0:
        ca = category.objects.all()
        p = Products.objects.all()
    else:
        ca = category.objects.all()
        p = Products.objects.filter(category_id=id)
        m = Products.objects.filter(category_id=id).count()
        print('else ==============================',m)
    return render(request, 'shop.html', {'products': p, 'cat': ca, 'mno': m, 'pr': id})


def ClientDetailsofsaree(request, id):
    pi = Products.objects.get(product_id=id)
    im = product_image.objects.filter(product_id=id)
    return render(request, 'blog-details.html', {'PRODUCT': pi, 'image': im})


def DropdownCategory(request):
    c = category.objects.all()
    return render(request, 'cl'
                           'ient_header_footer.html', {'category': c})
def clientlogin(request):
    if request.method == "POST":
        Email = request.POST["Email"]
        Password = request.POST["Password"]

        val = customer.objects.filter(email=Email, password=Password, is_admin=1).count()
        print(val)
        print("-------", Email, "-------", Password)
        if val == 1:
            data = customer.objects.filter(email=Email, password=Password, is_admin=1)
            for item in data:
                request.session['Customer_id'] = item.customer_id
                request.session['Customer_Email'] = item.email
                request.session['Client_pass'] = item.password
                request.session['Phone_Number'] = item.phone_number

                if 'cart' in request.session:
                    product_ids = request.session['cart'].keys()
                    print("------product_ids----", product_ids)
                    # products = Product.objects.filter(product_id__in=product_ids)
                    for product in product_ids:
                        print('prouctsidddddddddddddddddddddd', product)
                        val = request.session['cart'][product]
                        count = 0
                        list1 = []
                        for item in val:
                            print('value items', val[item])
                            list1.append(val[item])
                            count = count + 1
                            if count == 4:
                                uid = request.session['Customer_id']
                                d = date.today()
                                print("------------------------------------------------------------client_id id", uid)
                                cc1 = CartTable.objects.filter(customer_id_id=uid, product_id_id=list1[0]).count()
                                print("333333333333333333333333333333333333333333333333333 ", cc1)
                                if cc1 == 0:
                                    print("++++++++++++++++++++++++++", list1[0], list1[1], list1[2])
                                    uid = request.session['Customer_id']
                                    print("88888888888888888888888888888888888888888888888888888888888888888888")
                                    c = CartTable(customer_id_id=uid, product_id_id=list1[0], date=d,
                                             quantity=int(list1[1]),
                                             Total=int(list1[1]) * int(list1[2]))
                                    c.save()
                                else:
                                    print('elsesd list 1--------------', list1)
                                    c = CartTable.objects.get(product_id_id=list1[0], date=d)
                                    c.total_qty = c.quantity + int(list1[1])
                                    c.save()
                cart = client_Cart(request)
                cart.clear()



                if request.POST.get("remember"):
                    response = redirect('/Client/clientIndex/')
                    response.set_cookie('client_mail', request.POST['Email'], 3600 * 24 * 365 * 2)
                    response.set_cookie('customer_pass', request.POST['Password'], 3600 * 24 * 365 * 2)
                    return response
            return redirect('/Client/clientIndex/')
        else:
            messages.error(request, "Invalid username and Password")
            return redirect('/Client/clientlogin/')
    else:
        if request.COOKIES.get('client_mail'):
            return render(request, "clientlogin.html",
                          {'c_mail': request.COOKIES['client_mail'], 'c_pass': request.COOKIES['customer_pass']})
        return render(request, "clientlogin.html")



def AppointmentClient(request):
    if 'Customer_id' in request.session:
        cust = request.session['Customer_id']
        print("-------",cust)
        da = date.today().strftime("%Y-%m-%d")
        print(da)

        if request.method == "POST":
            ap = AppointmentForm(request.POST)
            print("___________", ap.errors)
            print(ap)

            if ap.is_valid():
                try:
                    ap.save()
                    return redirect("/Client/clientIndex/")
                except:
                    print("_______", sys.exc_info())
        else:
            ap = AppointmentForm()
        return render(request, 'Appointment.html', {'appoint': ap, 'Cust': cust, 'date': da})
    else:
        return redirect('/Client/clientlogin/')


def clientlogout(request):
    del request.session['Customer_id']
    del request.session['Customer_Email']
    del request.session['Client_pass']
    del request.session['Phone_Number']
    return redirect('/Client/clientlogin/')


def clientforgotpasswoard(request):
    return render(request, 'clientforgotpasswoard.html')


def clientsendotp(request):
    otp1 = random.randint(10000, 99999)
    e = request.POST["Email"]

    request.session['temail'] = e
    obj = customer.objects.filter(email=e).count()

    if obj == 1:
        val = customer.objects.filter(email=e).update(otp=otp1, otp_used=0)

        subject = 'OTP Verification'
        message = str(otp1)
        email_from = settings.EMAIL_HOST_USER
        recipient_list = [e, ]

        send_mail(subject, message, email_from, recipient_list)

        return render(request, 'clientset_password.html')


def Clientset_password(request):
    if request.method == "POST":
        T_otp = request.POST['otp']
        T_pass = request.POST['pass']
        T_cpass = request.POST['cpass']

        if T_pass == T_cpass:
            e = request.session['temail']
            val = customer.objects.filter(email=e, otp=T_otp, otp_used=0).count()

            if val == 1:
                customer.objects.filter(email=e).update(otp_used=1, password=T_pass)
                return redirect("/Client/clientlogin/")
            else:
                messages.error(request, "Invalid OTP")
                return render(request, "clientforgotpasswoard.html")
        else:
            messages.error(request, "New Password and Confirm password does not match")
            return render(request, "clientset_password.html")
    else:
        return redirect("/Client/clientforgotpass/")


def ClientRegistation(request):
    ar = area.objects.all()
    if request.method == "POST":
        re = RegistationForm(request.POST)
        print("___________", re.errors)

        if re.is_valid():
            try:
                re.save()
                return redirect("/Client/clientlogin/")
            except:
                print("_______", sys.exc_info())
    else:
        re = RegistationForm()
    return render(request, 'clientregistation.html', {'regis': re, 'area': ar})


def load_collection(request):
    print("_______________-Load Collection__________")
    c = category.objects.all()
    return render(request, "loadcollection.html", {'category': c})


def deletewishlist(request, id):
    wa = Wishlist.objects.get(wishlist_id=id)
    wa.delete()
    return redirect('/Client/Clientwishlist/')


def insert_wishlist(request):
    if 'Customer_id' in request.session:
        print('-----------------session', request.session['Customer_id'])
        if request.method == 'POST':
            pid = request.POST.get('product_id')
            d = date.today()
            id = request.session['Customer_id']
            val = Wishlist.objects.filter(product_id=pid, customer_id=id).count()
            print('--------------------------------val', val)
            if val == 1:
                messages.error(request, "The Products is already in wishlist.")
                return redirect('/Client/Clientwishlist/')
            else:
                print("______________in side else", pid, id, d)
                w = Wishlist(product_id_id=pid, customer_id_id=id, wishlist_date=d)
                w.save()
                return redirect('/Client/Clientwishlist/')
        else:
            return redirect('/Client/shop/0')
    else:
        return redirect('/Client/clientlogin/')

def Inscountactus(request):
    if request.method == "POST":
        co = ContactusForm(request.POST)
        print("___________", co.errors)

        if co.is_valid():
            try:
                co.save()
                return redirect("/Client/clientIndex/")
            except:
                print("_______", sys.exc_info())
    else:
        co = ContactusForm()
    return render(request, 'clientcontact.html', {'con': co})


def Myaccount(request):
    if 'Customer_id' in request.session:
        ar = area.objects.all()
        id = request.session['Customer_id']
        print(id)
        ma = customer.objects.get(customer_id=id)
        if request.method == 'POST':
            mac = RegistationForm(request.POST, instance=ma)
            print("Error In Update Registration", mac.errors)
            if mac.is_valid():
                try:
                    mac.save()
                    return redirect('/Client/myaccount/')
                except:
                    print("Error in update registration", sys.exc_info())
        else:
            ma = customer.objects.get(customer_id=id)
        return render(request, "Myaccount.html", {'myaccount': ma, 'area': ar})
    else:
        return redirect("/Client/clientlogin/")


def p_filter(request, id, sp, ep):
    if id == 0:
        cat = category.objects.all()
        print(id, '====================================')
        pro = Products.objects.filter(price__gte=sp, price__lte=ep)
        print("___________________", pro)
        pr = Products.objects.filter(price__range=[sp, ep]).count()
        if pr == 0:
            messages.error(request, "No Match Found!! Plese Select Accurate Price ,Range For this Product!!")
            return render(request, "shop.html", {'Products': pro, 'pr': id,'cat': cat})
        else:
            return render(request, "shop.html", {'cat': cat, 'products': pro, 'pr': id})
    else:
        cat = category.objects.all()
        pro = Products.objects.filter(category_id=id, price__gte=sp, price__lte=ep)
        print("____________________", pro)
        pr1 = Products.objects.filter(category_id=id)
        pr = Products.objects.filter(category_id=id, price__range=[sp, ep]).count()
        if pr == 0:
            messages.error(request, "No Match Found!! Plese Select Accurate Price ,Range For this Product!!")
            return render(request, "shop.html", {'Products': pro, 'pr': id,'cat': cat})
        else:
            return render(request, "shop.html", {'cat': cat, 'products': pro, 'pr': id, 'Products': pr1})


def autosuggest(request):
    if 'term' in request.GET:
        qs = Products.objects.filter(product_name__contains=request.GET.get('term'))
        print('-----------------------', qs)
        names = list()
        for x in qs:
            print('-----------------', x)
            names.append(x.product_name)
        return JsonResponse(names, self=False)
    return render(request, "client_header_footer.html")


def Search(request):
    if request.method == "GET":
        name = request.GET["product_name"]
        print("__________productname_________",name)
        prod = Products.objects.filter(product_name__startswith=name)
        print("___________Name____________",prod)
        pro = Products.objects.filter(product_name__startswith=name).count()
        print("____________count__________",pro)
        if pro == 0:
            return redirect('/Client/clientIndex/')
        else:
            return render(request,"shop.html",{'products': prod})
    else:
        prod = Products.objects.all()
    return render(request, 'shop.html', {'products': prod})


def Client_Insert_feed(request):
    if 'Customer_id' in request.session:
        if request.method == 'POST':
            print('inside post feedback')
            feed = request.POST.get('description')
            prid = request.POST.get('pid')
            print('feedback Products id================', prid)
            rate = request.POST.get('rate')
            id = request.session['Customer_id']
            d = date.today()
            f = feedback(customer_id_id=id, product_id_id=prid, rating=rate, description=feed, feedback_date=d)
            f.save()
            return redirect('/Client/detailsofsaree/%s' % prid)
        else:
            print('inside get')
            pass
        return render(request, 'blog-details.html')
    else:
        print('Client id not found')
        return render(request, 'clientlogin.html')


def itemcart(request):
    if 'Customer_id'in request.session:
        id_C =request.session['Customer_id']
        c = CartTable.objects.filter(customer_id=id_C)
        print('------------------customer',c)
        sum = 0
        for val in c:
            sum=sum+(val.product_id.price * val.quantity)
        print("----------sum---",sum)
        shipping = sum + 500
        return render(request,"cart.html",{"item":c,"total":sum,"shipping":shipping})
    else:
        z=CartTable.objects.all()
        cart = client_Cart(request)
        total = cart.get_total_price()
        print(total)
        shipping=total + 500
    return render(request, 'cart.html', {'cart':z,'total':total,'shipping':shipping})

def InsertCart(request):
    if request.method=="POST":
        if 'Customer_id' in request.session:
            print('Inside---------------------------------------')
            qty = request.POST.get("qty")
            pid = request.POST.get("pid")
            id = request.session['Customer_id']
            prid = Products.objects.get(product_id=pid)
            val = CartTable.objects.filter(product_id=prid, customer_id=id).count()
            if val == 1:
                messages.error(request, "Already in cart")
            else:
                print("------------",prid)
                amt = int(qty) * int(prid.price)
                d = date.today()
                ca =CartTable(product_id_id=pid,customer_id_id=id,quantity=qty,Total=amt,date=d)
                print('=================================ca',ca)
                ca. save()
            return redirect("/Client/icart/")
        else:
            print("inside cart function")
            qty=request.POST['qty']
            pid=request.POST['pid']
            cart=client_Cart(request)
            PROduct=Products.objects.get(product_id=pid)
            print(PROduct)
            cart.add(product=PROduct,quantity=int(qty))
            print(cart)
            return redirect("/Client/icart/")

def update_quantity(request,id):
    if 'Customer_id' in request.session:
        qty = request.GET.get('qty')
        val = CartTable.objects.get(cart_id=id)
        new_qty = int(qty)
        total = new_qty * int(val.product_id.price)
        val =CartTable.objects.filter(cart_id=id).update(quantity=new_qty,Total=total)

        return redirect('/Client/icart/')
    else:
        cart = client_Cart(request)
        product = Products.objects.get(product_id=id)
        print(product)
        qty = request.GET.get('qty')

        if int(qty) >0:
            cart.add(Products=product,quantity=int(qty),update_quantity=True)
            print(cart)
    return redirect('/Client/icart/')


def Checkout(request,id):
   if 'Customer_id' in request.session:
       cid = request.session['Customer_id']
       user = customer.objects.get(customer_id=cid)

       od=order.objects.filter(order_id=id)
       oit=order_items.objects.filter(order_id_id=id)
       total = 0
       for data in oit:
           total = int(data.product_id.price) * int(data.quantity)
       ship = 500
       gt = total + ship
       return render(request,"check-out.html",{'user':user,'cart':oit,'sub':total,'ship':ship,'total': gt})
   else:
       return redirect('/Client/clientlogin/')


def delete_cartItem(request, id):
    if 'Customer_id' in request.session:
        product = CartTable.objects.get(cart_id=id)
        print('delete cart item ',id)
        product.delete()
        return redirect("/Client/icart/")
    else:
        cart = client_Cart(request)
        p = Products.objects.get(product_id=id)
        cart.remove(p)
        return redirect("/Client/icart/")


def clear_Cart(request):
    if 'Customer_id' in request.session:
        print('clear cart')
        ca = CartTable.objects.all()
        ca.delete()
        return redirect('/Client/icart/')
    else:
       cart = client_Cart(request)
       cart.clear()
    return redirect('/Client/icart/')

@csrf_exempt
def OrderSuccess(request):
    return render(request, "Clientsuccess.html")

@csrf_exempt
def place_order_online(request, id):
    print('inside place order----------------------------')
    if request.session.has_key('Customer_id'):
        print('----------------------------inside login users')
        uid = request.session['Customer_id']
        ca = CartTable.objects.filter(customer_id_id=uid)
        amt = 0

        print('________________________________________',ca)
        for val in ca:
            quen =val.quantity
            print("__________________QQQQQQQQQQQQQQQQQQQUUUUUUUUUUUUUUUUNNNN__________",quen)
            piid =val.product_id
            amt = amt + (int(val.product_id.price) * int(val.quantity))
            Z=Products.objects.get(product_id=piid.product_id)
            print("_________________pRODUCT OBJECTSSSSSSSSSSSSSSSSSSS---",Z)
            print(Z.product_id,"_______________",Z.quantity)
            Z.quantity = Z.quantity-quen

            Z.save()
        # prod = Products.objects.(product_id=piid)
        # prod.quentity -= quen
        # prod.save()
        amt = amt + 500


        # date1 = date.today().strftime("%Y-%m-%d")
        # o = order(customer_id_id=uid, order_amount=amt, order_date=date1, payment_status='2', order_status=0)
        # o.save()

        # print('----------------------------------------------order',o)
        oid = order.objects.latest('order_id')
        oid1=order.objects.filter(order_id=oid.order_id).update(payment_status="2")
        c = CartTable.objects.filter(customer_id_id=uid)
        c1 = CartTable.objects.filter(customer_id_id=uid).count()
        print(c,c1,"________________________________________________________________________")
        if c1 >= 1:
            for data in c:
                pid = data.product_id_id
                qty = data.quantity
                pri = data.product_id.price
                total = int(qty) * pri
                od = order_items(quantity=int(qty), product_id_id=pid, order_id_id=oid.order_id,
                                   total_price=total)
                od.save()
            e = request.session['Customer_Email']
            obj = customer.objects.filter(email=e).count()
            val = customer.objects.get(email=e)
            if obj == 1:
                ord1 = order_items.objects.filter(order_id_id=id)
                subject = 'Order Conformation'
                message = f'Dear {val.first_name} {val.last_name}, \n\n\t ' \
                          f'Your order has been accepted and will arrive soon. ' \
                          f'Order details are as follows:'
                message += f'\n---------------------------------------------------------------------'
                message += f'\n  Product name'
                message += f'\n----------------------------------------------------------------------'
                for data in ord1:
                    print("---------------------------------", data)
                    message += f'\n {data.product_id.product_name}'
                message += f'\n----------------------------------------------------------------------'
                message += f'\n  Total \t\t\t {amt}'
                message += f'\n----------------------------------------------------------------------'
                message += f'\n\n Thank uou,\n Regards  Kashi Se Kanci'
                email_from = settings.EMAIL_HOST_USER
                recipient_list = [e, ]
                send_mail(subject, message, email_from, recipient_list)
        else:
            messages.error(request, "You don't have any product in your Cart!")
            return render(request, "check-out.html")
        c_delete = CartTable.objects.filter(customer_id_id=uid)
        c_delete.delete()
        return redirect("/Client/OrderSucess/")
    return render(request, 'check-out.html')


def orderhistory(request):

            if request.session.has_key('Customer_id'):
                print('----------------------------inside login users')
                uid = request.session['Customer_id']
                ord = order.objects.filter(customer_id=uid).order_by('-order_id')
                return render(request,"clienthistory.html",{'osa':ord})
            else:
                return redirect('/Client/clientlogin/')

def ordersave(request):

    if request.session.has_key('Customer_id'):
        print('----------------------------inside login users')
        uid = request.session['Customer_id']
        ca = CartTable.objects.filter(customer_id_id=uid)
        ca1 = CartTable.objects.filter(customer_id_id=uid).count()
        if ca1==0:
            ship=0
            messages.error(request,"Your Cart is empty...")
            return render(request,"cart.html",{'ship':ship})
        else:

            amt = 0

            print('_______----------------------------------___', ca)
            for val in ca:
                amt = amt + (int(val.product_id.price) * int(val.quantity))
            amt = amt + 500
            date1 = date.today().strftime("%Y-%m-%d")
            o = order(customer_id_id=uid, order_amount=amt, order_date=date1, payment_status='0', order_status='0')
            o.save()

            oid = order.objects.latest('order_id')
            print(oid,'latest order id--------------')
            for data in ca:
                pid = data.product_id_id
                qty = data.quantity
                pri = data.product_id.price
                total = int(qty) * pri
                od = order_items(quantity=int(qty), product_id_id=pid, order_id_id=oid.order_id,
                                 total_price=total)
                od.save()

            # ord = order.objects.filter(customer_id=uid).order_by('-order_id')
            return redirect('/Client/history')
    else:
        return redirect('/Client/clientlogin/')
