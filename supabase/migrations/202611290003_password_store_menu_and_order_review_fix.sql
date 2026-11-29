-- Password Store: seed KYVA-inspired menu products with temporary EGP prices,
-- and refresh PostgREST after defining the purchase-order review RPC.
-- Prices below are estimates in EGP, not prices transcribed from the photographed menu.

CREATE OR REPLACE FUNCTION public.admin_review_store_order(
  p_order_id uuid,
  p_decision text
)
RETURNS boolean
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path TO ''
AS $function$
DECLARE
  v_email text;
BEGIN
  IF auth.uid() IS NULL THEN
    RAISE EXCEPTION 'يجب تسجيل الدخول بحساب المدير أولاً';
  END IF;

  SELECT lower(email) INTO v_email
  FROM auth.users
  WHERE id = auth.uid();

  IF v_email IS DISTINCT FROM 'elbtawy.mahmoud@gmail.com'
     AND NOT EXISTS (
       SELECT 1
       FROM public.store_admins
       WHERE lower(email) = v_email
     ) THEN
    RAISE EXCEPTION 'غير مصرح لك بمراجعة طلبات الشراء';
  END IF;

  IF p_decision NOT IN ('accepted', 'rejected') THEN
    RAISE EXCEPTION 'قرار مراجعة الطلب غير صحيح';
  END IF;

  UPDATE public.store_orders
  SET status = CASE WHEN p_decision = 'accepted' THEN 'confirmed' ELSE 'rejected' END
  WHERE id = p_order_id
    AND status = 'pending_review';

  IF NOT FOUND THEN
    RAISE EXCEPTION 'الطلب غير موجود أو تمت مراجعته من قبل';
  END IF;

  RETURN true;
END;
$function$;

REVOKE ALL ON FUNCTION public.admin_review_store_order(uuid, text) FROM PUBLIC;
GRANT EXECUTE ON FUNCTION public.admin_review_store_order(uuid, text) TO authenticated;

INSERT INTO public.products
  (name, description, price, available, is_demo, image_url, gallery_urls)
