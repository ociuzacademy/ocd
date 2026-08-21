from django.contrib import admin
from django.urls import path
from django.conf import settings
from django.conf.urls.static import static
from ocdapp import views
urlpatterns = [
	path('',views.index),
	path('login/',views.login),
	path('register/',views.register),
	path('homepage/',views.homepage),
	path('services/',views.services),
	path('ocd_test/',views.ocd_test),

	path('logout/',views.logout),

	path('viewadminprofile/',views.viewadminprofile),
	path('counsellor_approval/',views.counsellor_approval),
	path('reject_counsellor/',views.reject_counsellor),
	path('approve_counsellor/',views.approve_counsellor),
	path('approved_counsellor/',views.approved_counsellor),


    path(
        "add_question/",
        views.add_question,
        name="add_question"
    ),

    path(
        "generate-question/",
        views.generate_question,
        name="generate_question"
    ),

    path(
        "save-question/",
        views.save_question,
        name="save_question"
    ),


	path('view_question/',views.view_question),
	path('view_user/',views.view_user),
	path('test_results/',views.test_results),
	path('resultpdf/',views.resultpdf),
	path('forward/',views.forward),
	
	path('Counsellorlogin/',views.Counsellorlogin),
	path('counsellorregister/',views.counsellorregister),
#************************************************************************************
	path('remove_hospital/',views.remove_hospital),
	path('remove_question/',views.remove_question),
	path('counsellor_home/',views.counsellor_home),
	path('remove_normal_user/',views.remove_normal_user),
	path('counsellor_view_patient/',views.counsellor_view_patient),
	path('add_report/',views.add_report),
	path('admin_view_report/',views.admin_view_report),
	path('add_meditation/',views.add_meditation),
	path('view_meditation/',views.view_meditation),
	path('user_view_meditation/',views.user_view_meditation),
	path('user_self_corner/',views.user_self_corner),
	path('admin_add_tip/',views.admin_add_tip),
	path('counsellor_mail/',views.counsellor_mail),
	path('user_view_self_corner/',views.user_view_self_corner),
	path('usr_add_journal/',views.usr_add_journal),
	
	



	



	


	
	






]
if settings.DEBUG:
    urlpatterns += static(settings.MEDIA_URL,
                          document_root=settings.MEDIA_ROOT)
    urlpatterns += static(settings.STATIC_URL,
                          document_root=settings.STATIC_ROOT)