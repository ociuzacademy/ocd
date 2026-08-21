from django.shortcuts import render
from .models import *
from django.http import HttpResponse, HttpResponseRedirect
from django.contrib.auth import logout
from django.core.mail import send_mail
from django.template.loader import render_to_string
from django.conf import settings
import datetime

# from ocdapp.utils import render_to_pdf



# Create your views here.


def index(request):
	return render(request,'user/index.html')
def homepage(request):
	return render(request,'user/home.html')


def login(request):
    if request.method == "POST":
        email = request.POST["email"]
        password = request.POST["password"]
        chk = Tbl_UserRegistration.objects.filter(email=email, password=password,user_type="User")
        chk1 = Tbl_UserRegistration.objects.filter(email=email, password=password,user_type="Admin")
        if chk:
            for x in chk:
                request.session['id'] = x.id
            return HttpResponseRedirect('/homepage/')

            # return render(request,'user/home.html')
        elif chk1:
            print("_______________________________")
            for x in chk1:
                request.session['id'] = x.id



            return HttpResponseRedirect('/viewadminprofile/')

        else:
            return render(request,'user/login.html', {'msg': 'Invalid login credentials.!'})
    else:
        return render(request,'user/login.html')
	
def register(request):
    if request.method == "POST":
        fname = request.POST["fname"]
        number = request.POST["number"]
        email = request.POST["email"]
        password = request.POST["password"]
        gender = request.POST["Gender"]
        a=Tbl_UserRegistration(name=fname, Phone=number,email=email,password=password,gender=gender,user_type="User")
        a.save()
        return render(request,'user/login.html')   
        # return render(request, 'SuperAdmin/create_admin.html')
    else:
        return render(request,'user/register.html')

def test(request):
    ii=request.session['id']
    # if request.method=="POST":
    #     ansr=
    return render(request,'user/ocd_test.html')

def ocd_test(request):
    if request.method == "POST":
        SessionId= request.session['id']
        answer = request.POST.getlist("ans")
        qid = request.POST.getlist("fnameid")
        print(answer,qid)
        
        uid=Tbl_UserRegistration.objects.all().get(id=SessionId)
        print(len(answer))
        print(len(qid))
        print(answer[1],qid[1])
        # for x in range(len(answer)):
        #     answ=answer[x]

        # quesid=Tbl_Question.objects.all().get(id=qid)
        tot=0
        for i in answer:
            tot += int(i)
            print("******************",tot)
        a=Tbl_result(user_ID=uid,answer=answer,total=tot,report_status='pending')
        a.save()
        return HttpResponseRedirect('/homepage/')

        # if tot<=35:
        #     a=Tbl_result.objects.all().filter().update(status='Normal')
        #     return HttpResponseRedirect('/homepage/')
        # elif tot>=45:
        #     a=Tbl_result.objects.all().filter().update(status='Normal')
        #     return HttpResponseRedirect('/homepage/')
        # elif tot>=60:
        #     a=Tbl_result.objects.all().filter().update(status='Normal')
        #     return HttpResponseRedirect('/homepage/')
        # else:
        #     return render(request,'user/ocd_test.html')
        # count =len(answer)
        # count =len(qid)
        # i=0
        # while i < count:
        #     print("______",i)
        #     answer = answer[i]
        #     qid = qid[i]
        #     print("xxxxxxxxxxxxxxxxxxxx",qid)
        #     quesid=Tbl_Question.objects.all().get(id=qid)

        #     print(len(qid),answer,qid)
        
        #     a=Tbl_test_result(user_ID=uid,question=quesid,answer=answer)
        #     a.save()
        #     i += 1 
        # return HttpResponseRedirect('/homepage/')
        # return render(request,'user/ocd_test.html',{'db':q})
    else:
        q=Tbl_Question.objects.all()
            # var=Tbl_Question.objects.all()
            # print("____________+__________________",var)
        return render(request,'user/ocd_test.html',{'db':q})

def services(request):
    return render(request,'user/Services.html')



def viewadminprofile(request):
    return render(request,'admin/index.html')

def counsellor_home(request):
    return render(request,'counsellor/index.html')
    
