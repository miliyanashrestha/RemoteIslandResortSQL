Create database REMOTE_ISLAND_RESORT;

use REMOTE_ISLAND_RESORT;

create table VillaType(VillaTypeID  varchar(4) primary key not null, VillaTypeName varchar(50) Not null);

create table Villa(VillaId varchar(5) primary key not null, VillaName varchar(25) not null,VillaCostPerDay double(10,5) not null,VillaTypeID varchar(4) not null, foreign key (VillaTypeID) references VillaType(VillaTypeID));

create table Customer(CustomerID varchar(6) primary key not null, CustomerName varchar(30) not null, CustomerPhNum int(10) not null);

create table Reservation(ReservationID varchar(5) primary key not null, ReservationDate date not null,CustomerID varchar(6) not null,  foreign key(CustomerID) references Customer(CustomerID));

create table Villa_Reservation(ReservationID varchar(5) not null ,VillaID varchar(5) not null,primary key(ReservationID,VillaID),DateFrom date,DateTo date,foreign key(ReservationID) references Reservation(ReservationID),foreign key(VillaID) references Villa(VillaID));


create table Payment( PaymentID varchar(5) primary key not null, ReservationID varchar(5) not null,PaymentDate date not null,PaymentAmount double(8,2),foreign key(ReservationID) references Reservation(ReservationID));


insert into customer values('c100',' Glen Mathew',0415871256),
			   ('c101',' Ricky pinto',0415861258),
			   ('c102',' Sharon Fernandes',0415871257),
			   ('c103',' Natasha Hayden',0415871259),	
		           ('c104',' Nisha Dsouza',0415871266),	
			   ('c105',' Glen Mathew',0415871276);	   



insert into VillaType values('T1', 'One bebroom with Pool'),
			     ('T2', 'One bebroom without Pool'),
			     ('T3', 'Two bebroom with Pool'),
			     ('T4', 'Two bebroom without Pool'),
			     ('T5', 'Three bebroom with Pool'),	
			     ('T6', 'Three bebroom without Pool');


insert into Villa values('V10','Racquet Retreat',600.00,'T1'),
                        ('V11','Seidler House', 500.00,'T1'),
			('V12','Sweven Estate', 500.00,'T2'),
			('V13','Kingsford Homestead', 800.00,'T6'),
			('V14','Inspiration on Wedgetail', 900.00,'T5'),
			('V15','SereneBliss', 700.00,'T3'),
			('V16','Happy Homes', 650.00,'T4');
insert into Villa values('V17','family Retreat',1200.00,'T5');


insert into Reservation values('R101',STR_TO_DATE('12th-jan-2018', '%D-%b-%Y'),'c100'),
				('R102',STR_TO_DATE('20th-jun-2020', '%D-%b-%Y'),'c101'),
				('R103',STR_TO_DATE('30th-jul-2020', '%D-%b-%Y'),'c102'),
				('R104',STR_TO_DATE('13th-may-2020', '%D-%b-%Y'),'c103'),
				('R105',STR_TO_DATE('12th-sep-2020', '%D-%b-%Y'),'c101'),
				('R106',STR_TO_DATE('12th-Oct-2020', '%D-%b-%Y'),'c103');


insert into Villa_Reservation values('R101','V10',STR_TO_DATE('15th-jan-2018', '%D-%b-%Y'),STR_TO_DATE('17th-jan-2018', '%D-%b-%Y')),
				    ('R101','V11',STR_TO_DATE('17th-jan-2018', '%D-%b-%Y'),STR_TO_DATE('20th-jan-2018', '%D-%b-%Y')),	
				    ('R103','V12',STR_TO_DATE('1st-Aug-2020', '%D-%b-%Y'),STR_TO_DATE('3rd-Aug-2020', '%D-%b-%Y')),
				    ('R102','V13',STR_TO_DATE('25th-jun-2020', '%D-%b-%Y'),STR_TO_DATE('27th-jun-2020', '%D-%b-%Y')),
				    ('R104','V10',STR_TO_DATE('15th-May-2020', '%D-%b-%Y'),STR_TO_DATE('19th-may-2020', '%D-%b-%Y')),
				    ('R105','V13',STR_TO_DATE('15th-sep-2020', '%D-%b-%Y'),STR_TO_DATE('20th-sep-2020', '%D-%b-%Y')),
				    ('R106','V14',STR_TO_DATE('15th-Oct-2020', '%D-%b-%Y'),STR_TO_DATE('20th-Oct-2020', '%D-%b-%Y'));



insert into Villa_Reservation values('R101','V13',STR_TO_DATE('20th-dec-2019', '%D-%b-%Y'),STR_TO_DATE('23rd-dec-2019', '%D-%b-%Y'));




