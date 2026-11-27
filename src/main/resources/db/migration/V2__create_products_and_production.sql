-- products
CREATE TABLE products(
    id UUID PRIMARY KEY,
    product_name VARCHAR(50) NOT NULL,
    description TEXT,
    category VARCHAR(100) NOT NULL,
    unit VARCHAR(50) NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- FACTORY PRODUCTION LINE
CREATE TABLE production_line(
    id uuid primary key,
    line_name varchar(50) not null,
    location varchar(150),
    status varchar(30) not null default 'Active',
    created_at timestamp not null default current_timestamp
);

--production cycles
create table production_cycle(
    id uuid primary key,
    product_id uuid not null,
    start_time timestamp not null,
    end_time timestamp,
    status varchar(30) not null default 'Planned',

    constraint fk_production_cycle_product
                             foreign key (product_id)
                             references products(id),
    constraint chk_production_cycle_time
                             check(end_time is null or end_time >= start_time)
);