def Counsellorlogin(request):
    if request.method == "POST":
        email = request.POST["email"]
        password = request.POST["password"]
        chk = Tbl_Counsellor_registration.objects.filter(email=email, password=password,status="Approved")
        if chk:
            for x in chk:
                request.session['id'] = x.id
            return HttpResponseRedirect('/counsellor_home/')

        else:
            return render(request,'counsellor/Counsellorlogin.html', {'msg': 'Invalid login credentials.!'})
    else:
        return render(request,'counsellor/Counsellorlogin.html')

def counsellorregister(request):
    if request.method=="POST":
        name            =request.POST["name"]
        email           =request.POST["email"]
        password        =request.POST["password"]
        qualification   =request.POST["Qualification"]
        Experience      =request.POST["Experence"]
        address         =request.POST["address"]
        mobile          =request.POST["mob"]
        aadhar          =request.POST["aadhar"]
        photo           =request.FILES["image1"]
        certificate     =request.FILES["image"]
        a=Tbl_Counsellor_registration(name=name,email=email,photo=photo,password=password,certificate=certificate,address=address,Experience=Experience,mobile_Number=mobile,qualification=qualification,aadher_number=aadhar,status="pending")
        a.save()
        return HttpResponseRedirect('/Counsellorlogin/')
    else:
        return render(request,'counsellor/register.html')

def counsellor_approval(request):
    var=Tbl_Counsellor_registration.objects.all().filter(status="pending")
    return render(request,'admin/counsellor_approval.html',{'db':var})

def approve_counsellor(request):
        ii=request.GET["id"]
        fromform=Tbl_Counsellor_registration.objects.all().filter(id=ii).update(status="approved")
        return HttpResponseRedirect('/counsellor_approval/')
   


def reject_counsellor(request):
        ii=request.GET["id"]
        fromform=Tbl_Counsellor_registration.objects.all().filter(id=ii).update(status="rejected")
        return HttpResponseRedirect('/counsellor_approval/')
    
def approved_counsellor(request):
        fromform=Tbl_Counsellor_registration.objects.all().filter(status="approved")
        return render(request,'admin/approved_counsellor.html',{'db':fromform})
        
    
def rejected_counsellor(request):
        fromform=Tbl_Counsellor_registration.objects.all().filter(status="rejected")
        return render(request,'admin/rejected_counsellor.html',{'db':fromform})

from django.shortcuts import render, redirect
from .models import Tbl_Question
from .utils import generate_mcq


def generate_question(request):

    if request.method == "POST":

        topic = request.POST.get("topic")
        difficulty = request.POST.get("difficulty")
        question_type = request.POST.get("type")
        count = int(request.POST.get("count", 1))

        data = generate_mcq(
            topic=topic,
            difficulty=difficulty,
            question_type=question_type,
            count=count
        )

        if "error" in data:
            return render(
                request,
                "admin/add_question.html",
                {
                    "error": data["error"]
                }
            )

        return render(
            request,
            "admin/add_question.html",
            {
                "data": data
            }
        )

    return redirect("add_question")


def save_question(request):

    if request.method == "POST":

        Tbl_Question.objects.create(

            question=request.POST.get("question"),

            option1=request.POST.get("opn1"),

            option2=request.POST.get("opn2"),

            option3=request.POST.get("opn3"),

            option4=request.POST.get("opn4")

        )

        return render(
            request,
            "admin/add_question.html",
            {
                "success": "AI Question Saved Successfully."
            }
        )

    return redirect("add_question")


def add_question(request):

    if request.method == "POST":

        Tbl_Question.objects.create(

            question=request.POST.get("question"),

            option1=request.POST.get("opn1"),

            option2=request.POST.get("opn2"),

            option3=request.POST.get("opn3"),

            option4=request.POST.get("opn4")

        )

        return render(
            request,
            "admin/add_question.html",
            {
                "success": "Question Added Successfully."
            }
        )

    return render(request, "admin/add_question.html")


def view_question(request):
    q=Tbl_Question.objects.all()
        # var=Tbl_Question.objects.all()
        # print("____________+__________________",var)
    return render(request,'admin/view_question.html',{'db':q})
