# XDHTTT Project - Frontend & Backend Integration

## 🚀 Quick Start

### Option 1: Using the start script (Recommended)
```bash
# Make script executable (Linux/Mac)
chmod +x start-dev.sh

# Start both Frontend and Backend
./start-dev.sh
```

### Option 2: Manual start
```bash
# Terminal 1 - Start Backend
cd BE_webb/XDHTTT_Project_Backend
npm install
npm run start:dev

# Terminal 2 - Start Frontend  
cd FE_web
npm install
npm run dev
```

## 📊 Services

- **Backend API**: http://localhost:3000/api
- **Frontend**: http://localhost:5173
- **API Documentation**: http://localhost:3000/api (Swagger UI)

## 🔧 What's Been Updated

### Frontend Changes

1. **API Client (`src/api/client.ts`)**
   - Replaced skeleton with real axios implementation
   - Added authentication interceptors
   - Added error handling and token refresh

2. **Admin Service (`src/services/adminService.js`)**
   - Updated `getProducts()` to support parameters (page, limit, brand, category, search)
   - Added CRUD operations: `createProduct()`, `updateProduct()`, `deleteProduct()`
   - Added helper methods: `getProductCategories()`, `getProductBrands()`

3. **Products API (`src/api/products.api.ts`)**
   - Updated to use real axios client
   - Added all product-related endpoints matching backend

4. **Admin Products Page (`src/pages/admin2/pages/Products.tsx`)**
   - Integrated with real API calls
   - Added loading states and error handling
   - Updated filters to work with backend parameters
   - Added pagination support

### Backend Endpoints Used

- `GET /api/product` - Get all products
- `GET /api/product/filter` - Get filtered products (brand, category, pagination)
- `GET /api/product/categories` - Get product categories
- `GET /api/product/brands` - Get product brands
- `POST /api/product` - Create new product
- `PATCH /api/product/:id` - Update product
- `DELETE /api/product/:id` - Delete product

## 🧪 Testing Integration

### Test Page
Visit: http://localhost:5173/test-api-integration

This page will test all API endpoints and show results.

### Manual Testing
1. Go to Admin Dashboard: http://localhost:5173/admin
2. Navigate to Products section
3. Test filtering, pagination, and CRUD operations

## 🔍 Troubleshooting

### Backend not starting
```bash
# Check if port 3000 is in use
lsof -i :3000

# Kill process if needed
kill -9 <PID>
```

### Frontend not connecting to Backend
1. Check if Backend is running on port 3000
2. Verify CORS settings in `BE_webb/XDHTTT_Project_Backend/src/main.ts`
3. Check browser console for errors

### API Authentication Issues
1. Check if JWT token is stored in localStorage
2. Verify token format and expiration
3. Check Backend JWT configuration

## 📝 API Parameters

### Get Products with Filters
```javascript
const result = await adminService.getProducts({
  page: 1,           // Page number
  limit: 10,         // Items per page
  brand: 'Dell',     // Filter by brand
  category: 'Laptop', // Filter by category
  q: 'search term'   // Search query
});
```

### Response Format
```javascript
{
  success: true,
  data: {
    products: [...],           // Array of products
    pagination: {
      page: 1,
      limit: 10,
      total: 100,
      totalPages: 10
    }
  }
}
```

## 🎯 Next Steps

1. **Test all CRUD operations** in Admin Products page
2. **Verify authentication** works correctly
3. **Test filtering and pagination** functionality
4. **Add error handling** for edge cases
5. **Implement file upload** for product images

## 📞 Support

If you encounter any issues:
1. Check the logs: `tail -f backend.log` and `tail -f frontend.log`
2. Verify both services are running on correct ports
3. Check browser console for JavaScript errors
4. Verify API endpoints in Swagger UI
