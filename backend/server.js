const express = require('express');
const cors = require('cors');

const app = express();
const PORT = 3000;

// Middleware
app.use(cors());
app.use(express.json());

// Dummy data
let users = [];
let orders = [];

// Routes
app.get('/', (req, res) => {
  res.json({ message: 'Shop Backend API is running!' });
});

// Auth routes
app.post('/auth/login', (req, res) => {
  const { email, password } = req.body;

  // Dummy login logic
  if (email === 'test@example.com' && password === 'password') {
    const user = { id: '1', email, name: 'Test User' };
    const token = 'dummy-jwt-token';
    res.json({ success: true, user, token });
  } else {
    res.status(401).json({ success: false, message: 'Email atau password salah' });
  }
});

app.post('/auth/register', (req, res) => {
  const { name, email, phone, password } = req.body;

  // Check if user exists
  const existingUser = users.find(u => u.email === email);
  if (existingUser) {
    return res.status(400).json({ success: false, message: 'Email sudah terdaftar' });
  }

  // Create new user
  const newUser = {
    id: Date.now().toString(),
    name,
    email,
    phone,
    password
  };
  users.push(newUser);

  const token = 'dummy-jwt-token';
  res.json({
    success: true,
    user: { id: newUser.id, name: newUser.name, email: newUser.email },
    token
  });
});

// Order routes
app.get('/order-status/:orderId', (req, res) => {
  const { orderId } = req.params;
  // Dummy order status
  res.json({
    orderId,
    status: 'confirmed',
    estimatedDelivery: new Date(Date.now() + 5 * 24 * 60 * 60 * 1000).toISOString()
  });
});

// COD order routes
app.post('/cod-order', (req, res) => {
  const { items, address, total } = req.body;
  const orderId = `COD-${Date.now()}`;
  orders.push({ id: orderId, items, address, total, status: 'awaiting_shipment' });
  res.json({ orderId, status: 'awaiting_shipment' });
});

app.get('/cod-order/:orderId', (req, res) => {
  const { orderId } = req.params;
  const order = orders.find(o => o.id === orderId);
  if (order) {
    res.json(order);
  } else {
    res.status(404).json({ message: 'Order not found' });
  }
});

// User routes
app.get('/api/user/me', (req, res) => {
  // Dummy user data
  res.json({
    user: {
      id: '1',
      name: 'Test User',
      email: 'test@example.com'
    }
  });
});

app.listen(PORT, () => {
  console.log(`Server running on http://localhost:${PORT}`);
});
