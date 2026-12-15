-- Menumi: 30 resep awal. Jalankan di Supabase > SQL Editor.
-- Aman dijalankan ulang: resep dengan judul yang sama dilewati.
begin;

with r as (
  insert into public.recipes (title, description, cook_time, servings, steps)
  select 'Nasi Goreng Telur', 'Nasi goreng rumahan yang cepat.', 15, 2, array['Iris bawang dan cabai.', 'Tumis sampai harum.', 'Masukkan telur lalu orak-arik sampai matang.', 'Masukkan nasi, kecap manis, dan garam, aduk rata.']
  where not exists (select 1 from public.recipes where title = 'Nasi Goreng Telur')
  returning id
)
insert into public.recipe_ingredients (recipe_id, name, quantity_text)
select r.id, v.name, v.qty from r, (values
  ('nasi', '2 piring'),
  ('telur', '2 butir'),
  ('bawang merah', '4 siung'),
  ('bawang putih', '2 siung'),
  ('cabai rawit', '3 buah'),
  ('kecap manis', '2 sdm'),
  ('garam', 'secukupnya'),
  ('minyak goreng', '2 sdm')
) as v(name, qty);

with r as (
  insert into public.recipes (title, description, cook_time, servings, steps)
  select 'Telur Dadar Daun Bawang', 'Dadar gurih untuk lauk cepat.', 10, 2, array['Iris daun bawang dan bawang merah.', 'Kocok telur dengan irisan dan garam.', 'Dadar dengan api sedang sampai kedua sisi matang.']
  where not exists (select 1 from public.recipes where title = 'Telur Dadar Daun Bawang')
  returning id
)
insert into public.recipe_ingredients (recipe_id, name, quantity_text)
select r.id, v.name, v.qty from r, (values
  ('telur', '3 butir'),
  ('daun bawang', '1 batang'),
  ('bawang merah', '2 siung'),
  ('garam', '1/2 sdt'),
  ('minyak goreng', '2 sdm')
) as v(name, qty);

with r as (
  insert into public.recipes (title, description, cook_time, servings, steps)
  select 'Telur Balado', 'Telur rebus dengan sambal merah.', 30, 3, array['Rebus telur 10 menit lalu kupas.', 'Goreng sebentar sampai berkulit.', 'Haluskan cabai, bawang, dan tomat.', 'Tumis bumbu sampai matang, beri garam dan gula.', 'Masukkan telur dan aduk.']
  where not exists (select 1 from public.recipes where title = 'Telur Balado')
  returning id
)
insert into public.recipe_ingredients (recipe_id, name, quantity_text)
select r.id, v.name, v.qty from r, (values
  ('telur', '6 butir'),
  ('cabai merah', '6 buah'),
  ('bawang merah', '5 siung'),
  ('bawang putih', '2 siung'),
  ('tomat', '1 buah'),
  ('garam', '1 sdt'),
  ('gula', '1/2 sdt'),
  ('minyak goreng', 'secukupnya')
) as v(name, qty);

with r as (
  insert into public.recipes (title, description, cook_time, servings, steps)
  select 'Tempe Orek', 'Tempe manis pedas yang awet.', 25, 3, array['Potong tempe kecil lalu goreng setengah kering.', 'Tumis bawang, cabai, lengkuas, dan daun salam.', 'Tambahkan kecap, garam, dan sedikit air.', 'Masukkan tempe, masak sampai meresap.']
  where not exists (select 1 from public.recipes where title = 'Tempe Orek')
  returning id
)
insert into public.recipe_ingredients (recipe_id, name, quantity_text)
select r.id, v.name, v.qty from r, (values
  ('tempe', '1 papan'),
  ('cabai merah', '3 buah'),
  ('bawang merah', '4 siung'),
  ('bawang putih', '2 siung'),
  ('kecap manis', '3 sdm'),
  ('lengkuas', '2 cm'),
  ('daun salam', '2 lembar'),
  ('garam', 'secukupnya'),
  ('minyak goreng', 'secukupnya')
) as v(name, qty);

