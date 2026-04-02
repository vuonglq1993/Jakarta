# FPT Employee Web Service – CSW Practical Test

## Tools cần cài
| Tool | Ghi chú |
|------|---------|
| JDK 11+ | Cài JDK, không phải JRE |
| Apache Tomcat 10 | Server để deploy WAR |
| MySQL 8 | Database |
| NetBeans IDE | Tích hợp sẵn wsimport |

---

## Bước 1 – Tạo Database

Mở MySQL Workbench hoặc terminal MySQL:

```sql
source /path/to/database.sql
```

Hoặc copy nội dung file `database.sql` dán thẳng vào Workbench rồi chạy.

---

## Bước 2 – Deploy Web Service (EmployeeWebService)

### Trong NetBeans:
1. **File → Open Project** → chọn thư mục `EmployeeWebService`
2. Chuột phải project → **Properties → Run** → chọn **Tomcat 10**
3. Mở `EmployeeDAO.java` → sửa `PASSWORD = ""` thành password MySQL của bạn
4. Chuột phải project → **Clean and Build** → **Run**
5. Kiểm tra WSDL tại:
   `http://localhost:8080/EmployeeWebService/EmployeeService?wsdl`

---

## Bước 3 – Generate Client Stub (quan trọng!)

NetBeans sẽ tự generate code từ WSDL:

1. Mở project `EmployeeWebClient`
2. Chuột phải **Source Packages** → **New → Web Service Client**
3. Chọn **WSDL URL**: `http://localhost:8080/EmployeeWebService/EmployeeService?wsdl`
4. Package: `com.fpt.ws`
5. Click **Finish** → NetBeans tự sinh ra `EmployeeService_Service.java`, `Employee.java`, v.v.

### Hoặc dùng wsimport (terminal):
```bash
wsimport -keep -p com.fpt.ws \
  -s EmployeeWebClient/src/main/java \
  http://localhost:8080/EmployeeWebService/EmployeeService?wsdl
```

---

## Bước 4 – Deploy Web Client (EmployeeWebClient)

1. Chuột phải `EmployeeWebClient` → **Run**
2. Truy cập: `http://localhost:8080/EmployeeWebClient/index.jsp`

---

## Luồng hoạt động

```
Browser (JSP index.jsp)
        │  SOAP/HTTP
        ▼
EmployeeService.java  (@WebService)
        │  JDBC
        ▼
MySQL → table: employee (id, name, salary)
```

---

## File mapping với điểm số đề thi
| Yêu cầu | File |
|---------|------|
| Database table (1đ) | `database.sql` |
| Employee class (1đ) | `EmployeeWebService/.../Employee.java` |
| getEmployees (2đ) | `EmployeeService.java` |
| addEmployees (2đ) | `EmployeeService.java` |
| updateEmployee (2đ) | `EmployeeService.java` |
| Web application (5đ) | `EmployeeWebClient/.../index.jsp` |
| Programming style (2đ) | Toàn bộ code |