def view_user(request):
    q=Tbl_UserRegistration.objects.all().filter(user_type="User")
        # var=Tbl_Question.objects.all()
        # print("____________+__________________",var)
    return render(request,'admin/view_user.html',{'db':q})


def test_results(request):
    # from django.db.models import Q

    q=Tbl_result.objects.all().filter(total__gt=35).order_by('id').reverse()
    # md=Tbl_result.objects.all().filter(counsellor="0",status='Modrate')
    nl=Tbl_result.objects.all().filter(status='Normal')
    var=Tbl_Counsellor_registration.objects.all().filter(status="approved")
    print("____________+__________________",var)
    return render(request,'admin/view_result.html',{'db':q,'couns':var,'nl':nl})



def resultpdf(request):
    i = request.GET['id']
    var = Tbl_result.objects.all().filter(id=i)
    for x in var:
        total=x.total
        if int(total)<=int(35):
            a=Tbl_result.objects.all().filter(id=i).update(status='Normal')
            var = Tbl_result.objects.all().filter(id=i)
            return render(request, 'admin/pdf.html', {'var': var})
        elif int(total)>int(35) and int(total)<=int(45):
            a=Tbl_result.objects.all().filter(id=i).update(status='Modrate')
            var = Tbl_result.objects.all().filter(id=i)
            return render(request, 'admin/pdf.html', {'var': var})
        elif int(total)>int(45):
            a=Tbl_result.objects.all().filter(id=i).update(status='Strong')
            var = Tbl_result.objects.all().filter(id=i)
            return render(request, 'admin/pdf.html', {'var': var})
        else:
            return render(request, 'admin/pdf.html', {'var': var})
            # return render(request,'user/ocd_test.html')
    # result={}
    # for x in var:
    #     qid=x.question
    #     answer=x.answer
        # print(qid[0],answer)

    
def forward(request):
    if request.method=="POST":
        name            =request.POST["idd"]
        couns           =request.POST["ans"]
        a=Tbl_result.objects.all().filter(id=name).update(counsellor=couns)
        return HttpResponseRedirect('/test_results/')

def logout(request):
    if request.session.has_key('id'):
        del request.session['id']
        logout(request)
    return HttpResponseRedirect('/')

def remove_hospital(request):
    ii=request.GET['id']
    var=Tbl_Counsellor_registration.objects.all().filter(id=ii)
    var.delete()
    return HttpResponseRedirect('/approved_counsellor/')
def remove_question(request):
    ii=request.GET['id']
    var=Tbl_Question.objects.all().filter(id=ii)
    var.delete()
    return HttpResponseRedirect('/view_question/')

def remove_normal_user(request):
    ii=request.GET['id']
    var=Tbl_result.objects.all().filter(id=ii)
    var.delete()
    return HttpResponseRedirect('/test_results/')

def counsellor_view_patient(request):
    ii=request.session['id']
    coun=Tbl_Counsellor_registration.objects.all().filter(id=ii)
    for x in coun:
        couns=x.name
    var=Tbl_result.objects.all().filter(counsellor=couns,report_status='pending')
    st=Tbl_result.objects.all().filter(counsellor=couns,report_status='reported')
    return render(request,'counsellor/view_patients.html',{'var':var,'st':st})
def add_report(request):
    ii=request.session['id']
    if request.method=="POST":
        description=request.POST['description']
        idd=request.POST['id']

        var=Tbl_result.objects.all().filter(id=idd).update(description=description,report_status='reported')

        # coun=Tbl_Counsellor_registration.objects.all().get(id=ii)
        # usr=Tbl_result.objects.all().get(id=idd)
        # uid=Tbl_result.objects.all().filter(id=idd)
        # for x in uid:
        #     uname=x.user_ID.name
        # a=Tbl_report(result_ID=usr,counsellor_id=coun,user_name=uname,)
        # a.save()
        return HttpResponseRedirect('/counsellor_view_patient/')
    else:
        idd=request.GET['id']
        return render(request,'counsellor/add_report.html',{'idd':idd})

def admin_view_report(request):
    ii=request.session['id']
    var=Tbl_result.objects.all().exclude(counsellor=0) 
    return render(request,'admin/result_report.html',{'var':var})