with r as (
  insert into public.recipes (title, description, cook_time, servings, steps)
  select 'Tempe Goreng Bawang', 'Tempe gurih berbumbu bawang.', 20, 3, array['Potong tempe.', 'Haluskan bawang putih, ketumbar, dan garam lalu larutkan dengan air.', 'Rendam tempe 10 menit.', 'Goreng sampai kuning kecokelatan.']
  where not exists (select 1 from public.recipes where title = 'Tempe Goreng Bawang')
  returning id
)
insert into public.recipe_ingredients (recipe_id, name, quantity_text)
select r.id, v.name, v.qty from r, (values
  ('tempe', '1 papan'),
  ('bawang putih', '3 siung'),
  ('ketumbar', '1 sdt'),
  ('garam', '1 sdt'),
  ('air', '100 ml'),
  ('minyak goreng', 'secukupnya')
) as v(name, qty);

with r as (
  insert into public.recipes (title, description, cook_time, servings, steps)
  select 'Tahu Goreng Kecap', 'Tahu goreng dengan saus kecap pedas.', 20, 2, array['Goreng tahu sampai berkulit.', 'Iris cabai dan bawang merah.', 'Campur dengan kecap dan perasan jeruk.', 'Siramkan ke tahu.']
  where not exists (select 1 from public.recipes where title = 'Tahu Goreng Kecap')
  returning id
)
insert into public.recipe_ingredients (recipe_id, name, quantity_text)
select r.id, v.name, v.qty from r, (values
  ('tahu', '6 potong'),
  ('kecap manis', '3 sdm'),
  ('cabai rawit', '5 buah'),
  ('bawang merah', '3 siung'),
  ('jeruk limau', '1 buah'),
  ('minyak goreng', 'secukupnya')
) as v(name, qty);

with r as (
  insert into public.recipes (title, description, cook_time, servings, steps)
  select 'Tahu Telur', 'Tahu dalam dadar telur.', 20, 2, array['Goreng tahu lalu potong dadu.', 'Kocok telur dengan daun bawang dan garam.', 'Campur tahu lalu dadar.', 'Sajikan dengan kecap dan bawang putih goreng.']
  where not exists (select 1 from public.recipes where title = 'Tahu Telur')
  returning id
)
insert into public.recipe_ingredients (recipe_id, name, quantity_text)
select r.id, v.name, v.qty from r, (values
  ('tahu', '4 potong'),
  ('telur', '3 butir'),
  ('daun bawang', '1 batang'),
  ('kecap manis', '2 sdm'),
  ('bawang putih', '1 siung'),
  ('garam', '1/2 sdt'),
  ('minyak goreng', 'secukupnya')
) as v(name, qty);

with r as (
  insert into public.recipes (title, description, cook_time, servings, steps)
  select 'Sayur Bayam Jagung', 'Sayur bening segar.', 20, 4, array['Didihkan air dengan bawang merah dan temu kunci.', 'Masukkan jagung, rebus sampai empuk.', 'Masukkan bayam, garam, dan gula.', 'Masak 2 menit lalu angkat.']
  where not exists (select 1 from public.recipes where title = 'Sayur Bayam Jagung')
  returning id
)
insert into public.recipe_ingredients (recipe_id, name, quantity_text)
select r.id, v.name, v.qty from r, (values
  ('bayam', '2 ikat'),
  ('jagung', '1 buah'),
  ('bawang merah', '4 siung'),
  ('temu kunci', '2 cm'),
  ('garam', '1 sdt'),
  ('gula', '1 sdt'),
  ('air', '1 liter')
) as v(name, qty);

with r as (
  insert into public.recipes (title, description, cook_time, servings, steps)
  select 'Sop Ayam', 'Sop ayam dengan wortel dan kentang.', 45, 4, array['Rebus ayam dan buang busanya.', 'Tumis bawang putih lalu masukkan ke kaldu.', 'Masukkan kentang dan wortel.', 'Bumbui, masak sampai ayam matang.', 'Tambahkan daun bawang dan seledri.']
  where not exists (select 1 from public.recipes where title = 'Sop Ayam')
  returning id
)
insert into public.recipe_ingredients (recipe_id, name, quantity_text)
select r.id, v.name, v.qty from r, (values
  ('ayam', '500 gr'),
  ('wortel', '2 buah'),
  ('kentang', '2 buah'),
  ('daun bawang', '1 batang'),
  ('seledri', '2 batang'),
  ('bawang putih', '4 siung'),
  ('merica', '1/2 sdt'),
  ('garam', 'secukupnya'),
  ('air', '1.5 liter')
) as v(name, qty);