insert into Payment values('P300','R101',STR_TO_DATE('13th-jan-2018', '%D-%b-%Y'),1800.00),
                          ('P301','R101',STR_TO_DATE('16th-jan-2018', '%D-%b-%Y'),2000.00),
		          ('P302','R103',STR_TO_DATE('30th-jul-2020', '%D-%b-%Y'),1500.00),
			  ('P303','R102',STR_TO_DATE('26th-jun-2020', '%D-%b-%Y'),2400.00),
			  ('P304','R104',STR_TO_DATE('14th-may-2020', '%D-%b-%Y'),3000.00),	
                          ('P305','R105',STR_TO_DATE('13th-sep-2020', '%D-%b-%Y'),4800.00),
                          ('P306','R106',STR_TO_DATE('13th-Oct-2020', '%D-%b-%Y'),5400.00);

insert into Payment values('P307','R101',STR_TO_DATE('18th-dec-2019', '%D-%b-%Y'),2000.00);


select VillaID,VillaName,concat('$',Format(VillaCostPerDay,2)) VillaCostPerDay from Villa order by VillaCostPerDay desc;



select VillaID,DateFrom,DateTo,datediff(DateTo,DateFrom) as No_of_Days From Villa_Reservation;


Select VillaName,VillaCostPerDay
From Villa, VillaType
where Villa.VillaTypeID=VillaType.VillaTypeID and
VillaType.VillaTypename like 'Two%bebroom%';


select R.ReservationId, datediff(P.PaymentDate,R.ReservationDate) as Payment_Days
From Payment P, Reservation R
where P.ReservationID=R.ReservationID and datediff(P.PaymentDate,R.ReservationDate)<=5;



select Distinct CustomerName, CustomerPhNum
From Customer,Reservation
Where Reservation.CustomerID=Customer.CustomerID
and Reservation.ReservationDate>=date_sub(now(), interval 6 month);



select Distinct CustomerName, CustomerPhNum
From Customer JOIN Reservation
ON Reservation.CustomerID=Customer.CustomerID
and Reservation.ReservationDate>=date_sub(now(), interval 6 month);




select distinct CustomerName
From Customer, Reservation,Villa,Villa_Reservation
Where Reservation.CustomerID=Customer.CustomerID 
and Villa_Reservation.VillaID=Villa.VillaID
and Villa_Reservation.ReservationID=Reservation.ReservationID
and VillaCostPerDay<1000;



select ReservationID,sum(PaymentAmount) as Total_Amount
From Payment
Group by ReservationID
Order By Total_Amount desc;



select VR.ReservationID, R.ReservationDate,Count(VillaID) as No_of_Villas_per_reservation
from Reservation R, Villa_Reservation VR
where R.ReservationID=VR.ReservationID
Group by ReservationID 
having count(VillaID)>1;


select VillaID as VillaID_Never_Booked,VillaName
From Villa
Where VillaID NOT IN (select VillaID from Villa_Reservation);



select PaymentID,ReservationID,PaymentDate,PaymentAmount
From Payment
Where PaymentAmount>1500 
and monthname(PaymentDate)='January' 
or year(PaymentDate)=2020 
or year(PaymentDate)=2018
order by PaymentAmount Desc;


Select  P.PaymentID,p.PaymentAmount,R.ReservationID,C.CustomerID,C.CustomerName
From Payment P, Customer C, Reservation R
where p.ReservationId=R.ReservationID 
and R.CustomerID=C.CustomerID
and CustomerName Like '%J%';




create table Activity (ActivityID  varchar(5) primary key not null,ActivityName varchar(25) not null,ActivityType char Not Null,ActivityCost Decimal(8,2), Check(ActivityCost<999.00));

create table Staff(StaffID varchar(5) primary key Not Null, StaffName varchar(25) not null,ManagerID varchar(5),Foreign key(ManagerID) references Staff(StaffID));


create table ActivityBooking(ActivityID varchar(5) not null, ReservationID varchar(5) not null, primary key(ActivityID,ReservationID), ActivityTime DateTime not null, NumPeople int(5) not null,  GuideID varchar(5) not null, foreign key(ActivityID) references Activity(ActivityID), foreign key(ReservationID) references Reservation(ReservationID),foreign key(GuideID) references STaff(StaffID));


insert into Activity values('A01','Kayaking','B',120.00),('A02','Carrom','I',100.00),('A03','Table Tennis','I',130.00),('A04','Foosball','I',140.00),('A05','Golf', 'O',300.00);


insert into Staff values('S1','Adam Smith',NULL);
insert into Staff values('S2','Gary Dsouza','S1');
insert into Staff values('S3','Mac Fernandes','S1');
insert into Staff values('S4','Shawnon Gaudes','S1');   
insert into Staff values('S5','Tina Jose','S2');


insert into ActivityBooking values ('A01','R101','16-01-18 10:34:09 ',4,'S2'),
				   ('A02','R102','26-06-20 10:30:09 ',4,'S2'),
			           ('A03','R103','02-08-20 11:30:09 ',4,'S3'),
				   ('A04','R104','16-05-20 09:30:09 ',4,'S2'),
				   ('A05','R105','18-09-20 11:20:09 ',4,'S1');




