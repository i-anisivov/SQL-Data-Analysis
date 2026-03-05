select 

                id_client

                ,name_city

                ,age

                ,first_time

                ,is_active

                ,cl_segm

                ,amt_loan

                ,date_loan::date

                ,credit_type

               ----------------

                        ,case when cellphone is null then 0 else 1 end as nflag_cellphone

                        ,case when gender = 'M' then 1 else 0 end as nflag_gender

                  --- ---------------    

                ,sum(amt_loan)over(partition by name_city order by amt_loan) as sum_all_city

                ,sum(amt_loan)over(partition by name_city order by amt_loan)::float/sum(amt_loan)over(partition by name_city) as part_of_all_credit_city

                ,sum(amt_loan)over(partition by credit_type order by amt_loan) as sum_all_type 

                ,sum(amt_loan)over(partition by credit_type order by amt_loan)::float/sum(amt_loan)over(partition by credit_type) as part_of_all_credit_type

                ,sum(amt_loan)over(partition by name_city,credit_type order by amt_loan) as sum_all_type_city

                ,sum(amt_loan)over(partition by name_city,credit_type order by amt_loan)::float/sum(amt_loan)over(partition by name_city,credit_type) as part_of_all_credit_type_city

                -------------

                , count(amt_loan)over(partition by name_city order by amt_loan) as cnt_all_city

                ,count(amt_loan)over(partition by credit_type order by amt_loan) as cnt_all_type

                 ,count(amt_loan)over(partition by name_city,credit_type order by amt_loan) as cnt_all_type_city

                from skybank.late_collection_clients  c

                  left join  skybank.region_dict r

                  on c.id_city=r.id_city