with r as (
  insert into public.recipes (title, description, cook_time, servings, steps)
  select 'Ayam Goreng Bumbu Kuning', 'Ayam goreng berbumbu meresap.', 60, 4, array['Potong ayam.', 'Haluskan bawang, kunyit, dan ketumbar.', 'Ungkep ayam dengan bumbu, serai, daun salam, dan air sampai matang.', 'Goreng sampai kecokelatan.']
  where not exists (select 1 from public.recipes where title = 'Ayam Goreng Bumbu Kuning')
  returning id
)
insert into public.recipe_ingredients (recipe_id, name, quantity_text)
select r.id, v.name, v.qty from r, (values
  ('ayam', '1 ekor'),
  ('bawang merah', '6 siung'),
  ('bawang putih', '4 siung'),
  ('kunyit', '3 cm'),
  ('ketumbar', '1 sdm'),
  ('serai', '2 batang'),
  ('daun salam', '2 lembar'),
  ('garam', '2 sdt'),
  ('air', '500 ml'),
  ('minyak goreng', 'secukupnya')
) as v(name, qty);

with r as (
  insert into public.recipes (title, description, cook_time, servings, steps)
  select 'Ayam Kecap', 'Ayam manis gurih.', 45, 4, array['Goreng ayam setengah matang.', 'Tumis bawang sampai harum.', 'Masukkan ayam, kecap, merica, garam, dan air.', 'Masak sampai ayam matang dan kuah mengental.', 'Tambahkan tomat.']
  where not exists (select 1 from public.recipes where title = 'Ayam Kecap')
  returning id
)
insert into public.recipe_ingredients (recipe_id, name, quantity_text)
select r.id, v.name, v.qty from r, (values
  ('ayam', '500 gr'),
  ('kecap manis', '4 sdm'),
  ('bawang merah', '5 siung'),
  ('bawang putih', '3 siung'),
  ('bawang bombay', '1 buah'),
  ('tomat', '1 buah'),
  ('merica', '1/2 sdt'),
  ('garam', 'secukupnya'),
  ('air', '200 ml'),
  ('minyak goreng', 'secukupnya')
) as v(name, qty);

with r as (
  insert into public.recipes (title, description, cook_time, servings, steps)
  select 'Soto Ayam', 'Soto kuah kuning.', 60, 5, array['Rebus ayam sampai matang lalu suwir.', 'Tumis bumbu halus dengan serai dan daun jeruk.', 'Masukkan ke kaldu dan beri garam.', 'Rebus telur, seduh soun dan tauge.', 'Tata dalam mangkuk lalu siram kuah.']
  where not exists (select 1 from public.recipes where title = 'Soto Ayam')
  returning id
)
insert into public.recipe_ingredients (recipe_id, name, quantity_text)
select r.id, v.name, v.qty from r, (values
  ('ayam', '500 gr'),
  ('tauge', '100 gr'),
  ('soun', '1 bungkus'),
  ('telur', '3 butir'),
  ('bawang merah', '6 siung'),
  ('bawang putih', '4 siung'),
  ('kunyit', '3 cm'),
  ('serai', '2 batang'),
  ('daun jeruk', '3 lembar'),
  ('daun bawang', '1 batang'),
  ('garam', 'secukupnya'),
  ('air', '2 liter')
) as v(name, qty);

with r as (
  insert into public.recipes (title, description, cook_time, servings, steps)
  select 'Capcay Kuah', 'Aneka sayur dalam kuah kental.', 25, 3, array['Tumis bawang putih.', 'Masukkan bakso dan wortel, beri air.', 'Masukkan kembang kol dan sawi.', 'Bumbui lalu kentalkan dengan larutan maizena.']
  where not exists (select 1 from public.recipes where title = 'Capcay Kuah')
  returning id
)
insert into public.recipe_ingredients (recipe_id, name, quantity_text)
select r.id, v.name, v.qty from r, (values
  ('wortel', '1 buah'),
  ('kembang kol', '150 gr'),
  ('sawi', '1 ikat'),
  ('bakso', '8 buah'),
  ('bawang putih', '4 siung'),
  ('saus tiram', '2 sdm'),
  ('tepung maizena', '1 sdm'),
  ('garam', 'secukupnya'),
  ('air', '400 ml'),
  ('minyak goreng', '1 sdm')
) as v(name, qty);

