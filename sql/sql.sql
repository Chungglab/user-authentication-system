CREATE DATABASE AuthDB;
GO
USE AuthDB;
GO
CREATE TABLE users (
    id INT IDENTITY(1,1) PRIMARY KEY,
    username NVARCHAR(50) UNIQUE NOT NULL,
    password_hash NVARCHAR(64) NOT NULL,
    salt NVARCHAR(32) NOT NULL,
    failed_attempts INT DEFAULT 0
);
INSERT INTO users (username, password_hash, salt, failed_attempts)
VALUES (
    N'chung',
    'a44934344c553000cb198d77cae685d33563617a01b17dc60d45a5557ad9c21d',
    'abc123',
    0
);

INSERT INTO users (username, password_hash, salt, failed_attempts)
VALUES (
    N'nhi',
    'e99a18c428cb38d5f260853678922e03abd8334f8cfc3d8b0b3bdb54d6b3b6c4',
    'abc123',
    0
);
SELECT * FROM users;

SELECT username, failed_attempts FROM users;


CREATE TABLE login_logs (
    id INT IDENTITY(1,1) PRIMARY KEY,
    username NVARCHAR(50),
    status NVARCHAR(20),
    log_time DATETIME DEFAULT GETDATE()
);
--A. User sai mật khẩu nhiều (brute-force)
SELECT username, COUNT(*) AS fail_count
FROM login_logs
WHERE status = 'WRONG_PASSWORD'
  AND log_time >= DATEADD(MINUTE, -10, GETDATE())
GROUP BY username
HAVING COUNT(*) >= 3;

--B. Dò username (user không tồn tại)
SELECT username, COUNT(*) AS attempts
FROM login_logs
WHERE status = 'USER_NOT_FOUND'
  AND log_time >= DATEADD(MINUTE, -10, GETDATE())
GROUP BY username
HAVING COUNT(*) >= 3;

--Tổng quan hoạt động
SELECT status, COUNT(*) AS total
FROM login_logs
GROUP BY status;













