from django.urls import path,include
from SriSAICreation_client import clientviews

urlpatterns = [
    path('clientIndex/',clientviews.ClientIndex),
    path('shop/<int:id>',clientviews.Clientshop),
    path('detailsofsaree/<int:id>',clientviews.ClientDetailsofsaree),
    path('collection/',clientviews.DropdownCategory),
    path('appointment/',clientviews.AppointmentClient),
    path('clientlogin/',clientviews.clientlogin),
    path('clientforgotpass/',clientviews.clientforgotpasswoard),
    path('clientsetpass/',clientviews.Clientset_password),
    path('clientsendotp/',clientviews.clientsendotp),
    path('clientregistation/',clientviews.ClientRegistation),
    path('clientlogout/',clientviews.clientlogout),
    path('loadcollection/',clientviews.load_collection),
    path('Clientwishlist/',clientviews.wishlist),
    path('delwis/<int:id>',clientviews.deletewishlist),
    path('insertwishlist/',clientviews.insert_wishlist),
    path('contactus/',clientviews.Inscountactus),
    path('myaccount/',clientviews.Myaccount),
    path('pricefilter/<int:id>/<int:sp>/<int:ep>',clientviews.p_filter),
    path('search_product/',clientviews.autosuggest,name='pro_search'),
    path('searchp/',clientviews.Search),
    path('insertfeed/',clientviews.Client_Insert_feed),
    path('icart/',clientviews.itemcart),
    path('insertcart/',clientviews.InsertCart),
    path('updatecart/<int:id>',clientviews.update_quantity),
    path('checkout/<int:id>',clientviews.Checkout),
    path('deletecart/<int:id>',clientviews.delete_cartItem),
    path('clearcart/',clientviews.clear_Cart),
    path('OrderSucess/',clientviews.OrderSuccess),
    path('placeorder/<int:id>',clientviews.place_order_online),
    path('history/',clientviews.orderhistory),
    path('ordersave/',clientviews.ordersave),



]