with r as (
  insert into public.recipes (title, description, cook_time, servings, steps)
  select 'Tumis Kangkung', 'Tumisan cepat dan renyah.', 10, 2, array['Siangi dan cuci kangkung.', 'Tumis bawang dan cabai.', 'Masukkan kangkung dan saus tiram.', 'Masak cepat dengan api besar.']
  where not exists (select 1 from public.recipes where title = 'Tumis Kangkung')
  returning id
)
insert into public.recipe_ingredients (recipe_id, name, quantity_text)
select r.id, v.name, v.qty from r, (values
  ('kangkung', '2 ikat'),
  ('bawang merah', '4 siung'),
  ('bawang putih', '3 siung'),
  ('cabai merah', '2 buah'),
  ('saus tiram', '1 sdm'),
  ('garam', 'secukupnya'),
  ('minyak goreng', '2 sdm')
) as v(name, qty);

with r as (
  insert into public.recipes (title, description, cook_time, servings, steps)
  select 'Tumis Buncis Wortel', 'Sayur tumis sederhana.', 15, 3, array['Iris buncis dan wortel.', 'Tumis bawang.', 'Masukkan wortel, buncis, dan air.', 'Bumbui, masak sampai empuk.']
  where not exists (select 1 from public.recipes where title = 'Tumis Buncis Wortel')
  returning id
)
insert into public.recipe_ingredients (recipe_id, name, quantity_text)
select r.id, v.name, v.qty from r, (values
  ('buncis', '200 gr'),
  ('wortel', '1 buah'),
  ('bawang merah', '4 siung'),
  ('bawang putih', '2 siung'),
  ('garam', '1 sdt'),
  ('gula', '1/2 sdt'),
  ('air', '50 ml'),
  ('minyak goreng', '2 sdm')
) as v(name, qty);

with r as (
  insert into public.recipes (title, description, cook_time, servings, steps)
  select 'Sayur Asem', 'Sayur asam segar.', 40, 5, array['Rebus air dengan kacang tanah dan jagung.', 'Masukkan bumbu halus dan daun salam.', 'Masukkan labu siam dan kacang panjang.', 'Tambahkan asam jawa, gula merah, dan garam.']
  where not exists (select 1 from public.recipes where title = 'Sayur Asem')
  returning id
)
insert into public.recipe_ingredients (recipe_id, name, quantity_text)
select r.id, v.name, v.qty from r, (values
  ('jagung', '1 buah'),
  ('kacang panjang', '100 gr'),
  ('labu siam', '1 buah'),
  ('kacang tanah', '50 gr'),
  ('asam jawa', '2 sdm'),
  ('bawang merah', '5 siung'),
  ('cabai merah', '3 buah'),
  ('daun salam', '2 lembar'),
  ('gula merah', '2 sdm'),
  ('garam', 'secukupnya'),
  ('air', '1.5 liter')
) as v(name, qty);

with r as (
  insert into public.recipes (title, description, cook_time, servings, steps)
  select 'Sayur Lodeh', 'Sayur santan gurih.', 40, 5, array['Didihkan air dengan bumbu halus, lengkuas, dan daun salam.', 'Masukkan labu siam dan tempe.', 'Masukkan terong dan kacang panjang.', 'Tuang santan, aduk perlahan sampai matang.']
  where not exists (select 1 from public.recipes where title = 'Sayur Lodeh')
  returning id
)
insert into public.recipe_ingredients (recipe_id, name, quantity_text)
select r.id, v.name, v.qty from r, (values
  ('terong', '2 buah'),
  ('labu siam', '1 buah'),
  ('kacang panjang', '100 gr'),
  ('tempe', '1/2 papan'),
  ('santan', '500 ml'),
  ('bawang merah', '5 siung'),
  ('bawang putih', '3 siung'),
  ('lengkuas', '2 cm'),
  ('daun salam', '2 lembar'),
  ('garam', 'secukupnya'),
  ('gula', '1 sdt'),
  ('air', '500 ml')
) as v(name, qty);

