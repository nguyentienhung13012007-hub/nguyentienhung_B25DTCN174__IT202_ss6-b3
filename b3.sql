-- Tổng số đơn mỗi user_id → dùng COUNT(*)
-- Số đơn bị hủy → phải đếm có điều kiện
-- SUM(CASE WHEN status = 'CANCELLED' THEN 1 ELSE 0 END)
-- sửa 
SELECT 
    user_id,
    COUNT(*) AS total_orders,
    SUM(CASE 
            WHEN status = 'CANCELLED' THEN 1 
            ELSE 0 
        END) AS cancelled_orders
FROM Bookings
GROUP BY user_id
HAVING 
    COUNT(*) >= 10
    AND SUM(CASE 
                WHEN status = 'CANCELLED' THEN 1 
                ELSE 0 
            END) > 5;