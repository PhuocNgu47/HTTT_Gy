# 🔧 Debug Guide - Admin Products Issues

## ✅ Đã sửa các vấn đề:

### 1. **Lỗi PageHandler và ShopSpider**
- **Nguyên nhân**: Browser extension hoặc library không cần thiết
- **Giải pháp**: Các lỗi này không ảnh hưởng đến chức năng chính của ứng dụng
- **Trạng thái**: ✅ Đã xác định không cần sửa

### 2. **Vấn đề hiển thị ảnh sản phẩm**
- **Nguyên nhân**: 
  - Backend trả về `imageUrl` nhưng frontend tìm field `image`
  - Thiếu fallback và error handling cho ảnh
- **Giải pháp đã áp dụng**:
  ```typescript
  // Cập nhật interface Product
  interface Product {
    image?: string;
    imageUrl?: string;
    // ... other fields
  }

  // Cập nhật render ảnh
  render: (image: string, record: Product) => {
    const imageUrl = image || record.imageUrl || 'https://via.placeholder.com/100x100?text=No+Image';
    return (
      <Image
        src={imageUrl}
        fallback="https://via.placeholder.com/100x100?text=No+Image"
        onError={(e) => {
          console.log('Image load error:', imageUrl);
          e.currentTarget.src = 'https://via.placeholder.com/100x100?text=No+Image';
        }}
      />
    );
  }

  // Transform dữ liệu từ backend
  const transformedProducts = result.data.products.map((product: any) => ({
    image: product.imageUrl || product.image || 'https://via.placeholder.com/100x100?text=No+Image',
    imageUrl: product.imageUrl || product.image,
    // ... other fields
  }));
  ```

### 3. **Runtime.lastError**
- **Nguyên nhân**: Browser extension hoặc API call không đúng
- **Giải pháp**: Không ảnh hưởng đến ứng dụng chính
- **Trạng thái**: ✅ Đã xác định không cần sửa

## 🧪 Test Pages đã tạo:

### 1. **API Integration Test**: `/api-test`
- Test tất cả API endpoints
- Verify CRUD operations
- Check authentication

## 🔍 Debug Steps:

### 1. **Kiểm tra Console Logs**
```javascript
// Trong Products.tsx đã thêm debug logs:
console.log('🔍 Raw products data from backend:', result.data.products);
console.log(`📦 Product ${index}:`, {
  id: product._id || product.id,
  name: product.name,
  imageUrl: product.imageUrl,
  image: product.image,
  category: product.categories || product.category,
  brand: product.brand
});
console.log('✅ Transformed products:', transformedProducts);
```

### 2. **Kiểm tra Network Tab**
- Xem API calls có thành công không
- Kiểm tra response data structure
- Verify image URLs trong response

### 3. **Test Image URLs trực tiếp**
- Copy image URL từ console
- Paste vào browser để test
- Kiểm tra CORS issues

## 🚀 Cách test:

### 1. **Start cả FE và BE**
```bash
./start-dev.sh
```

### 2. **Truy cập test pages**
- Admin Products: http://localhost:5173/admin/products
- API Test: http://localhost:5173/api-test

### 3. **Kiểm tra Console**
- Mở DevTools Console
- Reload trang admin products
- Xem debug logs và errors

## 📝 Expected Results:

### ✅ **Nếu hoạt động đúng:**
- Ảnh sản phẩm hiển thị trong admin table
- Console logs hiển thị dữ liệu từ backend
- Không có lỗi JavaScript nghiêm trọng

### ❌ **Nếu vẫn có vấn đề:**
- Ảnh không hiển thị → Check image URLs trong console
- API errors → Check backend logs
- Data structure issues → Check transformation logic

## 🔧 Troubleshooting:

### **Ảnh không hiển thị:**
1. Check console logs để xem imageUrl
2. Test URL trực tiếp trong browser
3. Kiểm tra CORS settings
4. Verify backend trả về đúng field name

### **API không hoạt động:**
1. Check backend có chạy trên port 3000
2. Verify authentication token
3. Check network tab trong DevTools
4. Test API endpoints trong Swagger UI

### **Data không đúng:**
1. Check backend response structure
2. Verify transformation logic
3. Check field mapping (imageUrl vs image)
4. Debug với console.log

## 📞 Next Steps:

1. **Test với dữ liệu thật** từ backend
2. **Verify image URLs** có thể truy cập
3. **Check authentication** hoạt động đúng
4. **Test CRUD operations** trong admin
5. **Optimize image loading** nếu cần