with r as (
  insert into public.recipes (title, description, cook_time, servings, steps)
  select 'Perkedel Kentang', 'Perkedel lembut.', 40, 4, array['Goreng kentang lalu haluskan.', 'Campur bawang goreng, seledri, merica, dan garam.', 'Bentuk bulat pipih.', 'Celup telur lalu goreng.']
  where not exists (select 1 from public.recipes where title = 'Perkedel Kentang')
  returning id
)
insert into public.recipe_ingredients (recipe_id, name, quantity_text)
select r.id, v.name, v.qty from r, (values
  ('kentang', '500 gr'),
  ('telur', '1 butir'),
  ('bawang merah', '5 siung'),
  ('bawang putih', '2 siung'),
  ('seledri', '2 batang'),
  ('merica', '1/2 sdt'),
  ('garam', '1 sdt'),
  ('minyak goreng', 'secukupnya')
) as v(name, qty);

with r as (
  insert into public.recipes (title, description, cook_time, servings, steps)
  select 'Bakwan Sayur', 'Gorengan sayur renyah.', 30, 4, array['Iris sayuran.', 'Campur tepung, bumbu halus, dan air.', 'Masukkan sayuran.', 'Goreng per sendok sampai keemasan.']
  where not exists (select 1 from public.recipes where title = 'Bakwan Sayur')
  returning id
)
insert into public.recipe_ingredients (recipe_id, name, quantity_text)
select r.id, v.name, v.qty from r, (values
  ('tepung terigu', '200 gr'),
  ('wortel', '1 buah'),
  ('kol', '150 gr'),
  ('daun bawang', '2 batang'),
  ('bawang putih', '3 siung'),
  ('merica', '1/2 sdt'),
  ('garam', '1 sdt'),
  ('air', '250 ml'),
  ('minyak goreng', 'secukupnya')
) as v(name, qty);

with r as (
  insert into public.recipes (title, description, cook_time, servings, steps)
  select 'Mie Goreng Jawa', 'Mie goreng manis gurih.', 20, 2, array['Rebus mie lalu tiriskan.', 'Tumis bawang.', 'Orak-arik telur.', 'Masukkan sayur, mie, kecap, dan garam.']
  where not exists (select 1 from public.recipes where title = 'Mie Goreng Jawa')
  returning id
)
insert into public.recipe_ingredients (recipe_id, name, quantity_text)
select r.id, v.name, v.qty from r, (values
  ('mie telur', '200 gr'),
  ('telur', '2 butir'),
  ('sawi', '1 ikat'),
  ('kol', '100 gr'),
  ('bawang merah', '4 siung'),
  ('bawang putih', '3 siung'),
  ('kecap manis', '3 sdm'),
  ('garam', 'secukupnya'),
  ('minyak goreng', '2 sdm')
) as v(name, qty);

with r as (
  insert into public.recipes (title, description, cook_time, servings, steps)
  select 'Bihun Goreng', 'Bihun goreng dengan sayur.', 25, 3, array['Rendam bihun sampai lunak.', 'Tumis bawang lalu orak-arik telur.', 'Masukkan wortel dan sawi.', 'Masukkan bihun dan bumbu, aduk rata.']
  where not exists (select 1 from public.recipes where title = 'Bihun Goreng')
  returning id
)
insert into public.recipe_ingredients (recipe_id, name, quantity_text)
select r.id, v.name, v.qty from r, (values
  ('bihun', '200 gr'),
  ('telur', '2 butir'),
  ('wortel', '1 buah'),
  ('sawi', '1 ikat'),
  ('bawang merah', '4 siung'),
  ('bawang putih', '3 siung'),
  ('kecap manis', '2 sdm'),
  ('garam', 'secukupnya'),
  ('minyak goreng', '2 sdm')
) as v(name, qty);