insert into Villa_Reservation values('R101','V14',STR_TO_DATE('24th-dec-2019', '%D-%b-%Y'),STR_TO_DATE('30th-dec-2019', '%D-%b-%Y'));

select ReservationId,sum(datediff(DateTo,DateFrom)) as Total_Days,sum((datediff(DateTo,DateFrom)*VillaCostPerDay)) as Total_cost
From Villa_Reservation,Villa
Where Villa.VillaID=Villa_Reservation.VillaID
Group By ReservationID;

select ReservationId,sum(datediff(DateTo,DateFrom)) as Total_Days,sum((datediff(DateTo,DateFrom)*VillaCostPerDay)) as Total_cost
From Villa_Reservation,Villa
Where Villa.VillaID=Villa_Reservation.VillaID
Group By ReservationID
having sum((datediff(DateTo,DateFrom)*VillaCostPerDay))>10000;



insert into Activity values ('A06','Trekking', 'O',200.00);
insert into Activity values ('A07','Horse Riding', 'O',180.00);
insert into ActivityBooking values ('A06','R105','12-09-20 11:34:09 AM',4,'S2');
insert into ActivityBooking values ('A07','R105','12-09-18 9:34:09 AM',4,'S1');

select CustomerName,Activity.ActivityCost
From Customer,ActivityBooking,Reservation,Activity
Where Reservation.CustomerID=Customer.customerID
and ActivityBooking.ReservationID=Reservation.ReservationID
and ActivityBooking.ActivityID=Activity.ActivityID
and ActivityType='O'
and Activity.ActivityCost<(Select avg(ActivityCost) From ACtivity Where ActivityType='O');



update ActivityBooking set ActivityTime='16-01-18 14:34:00' where ActivityId='A01'; 
update ActivityBooking set ActivityTime='20-06-20 15:30:00' where ActivityId='A02'; 
select CustomerName,A.ActivityID,ActivityType,ActivityTime,GuideID,Staffname
From Customer C,Reservation R,Activity A,ActivityBooking AB,Staff S
Where R.CustomerID=C.CustomerID
and AB.ReservationID=R.ReservationID
and AB.ActivityID=A.ActivityID
and AB.GuideID=S.ManagerID
and  (select (extract(hour from Activitytime))>12);


select S1.StaffName as Staff, s2.StaffName as Manager
From Staff S1, Staff s2
group by s1.managerID;





select S1.StaffName AS STAFF, S2.StaffName Manager
From Staff S1, Staff S2
group by s1.ManagerID
having count(S2.ManagerId)>2;



insert into ActivityBooking values ('A01','R101','16-01-18 10:34:09 ',4,'S2'),
				   ('A02','R102','26-06-20 10:30:09 ',4,'S2'),
			           ('A03','R103','02-08-20 11:30:09 ',4,'S3'),
				   ('A04','R104','16-05-20 09:30:09 ',4,'S2'),
				   ('A05','R105','18-09-20 11:20:09 ',4,'S1');


Create table Support_Staff( RosterID varchar(5) primary key Not Null,ActivityID varchar(5) not null, ReservationID varchar(5) not null,ActivityTime DateTime not null, StaffID varchar(5),HoursNeeded int(2), foreign key(ActivityID) references ActivityBooking(ActivityID), foreign key(ReservationID) references ActivityBooking(ReservationID), foreign key(StaffID) references Staff(StaffID));


create table Package( PackageActivityID varchar(5) not null,ChildActivityID  varchar(5) not Null, primary key(PackageActivityID,ChildActivityID), foreign key(PackageActivityID) references Activity(ActivityID), foreign key (ChildActivityID) references Activity(ActivityID));


insert into Support_Staff values('R400','A01','R101','16-01-18 10:34:09','S2',2),
                               ('R401','A02','R102','26-06-20 10:30:09','S2',1),
                               ('R402','A03','R103','02-08-20 11:30:09','S3',2),
                                ('R403','A04','R104','16-05-20 09:30:09','S2',2),
                                ('R405','A05','R105','18-09-20 11:20:09','S1',3);

insert into Package values('A05','A02'),
			  ('A05','A03'),
                          ('A05','A04'),
			  ('A04','A02');



select A.ActivityID,ReservationID,ActivityTime,ActivityName,StaffName
From Activity A, Staff S, ActivityBooking AB
where AB.ActivityID=A.ActivityID and AB.GuideID= S.StaffID;



Select VR.ReservationID,concat('$',Format(sum(datediff(DateTo,DateFrom)*VillaCostPerDay),2)) as VillaCost, concat('$',Format(NumPeople*ActivityCost,2)) As Total_activity_cost
From ActivityBooking AB,Villa V, Villa_Reservation VR,Activity A
Where AB.ActivityID=A.ActivityID
and VR.VillaID=V.VillaID
and AB.ReservationID=VR.ReservationID
Group By ReservationID ;





	