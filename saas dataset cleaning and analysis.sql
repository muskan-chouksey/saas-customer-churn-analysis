/*==============================================================================================================
project :saas customer churn analysis
=============================================================================================================
business problem:
why is customer churn rate so heigh and what factors drive it  ,and how can the company reduce 
churn to improve customer retention and revenue?
===================================================================================================================

use saas;

select count(*) from accounts;
select count(*) from churn_events;
select count(*) from feature_usage;
select count(*) from subscriptions;
select count(*) from support_tickets;
describe  accounts;
describe churn_events;

describe feature_usage;
describe subscriptions;
describe support_tickets;
# check null in every column
select count(*) as nall_row from accounts where account_id  is null or account_name is null
or industry is null  or country is null or signup_date is null or referral_source is null
or plan_tier is null or seats is null or is_trial is null or churn_flag is null;

select count(*) as nall_row  from churn_events where churn_event_id is null or account_id is null or churn_date is null or
reason_code is null or refund_amount_usd is null or preceding_upgrade_flag is null
or preceding_downgrade_flag is null or is_reactivation is null
or feedback_text is null;
select count(*) from subscriptions where subscription_id is null or account_id is null or start_date is null
or end_date is null or plan_tier is null or seats is null or upgrade_flag is null or
downgrade_flag is null or churn_flag is null;
select count(*) as nall from feature_usage where usage_id is null or subscription_id is null
or usage_date is null  or feature_name is null or usage_count is null or usage_duration_secs is null
or error_count is null or is_beta_feature is null;
select count(*) as nall from support_tickets where ticket_id is null or account_id is null or
submitted_at is null  or closed_at is null or resolution_time_hours is null or
priority is null or satisfaction_score is null or
escalation_flag is null;
#check duplicacy in each column in each table
select count(distinct account_id) as unique_account_id,count(distinct account_name)
as unique_name,count(distinct industry) as unique_industry,count(distinct country) as country,count(distinct signup_date)
as unique_signup_date,count(distinct referral_source) as unique_referral_source,count(distinct plan_tier) as 
unique_plan_tier,count(distinct seats) as unique_seats,count(distinct is_trial) as unique_is_trial,count(distinct churn_flag) as unique_churn_flag from accounts;

select count(account_id) as unique_account_id,count(churn_date) as unique_churn_date ,
count(reason_code) as unique_reason_code,count(refund_amount_usd) as unique_refund_amount,
count(preceding_upgrade_flag) as unique_upgrade_flag,count(preceding_downgrade_flag) as unique_downgrade_flag
,count(is_reactivation) as unique_reactivation,count(feedback_text) as unique_feedback,count(churn_event_id) as unique_churn_event_id from churn_events;

select count(distinct usage_id) as unique_usage_id,count(distinct subscription_id) as unique_subs_id
,count(distinct usage_date) as unique_usage_date,count(distinct feature_name) as unique_feature_name,
count(distinct usage_count) as unique_usage_count,count(distinct usage_duration_secs) as unique_duration,
count(distinct error_count) as unique_error_count,count(distinct is_beta_feature) as unique_beat_feature from
feature_usage;

select count(distinct ticket_id) as unique_ticket_id,count(distinct account_id) as unique_account_id,
count(distinct submitted_at) as unique_submitted_at,count(distinct closed_at) as unique_closed_at,
count(distinct resolution_time_hours) as unique_resolution_time,count(distinct priority) as unique_priority,
count(distinct first_response_time_minutes) as unique_first_response ,count(distinct satisfaction_score)
as unique_satisfaction_score,count(distinct escalation_flag) as unique_escal_flag 
from support_tickets;

# accounts table value_count
select account_id as accounts_id,count(*) as count from accounts group by account_id;
select account_name as account_name,count(*) as count  from accounts group by account_name;
select industry as industry ,count(*) as count from accounts group by industry;
select country as counrty ,count(*) as count from accounts group by country;
select signup_date as date,count(*) as count from accounts group by signup_date;
select referral_source as referral,count(*) from accounts group by referral_source;
select plan_tier as plan_tier,count(*) from accounts group by plan_tier;
select seats as  seats,count(*) as count from accounts group by seats;
select is_trial as trial,count(*) as count from accounts group by is_trial;
select churn_flag as churn_flag ,count(*) as count from accounts group by churn_flag;
#churn_events table  value_counts
describe churn_events;
select churn_event_id as churn_event_id ,count(*) as count from churn_events group by churn_event_id;
select account_id as account_id ,count(*) as count from churn_events group by account_id;
select churn_date as churndate ,count(*) as count from churn_events group by churn_date;
select reason_code as reasoncode,count(*) as count from churn_events group by reason_code;
select refund_amount_usd as refund_amount,count(*) from churn_events group by refund_amount_usd;
select preceding_upgrade_flag as precedingupgradeflag,count(*) as count from churn_events group by preceding_upgrade_flag;
select preceding_downgrade_flag as predowngradeflag,count(*) as count from churn_events group by preceding_downgrade_flag;
select is_reactivation as isreactivation ,count(*) as count from churn_events group by is_reactivation;
select feedback_text as feedbacktext,count(*) as count from churn_events group by feedback_text;
#fill blank row of feedback_text column of churn_events
select count(*) from churn_events where trim(feedback_text)='';
 #feature_usage  value_counts
describe feature_usage;
select usage_id as uasgeid ,count(*) as count from feature_usage group by usage_id;
select subscription_id as subscriptionid,count(*) as count from feature_usage group by subscription_id;
select usage_date as uasgedate ,count(*) as count from feature_usage group by usage_date;
select feature_name as featurename ,count(*) as count from feature_usage group by feature_name;
select usage_duration_secs as usage_duration_secs ,count(*) as count from feature_usage group by usage_duration_secs;
select error_count as error_count ,count(*) as count from feature_usage group by error_count;
select is_beta_feature as isbetafeature ,count(*) as count from feature_usage group by is_beta_feature;

#subscriptions column value_counts
select subscription_id as subscriptionid ,count(*) as count from subscriptions group by subscription_id;
select account_id as accountid ,count(*) as count from subscriptions group by account_id;
select start_date as startdate ,count(*) as count from subscriptions group by start_date;
select end_date as enddate ,count(*) as count from subscriptions group by end_date;
select plan_tier as plantier ,count(*) as count from subscriptions group by plan_tier;
select seats as seats  ,count(*) from subscriptions group by seats;
select mrr_amount as mrramount ,count(*) from subscriptions group by mrr_amount;
select arr_amount as arramount,count(*) as count from subscriptions group by arr_amount;
select is_trial as istrial ,count(*) from subscriptions group by is_trial;

# support_tickets value _counts
select ticket_id as ticketid ,count(*) as count  from support_tickets group by ticket_id;
select account_id accountid ,count(*) as count from support_tickets group by account_id;
select submitted_at as submittedat ,count(*) as count  from support_tickets group by submitted_at;
select closed_at as closedat ,count(*) as count from support_tickets group by closed_at;
select priority as priority ,count(*) as count from support_tickets group by priority;
select resolution_time_hours as rth ,count(*) as count from support_tickets group by resolution_time_hours;
select satisfaction_score as satis_score ,count(*) as count from support_tickets group by satisfaction_score;
select escalation_flag as escalation_flag ,count(*) as count from support_tickets group by escalation_flag;
# change datatype of accounts table

alter table accounts modify column account_id  varchar(50),modify column
account_name  varchar(50),modify  column  industry varchar(50),
modify column plan_tier varchar(50) ,modify column is_trial varchar(10),
modify column churn_flag varchar(10) , modify column country varchar(30),modify column signup_date  date;
describe accounts;
update accounts set  account_name=upper(trim(account_name)),
account_id= upper(trim(account_id)),
industry=upper(trim(industry)),country=upper(trim(country)),
plan_tier=upper(trim(plan_tier));

describe churn_events;
alter table churn_events  modify column is_reactivation varchar(20),
modify  column  preceding_downgrade_flag varchar(20),modify column preceding_upgrade_flag varchar(20),
modify column refund_amount_usd double ,modify column reason_code varchar(20),
modify column churn_date date, modify column account_id varchar(20),
modify column churn_event_id varchar(20);
update churn_events set churn_event_id=upper(trim(churn_event_id)),
account_id=upper(trim(account_id)),reason_code=upper(trim(reason_code)),
feedback_text=upper(trim(feedback_text));

describe churn_events;

alter table feature_usage modify column is_beta_feature varchar(20),
modify column feature_name varchar(20),modify column usage_id varchar(20),
modify column subscription_id varchar(20),
modify column usage_date date;
update feature_usage set usage_id =upper(trim(usage_id)),subscription_id=
upper(trim(subscription_id)),feature_name=upper(trim(feature_name));
describe feature_usage;
describe feature_usage;
describe subscriptions;
alter table subscriptions modify column subscription_id varchar(20),
modify column account_id varchar(20), modify column start_date date,
modify column  plan_tier varchar(20),
modify column downgrade_flag varchar(20),modify column upgrade_flag varchar(20)
, modify column churn_flag varchar(20),modify column is_trial varchar(20);
describe subscriptions;
update subscriptions set subscription_id=upper(trim(subscription_id)),
account_id=upper(trim(account_id)),plan_tier=upper(trim(plan_tier)),
billing_frequency=upper(trim(billing_frequency)),auto_renew_flag=upper(trim(auto_renew_flag));



# change datatype of supports_tickets

alter table support_tickets  modify column escalation_flag varchar(20),
modify column ticket_id varchar(20), modify column account_id varchar(20),
modify column submitted_at date , modify column closed_at datetime ,
modify column priority varchar(20);
update  support_tickets set ticket_id= upper(trim(ticket_id)),
account_id =upper(trim(account_id)),priority= upper(trim(priority)),
escalation_flag=upper(trim(escalation_flag));

describe support_tickets;
#validate numeriacl column  to ensure 
#values that should  be positive  are not negative or zero
#from accounts table 
select count(*) as negative_value_count from accounts where seats<0;
# from churn_events table 

select count(*)  as negative_value_count from churn_events where refund_amount_usd<0;
# count negative int from feature_usage
select count(*) as negative_value_count from feature_usage where usage_count<0;
select count(*) as negative_vaue_count from feature_usage where error_count<0;
# from count negative int subscriptions;
select count(*) as negative_count from subscriptions where seats<0;
select count(*) as negative_count from subscriptions where mrr_amount<0;
select count(*) as negative_count from subscriptions where arr_amount<0;
# count negative int from support_tickets;
select count(*) as negative_count from support_tickets where  resolution_time_hours<0;
select count(*) as negative_count from support_tickets where first_response_time_minutes<0;
# date validate 
select count(*)  as future_signup_dates from accounts where signup_date>curdate();
select  count(*) as invaliddate  from accounts as a join churn_events
c  on a.account_id=c.account_id where a.signup_date>c.churn_date;
describe support_tickets; 
select count(*) as invaliddate from support_tickets where closed_at<submitted_at;

# outlier detection from  seats in accounts table  
select * from (select seats,(seats-avg(seats) over())/nullif(stddev_pop(seats)over(),0) as z_score from accounts)
as t where z_score>3 or z_score<-3;
#outlier from churn_events table  
select * from (select refund_amount_usd,(refund_amount_usd-avg(refund_amount_usd)over())/nullif(stddev_pop(refund_amount_usd)over(),0) as z_score from churn_events)
as t  where z_score>3 or z_score<-3;
#outlier from usage_count from feature_usage
select * from (select usage_count,(usage_count-avg(usage_count)over())/nullif(stddev_pop(usage_count)over(),0)as z_score from feature_usage)
as t where z_score>3 or z_score<-3;
select * from (select mrr_amount,(mrr_amount-avg(mrr_amount)over())/nullif(stddev_pop(mrr_amount)over(),0) as z_score from subscriptions)
as t where z_score>3 or z_score<-3;
select* from (select arr_amount,(arr_amount-avg(arr_amount)over())/nullif(stddev_pop(arr_amount)over(),0)as z_score from subscriptions)
as t where z_score>3 or z_score<-3;
#analyze analyze data 
select * from churn_events;
select* from feature_usage;
select * from subscriptions;
select * from support_ticket;
select * from accounts;
# how many unique customer have churned and find churn rate
select count(distinct account_id ) as total_customer from accounts;
select count(distinct account_id) as churned_customer from accounts where churn_flag ='True';
select (110/500) *100 as  churn_rate;
-- overall churn rate of customer is 22.00%-----.
#whta are  major reason  behind customer churn
select reason_code ,count(distinct account_id) as total_customer from churn_events group by reason_code order by total_customer desc;
-- feature related issue are most frequently record  reason for customer churn followed by support and budget issue
select a.plan_tier ,count(distinct c.account_id) as churn_customer from accounts a inner join churn_events c on a.account_id=c.account_id group by a.plan_tier order by churn_customer  desc;
-- pro pla customer have heighest churn  followed by basic  and enterprise
#reason of churn  in plan
  
select a.plan_tier,c.reason_code,count(distinct a.account_id) as churn_customer from
 accounts a join  churn_events c on a.account_id=c.account_id where a.churn_flag='True'
 group by a.plan_tier,c.reason_code order by a.plan_tier,churn_customer desc;
 -- basic plan customer churn due to support ,feature, budget isssue
 -- entrprize customer churn due to fature, budget and pricing
 -- pro customer churn due to budget pricing, support,budget
# how many feature error has each customer experience

select s.account_id, sum(f.error_count) as total_errors from subscriptions s inner join feature_usage f on s.subscription_id=f.subscription_id group by s.account_id;
# count total account id which face error 
select  distinct  count(distinct s.account_id )from subscriptions s inner join  feature_usage f  on s.subscription_id =f.subscription_id where f.error_count>0;
#count total account id
select count(distinct account_id) as total_customer from accounts;
# subscription _id which face error 
select subscription_id,sum(error_count) as total_errors from feature_usage group by subscription_id having sum(error_count)>0;
# no of subscription id face error
select count(distinct subscription_id) as total_subscrioption from feature_usage where error_count>0;
select count(distinct subscription_id) as total_subcriptions from subscriptions;
-- total 5000 subscription  3914 face feature error 
select count(distinct s.subscription_id) as  churned_subscriptions from subscriptions s inner join feature_usage f on s.subscription_id=f.subscription_id where f.error_count>0 and s.churn_flag=True;
-- no one churn due face error in subscription
#2why customer leaving company
select reason_code ,count(distinct account_id) as churn_customer from churn_events
where is_reactivation=False group by reason_code order by churn_customer desc;
-- feature related issue are leading churn reason  followed by support and budget
#which plan has heighsr churn rate 
select plan_tier, count(*) as total_customer,sum(churn_flag='True') as churned_customers,round(sum(churn_flag='True')*100/count(*),2)
as churn_rate from accounts  group by plan_tier order by churn_rate desc;
-- entreprise has heighest churn  rate at 22% followed  by basic and  pro
#have heigher churn rate   customer who have feature error
# count customer chur  n with error
select count(distinct a.account_id) as churn_error_customer from accounts a join 
subscriptions s on a.account_id=s.account_id join feature_usage f on s. subscription_id
=f.subscription_id where  a. churn_flag='True' and f.error_count>0;
select count(*) as total_chur_customer from accounts where churn_flag='True';
select count(distinct a.account_id) as chur_without_error from accounts a where a.churn_flag='True'
and a.account_id not in (select s.account_id from subscriptions s join 
feature_usage f on s.subscription_id=f.subscription_id where f.error_count>0);
# count customer have error but not churn
select count(distinct a.account_id) as error_customers_not_churn from accounts a 
inner join subscriptions s on a.account_id=s.account_id inner join feature_usage
f on s.subscription_id=f.subscription_id where f.error_count>0
and a.churn_flag ='False';
select count(distinct account_id) from accounts;
#customer not churn but eror 
select count(distinct a.account_id) as noerror_customer_not_churn from accounts a
left join subscriptions s on a.account_id=s.account_id left join feature_usage
f on s.subscription_id=f.subscription_id where a.churn_flag='False' and
a.account_id n
ot in ( select s.account_id from subscriptions s join feature_usage f 
on s.subscription_id=f.subscription_id where f.error_count>0);
#conversion rate
select round(110*100/500,2) as error_churn_rate ,
round(0*100/500,2) as no_error_churn_rate,round(389*100/500,2) as error_not_churn_rate,
round(1*100/500,2) as no_error_nochurn_rate;
-- customer who experience feature error had 22% churn rate 
-- customer without feature error  has  no churn 0
-- customer  experience error but did not churn 77.8%
-- only 0.20 has neither error not churn
#churn due to customer support 
#have heigh churn rate  customer due to late resolve support tickets
#no of customer churn has late support tickets resolution
select count(*) as late_churn_customer from(select  a.account_id  from 
 accounts a inner join  support_tickets s on a.account_id=s.account_id
 where a.churn_flag='True' group by a.account_id having avg(s.resolution_time_hours)>24) asx;
# late resolution  non churn customer
select count(*) as late_non_churn_customer from(select a.account_id from 
accounts a inner join support_tickets s on a.account_id=s.account_id
where a.churn_flag='False' group by a.account_id having avg(s.resolution_time_hours)
>24)asx;
# fast resolution and churn customer
select count(*) as fast_resolution_churn_customer from (select a.account_id
from accounts a inner join support_tickets s on a.account_id=s.account_id
where a.churn_flag='True' group by  a.account_id having avg(s.resolution_time_hours)<=24)as x;
# fast resolution non churn alter
select count(*) as fast_resolution_nonchurn from (select a.account_id from 
accounts a inner join  support_tickets s on  a.account_id=s.account_id
where a.churn_flag='False' group by a.account_id having avg(s.resolution_time_hours)<=24)as x;
###
select count(distinct account_id) as customer_zero_time from support_tickets
where resolution_time_hours is null;
select count(*) as cutomer_without_tickets from accounts a left join 
support_tickets s on a.account_id = s.account_id where s.ticket_id is null;
select * from support_tickets;
-- 93 churned customer experience late resolution
-- 334 non churn customer experince late resolution
-- 50 non churn experience fast resolution
-- 15 churn customer has fast resolution
-- 8 customer have no support tickets
#churn rate on first response time
select count(*) as fast_response_churn from(select a.account_id from accounts a
inner join support_tickets s on a.account_id =s.account_id where a.churn_flag='True'
group by a.account_id having avg(s.first_response_time_minutes)<=30 )as x;
#slow response churn
select count(*) as slow_res_churn from (select a.account_id from accounts a
inner join support_tickets s on a.account_id=s.account_id where a.churn_flag='True'
group by a.account_id having avg(s.first_response_time_minutes)>30)as x;
#fast response non churn
select count(*) as fast_res_non_churn from (select a.account_id from accounts a
inner join support_tickets s on a.account_id=s.account_id where a.churn_flag
='False' group by a.account_id having avg(s.first_response_time_minutes)<=30)as x;
# rate 
select round(2*100/500,2) as fasresponse_churn;
select round(106*100/500,2) as slowresponse_churm;
select round(8*100/500,2) as fast_response_nonchurn;
select round(384*100/500,2) as slow_response_nonchurn;
-- fast response but churn 0.40
-- slow response but churn 21.20
-- fast response but non churn rate 1.60
-- slow response but non churn 76.80
# churn rate industry
select industry,count(*) as total_customer, sum(churn_flag='True') as churned_customer
,round(sum(churn_flag='True')*100/count(*),2) as churn_rate from accounts 
group by industry order by churn_rate desc;
-- devtools industry has heighest churn rate 30.9 %
-- fintech  churn rate 22.3%
-- health care churn rate 21.8%
-- edtech and cybersecurity churn rate 16%
#churn rate by country
select country,count(*) as total_customer ,sum(churn_flag='True') as churn_customer
,round(sum(churn_flag='True')*100/count(*),2) as churn_rate from accounts
group by country order by churn_rate desc;
-- ds as heighest churn rate 32
-- us has churn rate 23.37
-- fr has 22.7 churn rate
-- india has churn rate 20.4%
-- au  has miniimum churn rate



# reason behind industry churn
select a.industry,c.reason_code,count(*) as churn_customer from accounts a
join churn_events c on a.account_id=c.account_id group by a.industry,c.reason_code
order by a.industry,churn_customer desc;
-- industry reason churn 
-- dev tools reason budget and support and pricing
-- edtech reason features and pricing
-- fintech reason support and budget
-- health care faeture and pricing
-- cybersecurity budget and feature
# reason behind country wise churn

select a.country ,c.reason_code,count(*) as churn_customer from accounts a
join churn_events c on a.account_id=c.account_id group by a.country,c.reason_code
order by a.country,churn_customer desc;
-- in au feature and budget are reason
-- in ca compititor and feature are reason
-- in de support and pricing
-- in  india pricing and feature are reason
-- in fr reason are budget
-- in uk budget and support are reason
#customer downgrade plan are more churn ;
select preceding_downgrade_flag,count(*) as churn_customer from churn_events
group by preceding_downgrade_flag;
# rate of downgarde
select preceding_downgrade_flag,count(*) as total,round(count(*)*100/600,2) as percentage
from churn_events group by preceding_downgrade_flag;
#reason downgrade to churn
select c.reason_code ,count(*) as total_customer from churn_events c where 
c.preceding_downgrade_flag='True' group by c.reason_code order by total_customer desc;
-- rate of downgrade  8.83%
-- reason of downgrade are support compititor and followed by budget and price
# churn by referal source
select referral_source,count(*) as total_customer,sum(churn_flag='True') as
churn_customer, round(sum(churn_flag='True')*100/count(*),2) as churn_rate
from accounts group by referral_source order by churn_rate desc;
-- organic search  is  leading customer acqisition  source 
-- followed  by others,ads,events,patner
-- event based customer has heighet churn rate  followed bya others and ads


#reason of churn in referral source
select a.referral_source,c.reason_code,count(*) as churn_customer from accounts a join churn_events c
on a.account_id=c.account_id group by a.referral_source,c.reason_code order by a.referral_source,
churn_customer desc;
-- ad aquired customer chur due to feature and pricing
-- event aquired customer  churn due to support pricing and budget
-- organic customer churn due to support nad compititor issue
-- other source customer  cxhurn due to faeture and support 
# churn customer from trial customer
select is_trial,count(*) as total_customer,round(sum(churn_flag='True')*100/count(*),2) as churn_rate from accounts
where is_trial='True';
-- churn rate of trial customer 22.7
# total paid customer churn rate paid customer me se kitne customer churn huw
 
select count(*) as total_customer, sum(churn_flag='True') as churn_customer,
round(sum(churn_flag='True')*100/count(*),2) as churn_rate from accounts where is_trial='False';
# reason of churn for pad customer
select c.reason_code,count(distinct c.account_id) as churn_customer from accounts a
join churn_events c on a.account_id=c.account_id where a.is_trial='False' and a.churn_flag='True' group by c.reason_code
order by churn_customer desc;
-- paid customer churn  rate 21.09
-- reason of paid churn budget ,feature,pricing,support
select churn_flag from accounts;