with r as (
  insert into public.recipes (title, description, cook_time, servings, steps)
  select 'Sambal Goreng Kentang', 'Kentang pedas manis.', 35, 4, array['Potong dadu kentang lalu goreng.', 'Tumis bumbu halus dan daun salam.', 'Beri gula merah dan garam.', 'Masukkan kentang.']
  where not exists (select 1 from public.recipes where title = 'Sambal Goreng Kentang')
  returning id
)
insert into public.recipe_ingredients (recipe_id, name, quantity_text)
select r.id, v.name, v.qty from r, (values
  ('kentang', '500 gr'),
  ('cabai merah', '5 buah'),
  ('bawang merah', '5 siung'),
  ('bawang putih', '3 siung'),
  ('daun salam', '2 lembar'),
  ('gula merah', '1 sdm'),
  ('garam', 'secukupnya'),
  ('minyak goreng', 'secukupnya')
) as v(name, qty);

with r as (
  insert into public.recipes (title, description, cook_time, servings, steps)
  select 'Terong Balado', 'Terong dengan sambal balado.', 20, 3, array['Potong terong lalu goreng sebentar.', 'Haluskan cabai, bawang, dan tomat.', 'Tumis sambal sampai matang.', 'Campur dengan terong.']
  where not exists (select 1 from public.recipes where title = 'Terong Balado')
  returning id
)
insert into public.recipe_ingredients (recipe_id, name, quantity_text)
select r.id, v.name, v.qty from r, (values
  ('terong', '3 buah'),
  ('cabai merah', '5 buah'),
  ('bawang merah', '5 siung'),
  ('bawang putih', '2 siung'),
  ('tomat', '1 buah'),
  ('garam', '1 sdt'),
  ('gula', '1/2 sdt'),
  ('minyak goreng', 'secukupnya')
) as v(name, qty);

with r as (
  insert into public.recipes (title, description, cook_time, servings, steps)
  select 'Ikan Goreng Sambal Tomat', 'Ikan goreng dengan sambal segar.', 35, 3, array['Lumuri ikan dengan jeruk nipis.', 'Balur dengan kunyit, bawang putih, dan garam halus.', 'Goreng sampai matang.', 'Goreng cabai, tomat, dan bawang merah lalu ulek.']
  where not exists (select 1 from public.recipes where title = 'Ikan Goreng Sambal Tomat')
  returning id
)
insert into public.recipe_ingredients (recipe_id, name, quantity_text)
select r.id, v.name, v.qty from r, (values
  ('ikan', '3 ekor'),
  ('jeruk nipis', '1 buah'),
  ('kunyit', '2 cm'),
  ('bawang putih', '2 siung'),
  ('cabai rawit', '8 buah'),
  ('tomat', '2 buah'),
  ('bawang merah', '4 siung'),
  ('garam', 'secukupnya'),
  ('minyak goreng', 'secukupnya')
) as v(name, qty);

with r as (
  insert into public.recipes (title, description, cook_time, servings, steps)
  select 'Pepes Tahu', 'Tahu kukus berbumbu dalam daun.', 45, 4, array['Haluskan tahu.', 'Campur telur, bumbu halus, dan kemangi.', 'Bungkus dengan daun pisang.', 'Kukus 25 menit.']
  where not exists (select 1 from public.recipes where title = 'Pepes Tahu')
  returning id
)
insert into public.recipe_ingredients (recipe_id, name, quantity_text)
select r.id, v.name, v.qty from r, (values
  ('tahu', '8 potong'),
  ('telur', '1 butir'),
  ('daun kemangi', '1 ikat'),
  ('bawang merah', '5 siung'),
  ('bawang putih', '3 siung'),
  ('cabai merah', '3 buah'),
  ('daun pisang', 'secukupnya'),
  ('garam', 'secukupnya')
) as v(name, qty);

with r as (
  insert into public.recipes (title, description, cook_time, servings, steps)
  select 'Sup Telur Tomat', 'Sup hangat dan cepat.', 15, 2, array['Tumis bawang putih dan tomat.', 'Tuang air sampai mendidih.', 'Masukkan kocokan telur sambil diaduk.', 'Bumbui dan beri daun bawang.']
  where not exists (select 1 from public.recipes where title = 'Sup Telur Tomat')
  returning id
)
insert into public.recipe_ingredients (recipe_id, name, quantity_text)
select r.id, v.name, v.qty from r, (values
  ('telur', '2 butir'),
  ('tomat', '2 buah'),
  ('bawang putih', '2 siung'),
  ('daun bawang', '1 batang'),
  ('garam', 'secukupnya'),
  ('merica', '1/4 sdt'),
  ('air', '600 ml'),
  ('minyak goreng', '1 sdm')
) as v(name, qty);