SELECT v.name, v.description, v.price, true, false, v.image_url, '[]'::jsonb
FROM (VALUES
  ('خلية نحل بالجبن', 'مخبوزات وحلويات — صورة تقريبية للمنتج.', 75, 'https://images.unsplash.com/photo-1608198093002-ad4e005484f0?w=900&auto=format&fit=crop&q=85'),
  ('خلية نحل بالجبن والزعتر', 'مخبوزات وحلويات — صورة تقريبية للمنتج.', 85, 'https://images.unsplash.com/photo-1509440159596-0249088772ff?w=900&auto=format&fit=crop&q=85'),
  ('محلى زايد', 'مخبوزات وحلويات — صورة تقريبية للمنتج.', 90, 'https://images.unsplash.com/photo-1578985545062-69928b1d9587?w=900&auto=format&fit=crop&q=85'),
  ('محلى زايد بالجبن والعسل والدبس', 'مخبوزات وحلويات — صورة تقريبية للمنتج.', 105, 'https://images.unsplash.com/photo-1587049352846-4a222e784d38?w=900&auto=format&fit=crop&q=85'),
  ('جباب سادة', 'مخبوزات وحلويات — صورة تقريبية للمنتج.', 65, 'https://images.unsplash.com/photo-1509440159596-0249088772ff?w=900&auto=format&fit=crop&q=85'),
  ('جباب بالجبن والعسل والدبس', 'مخبوزات وحلويات — صورة تقريبية للمنتج.', 100, 'https://images.unsplash.com/photo-1587049352846-4a222e784d38?w=900&auto=format&fit=crop&q=85'),
  ('خمير بالجبن والعسل والدبس', 'مخبوزات وحلويات — صورة تقريبية للمنتج.', 100, 'https://images.unsplash.com/photo-1608198093002-ad4e005484f0?w=900&auto=format&fit=crop&q=85'),
  ('خبز خمير', 'مخبوزات وحلويات — صورة تقريبية للمنتج.', 55, 'https://images.unsplash.com/photo-1509440159596-0249088772ff?w=900&auto=format&fit=crop&q=85'),
  ('عصيدة', 'مخبوزات وحلويات — صورة تقريبية للمنتج.', 70, 'https://images.unsplash.com/photo-1578985545062-69928b1d9587?w=900&auto=format&fit=crop&q=85'),
  ('خبيصة', 'مخبوزات وحلويات — صورة تقريبية للمنتج.', 75, 'https://images.unsplash.com/photo-1578985545062-69928b1d9587?w=900&auto=format&fit=crop&q=85'),
  ('سحلب', 'مشروبات شتوية — صورة تقريبية للمنتج.', 60, 'https://images.unsplash.com/photo-1544787219-7f47ccb76574?w=900&auto=format&fit=crop&q=85'),
  ('عسل', 'إضافة — صورة تقريبية للمنتج.', 20, 'https://images.unsplash.com/photo-1587049352846-4a222e784d38?w=900&auto=format&fit=crop&q=85'),
  ('دبس', 'إضافة — صورة تقريبية للمنتج.', 20, 'https://images.unsplash.com/photo-1587049352846-4a222e784d38?w=900&auto=format&fit=crop&q=85'),
  ('جبن', 'إضافة — صورة تقريبية للمنتج.', 20, 'https://images.unsplash.com/photo-1486297678162-eb2a19b0a32d?w=900&auto=format&fit=crop&q=85'),
  ('حبق', 'إضافة — صورة تقريبية للمنتج.', 15, 'https://images.unsplash.com/photo-1615485290382-441e4d049cb5?w=900&auto=format&fit=crop&q=85'),
  ('نعناع', 'إضافة — صورة تقريبية للمنتج.', 15, 'https://images.unsplash.com/photo-1628556270448-4d4e4148e1b1?w=900&auto=format&fit=crop&q=85'),
  ('زعفران', 'إضافة — صورة تقريبية للمنتج.', 25, 'https://images.unsplash.com/photo-1596040033229-a9821ebd058d?w=900&auto=format&fit=crop&q=85'),
  ('دلة شاي', 'دلال — صورة تقريبية للمنتج.', 95, 'https://images.unsplash.com/photo-1544787219-7f47ccb76574?w=900&auto=format&fit=crop&q=85'),
  ('دلة قهوة', 'دلال — صورة تقريبية للمنتج.', 120, 'https://images.unsplash.com/photo-1495474472287-4d71bcdd2085?w=900&auto=format&fit=crop&q=85'),
  ('دلة حليب زعتر', 'دلال — صورة تقريبية للمنتج.', 110, 'https://images.unsplash.com/photo-1576092768241-dec231879fc3?w=900&auto=format&fit=crop&q=85'),
  ('دلة كرك', 'دلال — صورة تقريبية للمنتج.', 100, 'https://images.unsplash.com/photo-1571934811356-5cc061b6821f?w=900&auto=format&fit=crop&q=85'),
  ('إعادة تعبئة', 'دلال — صورة تقريبية للمنتج.', 30, 'https://images.unsplash.com/photo-1544787219-7f47ccb76574?w=900&auto=format&fit=crop&q=85'),
  ('شاي كيفا', 'مشروبات — سعر تقديري للكوب.', 25, 'https://images.unsplash.com/photo-1544787219-7f47ccb76574?w=900&auto=format&fit=crop&q=85'),
  ('شاي سنفني', 'مشروبات — سعر تقديري للكوب.', 25, 'https://images.unsplash.com/photo-1544787219-7f47ccb76574?w=900&auto=format&fit=crop&q=85'),
  ('شاي عراقي', 'مشروبات — سعر تقديري للكوب.', 25, 'https://images.unsplash.com/photo-1544787219-7f47ccb76574?w=900&auto=format&fit=crop&q=85'),
  ('شاي جمر', 'مشروبات — سعر تقديري للكوب.', 25, 'https://images.unsplash.com/photo-1544787219-7f47ccb76574?w=900&auto=format&fit=crop&q=85'),
  ('كرك', 'مشروبات — سعر تقديري للكوب.', 30, 'https://images.unsplash.com/photo-1571934811356-5cc061b6821f?w=900&auto=format&fit=crop&q=85'),
  ('ماء', 'مشروبات أخرى.', 15, 'https://images.unsplash.com/photo-1548839140-29a749e1cf4d?w=900&auto=format&fit=crop&q=85')
) AS v(name, description, price, image_url)
WHERE NOT EXISTS (
  SELECT 1 FROM public.products p WHERE lower(trim(p.name)) = lower(trim(v.name))
);

NOTIFY pgrst, 'reload schema';
