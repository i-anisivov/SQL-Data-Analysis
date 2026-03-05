with id_drivers_special as

        (select id_driver

        from skytaxi.airport_visit

        group by id_driver

        having count(time_came)> 1

        ),

avrege_stand as

               (select t1.id_driver

       ,avg(time_left - time_came) as avgtime

from id_drivers_special t1

  left  join skytaxi.airport_visit t2

  on t1.id_driver =t2.id_driver

  group by t1.id_driver

  order by avgtime desc

  limit 10 )

select 

id_driver

,case when left_without_order is not null then left_without_order else  0 end as left_without_order

    ,case  when left_with_order is not null then left_with_order else 0 end as left_with_order

from

 ( select d1.id_driver

  ,sum(case when left_w_order = '0' then 1  end) as left_without_order 

   ,sum (case when left_w_order = '1' then 1 end) as left_with_order