with r as (
  insert into public.recipes (title, description, cook_time, servings, steps)
  select 'Ayam Suwir Pedas', 'Ayam suwir untuk lauk atau bekal.', 40, 4, array['Rebus ayam sampai matang lalu suwir.', 'Tumis bumbu halus, serai, dan daun jeruk.', 'Masukkan ayam.', 'Masak sampai bumbu meresap.']
  where not exists (select 1 from public.recipes where title = 'Ayam Suwir Pedas')
  returning id
)
insert into public.recipe_ingredients (recipe_id, name, quantity_text)
select r.id, v.name, v.qty from r, (values
  ('ayam', '500 gr'),
  ('cabai merah', '5 buah'),
  ('cabai rawit', '5 buah'),
  ('bawang merah', '6 siung'),
  ('bawang putih', '3 siung'),
  ('serai', '1 batang'),
  ('daun jeruk', '4 lembar'),
  ('garam', 'secukupnya'),
  ('gula', '1 sdt'),
  ('minyak goreng', 'secukupnya')
) as v(name, qty);

with r as (
  insert into public.recipes (title, description, cook_time, servings, steps)
  select 'Semur Daging', 'Daging empuk berkuah kecap.', 100, 5, array['Potong daging.', 'Tumis bumbu halus.', 'Masukkan daging sampai berubah warna.', 'Tambahkan air dan kecap, masak sampai empuk.', 'Masukkan kentang dan tomat.']
  where not exists (select 1 from public.recipes where title = 'Semur Daging')
  returning id
)
insert into public.recipe_ingredients (recipe_id, name, quantity_text)
select r.id, v.name, v.qty from r, (values
  ('daging sapi', '500 gr'),
  ('kentang', '2 buah'),
  ('kecap manis', '5 sdm'),
  ('bawang merah', '8 siung'),
  ('bawang putih', '4 siung'),
  ('pala', '1/2 sdt'),
  ('merica', '1 sdt'),
  ('tomat', '1 buah'),
  ('garam', 'secukupnya'),
  ('air', '1 liter'),
  ('minyak goreng', 'secukupnya')
) as v(name, qty);

with r as (
  insert into public.recipes (title, description, cook_time, servings, steps)
  select 'Gado-Gado', 'Sayuran rebus dengan saus kacang.', 40, 4, array['Rebus sayuran dan telur.', 'Goreng tahu, tempe, dan kacang.', 'Haluskan kacang dengan cabai, bawang, gula merah, asam, garam, dan air.', 'Siram sayuran dengan saus.']
  where not exists (select 1 from public.recipes where title = 'Gado-Gado')
  returning id
)
insert into public.recipe_ingredients (recipe_id, name, quantity_text)
select r.id, v.name, v.qty from r, (values
  ('kacang tanah', '200 gr'),
  ('kangkung', '1 ikat'),
  ('tauge', '100 gr'),
  ('kol', '150 gr'),
  ('tahu', '4 potong'),
  ('tempe', '1/2 papan'),
  ('telur', '3 butir'),
  ('cabai rawit', '5 buah'),
  ('bawang putih', '2 siung'),
  ('gula merah', '2 sdm'),
  ('asam jawa', '1 sdm'),
  ('garam', 'secukupnya'),
  ('air', '200 ml'),
  ('minyak goreng', 'secukupnya')
) as v(name, qty);

with r as (
  insert into public.recipes (title, description, cook_time, servings, steps)
  select 'Pisang Goreng', 'Camilan manis.', 20, 4, array['Campur tepung, gula, garam, dan air.', 'Kupas pisang.', 'Celup ke adonan.', 'Goreng sampai keemasan.']
  where not exists (select 1 from public.recipes where title = 'Pisang Goreng')
  returning id
)
insert into public.recipe_ingredients (recipe_id, name, quantity_text)
select r.id, v.name, v.qty from r, (values
  ('pisang', '6 buah'),
  ('tepung terigu', '150 gr'),
  ('gula', '1 sdm'),
  ('garam', '1/4 sdt'),
  ('air', '150 ml'),
  ('minyak goreng', 'secukupnya')
) as v(name, qty);

commit;