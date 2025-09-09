# 👥 User Management API Integration

## ✅ Đã hoàn thành cập nhật API cho Admin User Management

### 🔧 **Các thay đổi chính:**

1. **Backend User API Endpoints:**
   - `GET /api/user` - Lấy tất cả users (Admin only)
   - `GET /api/user/profile/:id` - Lấy thông tin user theo ID
   - `POST /api/user/create` - Tạo user mới (Admin only)
   - `PATCH /api/user/update/:id` - Cập nhật user
   - `DELETE /api/user/delete/:id` - Xóa user

2. **AdminService Updates (`src/services/adminService.js`):**
   ```javascript
   // User Management methods
   async getUsers({ page, limit, search, role, status })
   async createUser(userData)
   async updateUser(userId, userData)
   async deleteUser(userId)
   async getUserById(userId)
   ```

3. **Customers Component Updates (`src/pages/admin2/pages/Customers.tsx`):**
   - Tích hợp với real API calls
   - Thêm loading states và error handling
   - Cập nhật filters để hoạt động với backend parameters
   - Hỗ trợ pagination từ backend
   - Transform dữ liệu từ backend để match với UI

### 🎯 **Tính năng đã implement:**

#### **1. User List với Filters:**
- **Search**: Tìm kiếm theo tên, email, phone, ID
- **Role Filter**: Lọc theo USER/ADMIN
- **Status Filter**: Lọc theo active/inactive
- **Pagination**: Hỗ trợ phân trang từ backend

#### **2. User Details Modal:**
- Hiển thị thông tin chi tiết user
- Thống kê đơn hàng (mock data)
- Lịch sử đơn hàng (mock data)
- Thông tin cá nhân từ backend

#### **3. User Actions:**
- **View Details**: Xem chi tiết user
- **Update Status**: Cập nhật trạng thái active/inactive
- **CRUD Operations**: Create, Read, Update, Delete (API ready)

### 📊 **Data Structure:**

#### **Backend User Schema:**
```typescript
interface User {
  _id: string;
  email: string;
  firstName: string;
  lastName: string;
  gender: 'MALE' | 'FEMALE';
  birth?: Date;
  address?: string;
  telephone?: string;
  avatar?: string;
  role: 'USER' | 'ADMIN';
  createdAt: string;
  updatedAt: string;
}
```

#### **Frontend Customer Interface:**
```typescript
interface Customer {
  key: string;
  id: string;
  email: string;
  firstName: string;
  lastName: string;
  fullName: string;
  phone: string;
  address: string;
  role: string;
  gender: string;
  birth?: Date;
  avatar?: string;
  createdAt: string;
  updatedAt: string;
  status: 'active' | 'inactive';
  // Computed fields for display
  totalOrders?: number;
  totalSpent?: number;
  lastOrderDate?: string;
  orders?: CustomerOrder[];
}
```

### 🚀 **Cách sử dụng:**

#### **1. Start Services:**
```bash
./start-dev.sh
```

#### **2. Truy cập Admin Dashboard:**
- **User Management**: http://localhost:5173/admin/customers
- **API Test**: http://localhost:5173/api-test

#### **3. Test API Calls:**
```javascript
// Get users with filters
const result = await adminService.getUsers({
  page: 1,
  limit: 10,
  search: 'john',
  role: 'USER',
  status: 'active'
});

// Create new user
const newUser = await adminService.createUser({
  email: 'user@example.com',
  password: 'password123',
  firstName: 'John',
  lastName: 'Doe',
  role: 'USER'
});

// Update user
const updated = await adminService.updateUser(userId, {
  firstName: 'Jane',
  lastName: 'Smith'
});

// Delete user
const deleted = await adminService.deleteUser(userId);
```

### 🔍 **Debug Information:**

#### **Console Logs:**
```javascript
// Raw users data from backend
console.log('🔍 Raw users data from backend:', allUsers);

// Individual user data
console.log(`👤 User ${index}:`, {
  id: user._id || user.id,
  email: user.email,
  firstName: user.firstName,
  lastName: user.lastName,
  role: user.role,
  telephone: user.telephone,
  address: user.address
});

// Transformed users
console.log('✅ Transformed users:', users);
```

### 📝 **API Parameters:**

#### **Get Users:**
```javascript
await adminService.getUsers({
  page: 1,           // Page number
  limit: 10,         // Items per page
  search: 'john',    // Search query
  role: 'USER',      // Filter by role
  status: 'active'   // Filter by status
});
```

#### **Response Format:**
```javascript
{
  success: true,
  data: {
    users: [...],           // Array of users
    pagination: {
      page: 1,
      limit: 10,
      total: 100,
      totalPages: 10
    }
  }
}
```

### 🧪 **Testing:**

#### **1. Manual Testing:**
- Truy cập http://localhost:5173/admin/customers
- Test search và filters
- Test pagination
- Test view user details
- Test update user status

#### **2. API Testing:**
- Truy cập http://localhost:5173/api-test
- Run "Run API Tests" button
- Check "Get Users" test result

#### **3. Backend Testing:**
- Swagger UI: http://localhost:3000/api
- Test user endpoints directly

### 🔧 **Troubleshooting:**

#### **Users không load:**
1. Check backend có chạy trên port 3000
2. Verify authentication token
3. Check console logs cho errors
4. Test API endpoints trong Swagger UI

#### **Filters không hoạt động:**
1. Check console logs để xem filter values
2. Verify API calls với network tab
3. Check backend có hỗ trợ filter parameters

#### **User details không hiển thị:**
1. Check selectedCustomer state
2. Verify data transformation
3. Check optional fields handling

### 🎯 **Next Steps:**

1. **Integrate với Order API** để hiển thị thống kê thật
2. **Add User Creation Form** trong admin
3. **Implement User Edit Modal** với form validation
4. **Add Bulk Actions** (delete multiple users)
5. **Add Export Functionality** (CSV, Excel)
6. **Implement User Roles Management**
7. **Add User Activity Logs**

### 📞 **Support:**

Nếu gặp vấn đề:
1. Check console logs cho debug information
2. Verify backend API endpoints
3. Test với Swagger UI
4. Check authentication và permissions
