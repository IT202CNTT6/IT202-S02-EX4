-- Giải pháp an toàn (dùng cho hệ thống lớn 2 triệu bản ghi)

ALTER TABLE Users ADD Phone_new VARCHAR(15);

UPDATE Users SET Phone_new = CAST(Phone AS CHAR);

ALTER TABLE Users DROP COLUMN Phone;

ALTER TABLE Users CHANGE Phone_new Phone VARCHAR(15);

-- Tạo cột mới kiểu đúng (VARCHAR)
-- Copy dữ liệu sang
-- Xóa cột cũ
-- Đổi tên lại như ban đầu