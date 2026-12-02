-- Kantiku database.sql
create table if not exists kategori (id bigint generated always as identity primary key, nama text unique not null);
create table if not exists menu (id bigint generated always as identity primary key, nama text not null, harga int not null check(harga>=0), kategori text not null, deskripsi text, gambar text, stok int default 10, favorit bool default false);
create table if not exists pesanan (id bigint generated always as identity primary key, kode text unique not null, nama_pemesan text not null, total int not null, status text default 'baru', dibuat timestamptz default now());
create table if not exists pesanan_item (id bigint generated always as identity primary key, pesanan_id bigint references pesanan(id) on delete cascade, menu_id bigint references menu(id), nama text, harga int, qty int);
alter table kategori enable row level security; alter table menu enable row level security; alter table pesanan enable row level security; alter table pesanan_item enable row level security;
create policy "baca publik" on kategori for select using(true);
create policy "menu baca publik" on menu for select using(true);
insert into kategori(nama) values ('Makanan'),('Minuman'),('Cemilan'),('Paket Hemat') on conflict do nothing;
insert into menu(nama,harga,kategori,deskripsi,gambar,stok) values
('Nasi Goreng Spesial',15000,'Makanan','Nasi goreng pedas manis + telur + kerupuk','🍛',20),
('Ayam Geprek',18000,'Makanan','Ayam crispy geprek sambal level 1-5','🍗',15),
('Mie Ayam Bakso',14000,'Makanan','Mie ayam + 3 bakso + pangsit','🍜',18),
('Es Teh Manis',5000,'Minuman','Es teh manis jumbo dingin','🧋',30),
('Es Jeruk Peras',8000,'Minuman','Jeruk peras asli tanpa gula tambahan','🍊',25),
('Kopi Susu Gula Aren',12000,'Minuman','Kopi susu kekinian gula aren','☕',20),
('Roti Bakar Coklat',10000,'Cemilan','Roti bakar coklat keju lumer','🍞',12),
('Pisang Goreng Madu',9000,'Cemilan','Pisang goreng crispy madu','🍌',15),
('Paket Hemat 1',20000,'Paket Hemat','Nasi + Ayam + Es Teh','🍱',10),
('Paket Hemat 2',22000,'Paket Hemat','Mie + Es Jeruk + Pisang Goreng','🍱',10);
