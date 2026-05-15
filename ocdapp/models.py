from django.db import models

# Create your models here.
class Tbl_UserRegistration(models.Model):
	name           =models.CharField(max_length=30,default='')
	Phone          =models.CharField(max_length=30,default='')
	email          =models.CharField(max_length=50,default='')
	password       =models.CharField(max_length=30,default='')
	gender         =models.CharField(max_length=30,default='')
	status         =models.CharField(max_length=30,default='')
	user_type      =models.CharField(max_length=30,default='1')

class Tbl_Counsellor_registration(models.Model):
	name          =models.CharField(max_length=30,default='')
	place         =models.CharField(max_length=30,default='')
	address       =models.CharField(max_length=30,default='')
	email         =models.CharField(max_length=50,default='')
	password      =models.CharField(max_length=30,default='')
	aadher_number =models.CharField(max_length=30,default='')
	mobile_Number =models.CharField(max_length=30,default='')
	status        =models.CharField(max_length=30,default='0')
	qualification =models.CharField(max_length=30,default='')
	Experience    =models.CharField(max_length=30,default='')
	certificate   =models.ImageField(upload_to = 'files',default='0')
	photo         =models.ImageField(upload_to = 'files',default='0')

class Tbl_Question(models.Model):
	question         =models.CharField(max_length=300,default='')
	option1          =models.CharField(max_length=30,default='')
	option2          =models.CharField(max_length=50,default='')
	option3          =models.CharField(max_length=30,default='')
	option4          =models.CharField(max_length=30,default='')
class Tbl_test_result(models.Model):
	user_ID		     =models.ForeignKey(Tbl_UserRegistration,on_delete=models.CASCADE, blank=True,null=True)	
	question		 =models.ForeignKey(Tbl_Question,on_delete=models.CASCADE, blank=True,null=True)	
	answer           =models.CharField(max_length=300,default='')
	counsellor       =models.CharField(max_length=50,default='0')
	
class Tbl_result(models.Model):
	user_ID		     =models.ForeignKey(Tbl_UserRegistration,on_delete=models.CASCADE, blank=True,null=True)		
	answer           =models.CharField(max_length=300,default='')
	total           =models.CharField(max_length=300,default='')
	status           =models.CharField(max_length=300,default='')
	counsellor       =models.CharField(max_length=50,default='0')
	report_status     =models.CharField(max_length=300,default='')
	description     =models.CharField(max_length=300,default='')


class Tbl_meditation(models.Model):
	counsellor_id=models.ForeignKey(Tbl_Counsellor_registration,on_delete=models.CASCADE, blank=True,null=True)				
	mtype       =models.CharField(max_length=300,default='')
	details     =models.CharField(max_length=300,default='')
	date        =models.CharField(max_length=300,default='')


class Tbl_gratitude(models.Model):
	user_ID		     =models.ForeignKey(Tbl_UserRegistration,on_delete=models.CASCADE, blank=True,null=True)		
	gratitude1       =models.CharField(max_length=300,default='')
	gratitude2       =models.CharField(max_length=300,default='')
	gratitude3       =models.CharField(max_length=300,default='')
	gratitude4       =models.CharField(max_length=300,default='')

class Tbl_tip(models.Model):
	daytip       =models.CharField(max_length=300,default='')
	date       =models.CharField(max_length=300,default='')


class Tbl_journal(models.Model):
	user_ID		     =models.ForeignKey(Tbl_UserRegistration,on_delete=models.CASCADE, blank=True,null=True)		
	msg            =models.CharField(max_length=300,default='')







	
	