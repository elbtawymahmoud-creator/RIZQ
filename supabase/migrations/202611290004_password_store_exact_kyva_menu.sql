-- Replace estimated KYVA menu items with exact prices from the supplied menu.
-- Prices are copied exactly as printed; the store currently labels amounts in EGP.

DELETE FROM public.products
WHERE description LIKE 'قائمة كيفا |%'
   OR description LIKE 'مخبوزات وحلويات — صورة تقريبية%'
   OR description LIKE 'مشروبات شتوية — صورة تقريبية%'
   OR description LIKE 'إضافة — صورة تقريبية%'
   OR description LIKE 'دلال — صورة تقريبية%'
   OR description LIKE 'مشروبات — سعر تقديري للكوب%'
   OR description LIKE 'مشروبات أخرى.%';

INSERT INTO public.products
  (name, description, price, available, is_demo, image_url, gallery_urls)
SELECT v.name, v.description, v.price, true, false, v.image_url, '[]'::jsonb
FROM (VALUES
  ('شاي كيفا - كوب ورقي', 'قائمة كيفا | الشاي', 6, 'https://images.unsplash.com/photo-1544787219-7f47ccb76574?w=900&auto=format&fit=crop&q=85'),
  ('شاي كيفا - كوب زجاج صغير', 'قائمة كيفا | الشاي', 7, 'https://images.unsplash.com/photo-1544787219-7f47ccb76574?w=900&auto=format&fit=crop&q=85'),
  ('شاي كيفا - كوب زجاج كبير', 'قائمة كيفا | الشاي', 9, 'https://images.unsplash.com/photo-1544787219-7f47ccb76574?w=900&auto=format&fit=crop&q=85'),
  ('شاي سنجيني - كوب ورقي', 'قائمة كيفا | الشاي', 6, 'https://images.unsplash.com/photo-1544787219-7f47ccb76574?w=900&auto=format&fit=crop&q=85'),
  ('شاي سنجيني - كوب زجاج صغير', 'قائمة كيفا | الشاي', 7, 'https://images.unsplash.com/photo-1544787219-7f47ccb76574?w=900&auto=format&fit=crop&q=85'),
  ('شاي سنجيني - كوب زجاج كبير', 'قائمة كيفا | الشاي', 9, 'https://images.unsplash.com/photo-1544787219-7f47ccb76574?w=900&auto=format&fit=crop&q=85'),
  ('شاي عراقي - كوب ورقي', 'قائمة كيفا | الشاي', 6, 'https://images.unsplash.com/photo-1544787219-7f47ccb76574?w=900&auto=format&fit=crop&q=85'),
  ('شاي عراقي - كوب زجاج صغير', 'قائمة كيفا | الشاي', 7, 'https://images.unsplash.com/photo-1544787219-7f47ccb76574?w=900&auto=format&fit=crop&q=85'),
  ('شاي عراقي - كوب زجاج كبير', 'قائمة كيفا | الشاي', 9, 'https://images.unsplash.com/photo-1544787219-7f47ccb76574?w=900&auto=format&fit=crop&q=85'),
  ('شاي جمر - كوب ورقي', 'قائمة كيفا | الشاي', 6, 'https://images.unsplash.com/photo-1544787219-7f47ccb76574?w=900&auto=format&fit=crop&q=85'),
  ('شاي جمر - كوب زجاج صغير', 'قائمة كيفا | الشاي', 7, 'https://images.unsplash.com/photo-1544787219-7f47ccb76574?w=900&auto=format&fit=crop&q=85'),
  ('شاي جمر - كوب زجاج كبير', 'قائمة كيفا | الشاي', 9, 'https://images.unsplash.com/photo-1544787219-7f47ccb76574?w=900&auto=format&fit=crop&q=85'),
  ('كرك - كوب ورقي', 'قائمة كيفا | الشاي', 7, 'https://images.unsplash.com/photo-1571934811356-5cc061b6821f?w=900&auto=format&fit=crop&q=85'),
  ('كرك - كوب زجاج كبير', 'قائمة كيفا | الشاي', 10, 'https://images.unsplash.com/photo-1571934811356-5cc061b6821f?w=900&auto=format&fit=crop&q=85'),
  ('قهوة تركية', 'قائمة كيفا | المشروبات الشتوية', 16, 'https://images.unsplash.com/photo-1495474472287-4d71bcdd2085?w=900&auto=format&fit=crop&q=85'),
  ('سحلب', 'قائمة كيفا | المشروبات الشتوية', 14, 'https://images.unsplash.com/photo-1544787219-7f47ccb76574?w=900&auto=format&fit=crop&q=85'),
  ('حليب زعتر', 'قائمة كيفا | المشروبات الشتوية', 10, 'https://images.unsplash.com/photo-1544787219-7f47ccb76574?w=900&auto=format&fit=crop&q=85'),
  ('زعتر سادة', 'قائمة كيفا | المشروبات الشتوية', 7, 'https://images.unsplash.com/photo-1615485290382-441e4d049cb5?w=900&auto=format&fit=crop&q=85'),
  ('دلة قهوة عربية', 'قائمة كيفا | لمّة كيفا', 32, 'https://images.unsplash.com/photo-1495474472287-4d71bcdd2085?w=900&auto=format&fit=crop&q=85'),
  ('إبريق شاي', 'قائمة كيفا | لمّة كيفا', 35, 'https://images.unsplash.com/photo-1544787219-7f47ccb76574?w=900&auto=format&fit=crop&q=85'),
  ('إبريق كرك', 'قائمة كيفا | لمّة كيفا', 40, 'https://images.unsplash.com/photo-1571934811356-5cc061b6821f?w=900&auto=format&fit=crop&q=85'),
  ('ماء', 'قائمة كيفا | مشروبات أخرى', 3, 'https://images.unsplash.com/photo-1548839140-29a749e1cf4d?w=900&auto=format&fit=crop&q=85'),
  ('خلية نحل بالجبن', 'قائمة كيفا | المأكولات والحلويات', 27, 'https://images.unsplash.com/photo-1608198093002-ad4e005484f0?w=900&auto=format&fit=crop&q=85'),
  ('خلية نحل بالجبن والزعتر', 'قائمة كيفا | المأكولات والحلويات', 29, 'https://images.unsplash.com/photo-1608198093002-ad4e005484f0?w=900&auto=format&fit=crop&q=85'),
  ('محلى زايد', 'قائمة كيفا | المأكولات والحلويات', 14, 'https://images.unsplash.com/photo-1509440159596-0249088772ff?w=900&auto=format&fit=crop&q=85'),
  ('محلى زايد بالجبن والعسل / الدبس', 'قائمة كيفا | المأكولات والحلويات', 19, 'https://images.unsplash.com/photo-1587049352846-4a222e784d38?w=900&auto=format&fit=crop&q=85'),
  ('جباب سادة', 'قائمة كيفا | المأكولات والحلويات', 16, 'https://images.unsplash.com/photo-1509440159596-0249088772ff?w=900&auto=format&fit=crop&q=85'),
  ('جباب بالجبن والعسل / الدبس', 'قائمة كيفا | المأكولات والحلويات', 19, 'https://images.unsplash.com/photo-1587049352846-4a222e784d38?w=900&auto=format&fit=crop&q=85'),
  ('خمير بالجبن والعسل / الدبس', 'قائمة كيفا | المأكولات والحلويات', 19, 'https://images.unsplash.com/photo-1608198093002-ad4e005484f0?w=900&auto=format&fit=crop&q=85'),
  ('خبز خمير', 'قائمة كيفا | المأكولات والحلويات', 16, 'https://images.unsplash.com/photo-1608198093002-ad4e005484f0?w=900&auto=format&fit=crop&q=85'),
  ('عصيدة', 'قائمة كيفا | المأكولات والحلويات', 18, 'https://images.unsplash.com/photo-1578985545062-69928b1d9587?w=900&auto=format&fit=crop&q=85'),
  ('خبيصة', 'قائمة كيفا | المأكولات والحلويات', 18, 'https://images.unsplash.com/photo-1578985545062-69928b1d9587?w=900&auto=format&fit=crop&q=85'),
  ('سحلب - المأكولات والحلويات', 'قائمة كيفا | المأكولات والحلويات', 16, 'https://images.unsplash.com/photo-1544787219-7f47ccb76574?w=900&auto=format&fit=crop&q=85'),
  ('عسل', 'قائمة كيفا | الإضافات', 2, 'https://images.unsplash.com/photo-1587049352846-4a222e784d38?w=900&auto=format&fit=crop&q=85'),
  ('دبس', 'قائمة كيفا | الإضافات', 2, 'https://images.unsplash.com/photo-1587049352846-4a222e784d38?w=900&auto=format&fit=crop&q=85'),
  ('جبن', 'قائمة كيفا | الإضافات', 2, 'https://images.unsplash.com/photo-1486297678162-eb2a19b0a32d?w=900&auto=format&fit=crop&q=85'),
  ('حبق', 'قائمة كيفا | الإضافات', 1, 'https://images.unsplash.com/photo-1615485290382-441e4d049cb5?w=900&auto=format&fit=crop&q=85'),
  ('نعناع', 'قائمة كيفا | الإضافات', 1, 'https://images.unsplash.com/photo-1615485290382-441e4d049cb5?w=900&auto=format&fit=crop&q=85'),
  ('زعفران', 'قائمة كيفا | الإضافات', 3, 'https://images.unsplash.com/photo-1615485290382-441e4d049cb5?w=900&auto=format&fit=crop&q=85'),
  ('دلة شاي', 'قائمة كيفا | دلة تيك أوي', 55, 'https://images.unsplash.com/photo-1544787219-7f47ccb76574?w=900&auto=format&fit=crop&q=85'),
  ('دلة قهوة', 'قائمة كيفا | دلة تيك أوي', 55, 'https://images.unsplash.com/photo-1495474472287-4d71bcdd2085?w=900&auto=format&fit=crop&q=85'),
  ('دلة حليب زعتر', 'قائمة كيفا | دلة تيك أوي', 65, 'https://images.unsplash.com/photo-1544787219-7f47ccb76574?w=900&auto=format&fit=crop&q=85'),
  ('دلة كرك', 'قائمة كيفا | دلة تيك أوي', 65, 'https://images.unsplash.com/photo-1571934811356-5cc061b6821f?w=900&auto=format&fit=crop&q=85'),
  ('إعادة تعبئة', 'قائمة كيفا | دلة تيك أوي', 45, 'https://images.unsplash.com/photo-1544787219-7f47ccb76574?w=900&auto=format&fit=crop&q=85')) AS v(name, description, price, image_url);

UPDATE public.products SET available = true, is_demo = false WHERE description LIKE 'قائمة كيفا |%';
NOTIFY pgrst, 'reload schema';
