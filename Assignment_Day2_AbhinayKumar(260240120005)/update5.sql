UPDATE enrollments
SET payment_status='PAID'
WHERE grade IS NOT NULL;