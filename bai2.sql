
create table inventory (
    product_id serial primary key,
    product_name varchar(100),
    quantity int
);

create or replace procedure check_stock(
    in p_id int,
    in p_qty int
)
language plpgsql
as $$
declare
    current_qty int;
begin
   
    select quantity
    into current_qty
    from inventory
    where product_id = p_id;

    if current_qty is null then
        raise exception 'product not found';
    end if;

    if current_qty < p_qty then
        raise exception 'khong du hang trong kho';
    else
        raise notice 'du hang';
    end if;
end;
$$;

call check_stock(1, 5);

call check_stock(2, 5);