def add_meditation(request):
    ii=request.session['id']
    if request.method=="POST":
        mtype=request.POST['mtype']
        meditation=request.POST['meditation']
        date=request.POST['date']
        cid=Tbl_Counsellor_registration.objects.all().get(id=ii)
        a=Tbl_meditation(counsellor_id=cid,mtype=mtype,details=meditation,date=date)
        a.save()
        return HttpResponseRedirect('/add_meditation/')
    else:
        return render(request,'counsellor/add_meditations.html')

def view_meditation(request):
    var=Tbl_meditation.objects.all()
    return render(request,'counsellor/view_meditation.html',{'var':var})
def user_view_meditation(request):
    var=Tbl_meditation.objects.all()
    return render(request,'user/meditation_tip.html',{'var':var})
    
def user_self_corner(request):
    if request.method=="POST":
        gratitude1=request.POST['txt1']
        gratitude2=request.POST['txt2']
        gratitude3=request.POST['txt3']
        gratitude4=request.POST['txt4']
        myid=request.session['id']
        chk=Tbl_gratitude.objects.all().filter(user_ID=myid)
        if chk:
            text="""<script>alert('Already Exist');window.location='/user_self_corner/';</script>"""
            return HttpResponse(text)
        else:
            usr=Tbl_UserRegistration.objects.get(id=myid)
            aa=Tbl_gratitude(gratitude1=gratitude1,gratitude2=gratitude2,gratitude3=gratitude3,gratitude4=gratitude4,user_ID=usr)
            aa.save()
            return render(request,'user/self_corner.html')
    else:
        var=Tbl_gratitude.objects.all()
        return render(request,'user/self_corner.html',{'var':var})
def user_view_self_corner(request):
    myid=request.session['id']
    if request.method=="POST":
        gratitude1=request.POST['txt1']
        gratitude2=request.POST['txt2']
        gratitude3=request.POST['txt3']
        gratitude4=request.POST['txt4']
        slf=Tbl_gratitude.objects.filter(user_ID=myid).update(gratitude1=gratitude1,gratitude2=gratitude2,gratitude3=gratitude3,gratitude4=gratitude4)
        return HttpResponseRedirect('/user_view_self_corner/')
    else:
        var1=Tbl_gratitude.objects.all().filter(user_ID=myid)
        date=datetime.date.today()
        tip=Tbl_tip.objects.filter(date=date)
        journal=Tbl_journal.objects.all().filter(user_ID=myid)
        return render(request,'user/user_view_selfcorner.html',{'var1':var1,'tip':tip,'journal':journal})

def admin_add_tip(request):
    if request.method=="POST":
        tip=request.POST['tip']
        date=datetime.date.today()
        print("==============",date)
        valid=Tbl_tip.objects.filter(date=date)
        if valid:
            text="""<script>alert('Already Exist');window.location='/admin_add_tip/';</script>"""
            return HttpResponse(text)
        else:
            var=Tbl_tip(daytip=tip,date=date)
            var.save()
            return render(request,'admin/DayTip.html')
    else:
        return render(request,'admin/DayTip.html')

def counsellor_mail(request):
    ii=request.session['id']
    patient_id=request.GET['id']
    patient=Tbl_result.objects.all().filter(id=patient_id)
    for x in patient:
        email=x.user_ID.email
    subject = 'InnerHour Medical Team'
    message = f'Hi , thank you for attending OCD test.you got appoinment from counsellor'
    email_from = settings.EMAIL_HOST_USER 
    recipient_list = [email, ] 
    print("mail sent")
    send_mail( subject, message, email_from, recipient_list )   
    return HttpResponseRedirect('/counsellor_view_patient/')
    # return render(request,'counsellor/view_patients.html')

def usr_add_journal(request):
    myid=request.session['id']
    usr=Tbl_UserRegistration.objects.get(id=myid)
    if request.method=="POST":
        msg=request.POST['msg']
        ab=Tbl_journal(msg=msg,user_ID=usr)
        ab.save()
        return render(request,'user/self_corner.html')
    else:
        return render(request,'user/self_corner.html')

	
