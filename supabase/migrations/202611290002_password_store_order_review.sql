-- Password Store: let authorized store admins accept or reject purchase orders.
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
