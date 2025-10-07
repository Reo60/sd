<!DOCTYPE html>
<html lang="ar" dir="rtl">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>متجر تك بلس - أحدث الإلكترونيات</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <style>
        body {
            box-sizing: border-box;
        }
        
        .gradient-bg {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        }
        
        .product-card {
            transition: all 0.3s ease;
        }
        
        .product-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 20px 40px rgba(0,0,0,0.1);
        }
        
        .cart-badge {
            animation: pulse 2s infinite;
        }
        
        @keyframes pulse {
            0%, 100% { transform: scale(1); }
            50% { transform: scale(1.1); }
        }
        
        .hero-text {
            text-shadow: 2px 2px 4px rgba(0,0,0,0.3);
        }
    </style>
</head>
<body class="bg-gray-50 font-sans">
    <!-- Header -->
    <header class="bg-white shadow-lg sticky top-0 z-50">
        <div class="container mx-auto px-4 py-4">
            <div class="flex justify-between items-center">
                <div class="flex items-center space-x-4 space-x-reverse">
                    <div class="w-10 h-10 bg-gradient-to-r from-purple-600 to-blue-600 rounded-lg flex items-center justify-center">
                        <span class="text-white font-bold text-xl">T</span>
                    </div>
                    <h1 class="text-2xl font-bold text-gray-800">تك بلس</h1>
                </div>
                
                <nav class="hidden md:flex space-x-8 space-x-reverse">
                    <a href="#" class="text-gray-700 hover:text-purple-600 transition-colors">الرئيسية</a>
                    <a href="#categories" class="text-gray-700 hover:text-purple-600 transition-colors">الأقسام</a>
                    <a href="#products" class="text-gray-700 hover:text-purple-600 transition-colors">المنتجات</a>
                    <a href="#" class="text-gray-700 hover:text-purple-600 transition-colors">العروض</a>
                    <a href="#" class="text-gray-700 hover:text-purple-600 transition-colors">اتصل بنا</a>
                </nav>
                
                <div class="flex items-center space-x-4 space-x-reverse">
                    <button class="relative p-2 text-gray-700 hover:text-purple-600 transition-colors" onclick="toggleCart()">
                        <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M3 3h2l.4 2M7 13h10l4-8H5.4m0 0L7 13m0 0l-2.5 5M7 13l2.5 5m6-5v6a2 2 0 11-4 0v-6m4 0V9a2 2 0 10-4 0v4.01"></path>
                        </svg>
                        <span id="cart-count" class="absolute -top-2 -right-2 bg-red-500 text-white text-xs rounded-full w-5 h-5 flex items-center justify-center cart-badge">0</span>
                    </button>
                </div>
            </div>
        </div>
    </header>

    <!-- Hero Section -->
    <section class="gradient-bg text-white py-20">
        <div class="container mx-auto px-4 text-center">
            <h2 class="text-5xl font-bold mb-6 hero-text">أحدث التقنيات في متناول يدك</h2>
            <p class="text-xl mb-8 opacity-90">اكتشف مجموعة واسعة من الإلكترونيات والأجهزة الذكية بأفضل الأسعار</p>
            <button onclick="document.getElementById('products').scrollIntoView({behavior: 'smooth'})" class="bg-white text-purple-600 px-8 py-3 rounded-full font-semibold hover:bg-gray-100 transition-colors transform hover:scale-105">
                تسوق الآن
            </button>
        </div>
    </section>

    <!-- Categories Section -->
    <section id="categories" class="py-16 bg-white">
        <div class="container mx-auto px-4">
            <h3 class="text-3xl font-bold text-center mb-12 text-gray-800">تسوق حسب الأقسام</h3>
            
            <div class="grid grid-cols-2 md:grid-cols-3 lg:grid-cols-6 gap-6" id="categories-grid">
                <!-- Categories will be loaded here -->
            </div>
        </div>
    </section>

    <!-- Products Section -->
    <section id="products" class="py-16 bg-gray-50">
        <div class="container mx-auto px-4">
            <div class="flex justify-between items-center mb-8">
                <h3 class="text-3xl font-bold text-gray-800">منتجاتنا المميزة</h3>
                <div class="flex space-x-2 space-x-reverse">
                    <button onclick="filterProducts('all')" class="filter-btn active bg-purple-600 text-white px-4 py-2 rounded-lg hover:bg-purple-700 transition-colors">الكل</button>
                    <button onclick="filterProducts('phones')" class="filter-btn bg-gray-200 text-gray-700 px-4 py-2 rounded-lg hover:bg-gray-300 transition-colors">الهواتف</button>
                    <button onclick="filterProducts('laptops')" class="filter-btn bg-gray-200 text-gray-700 px-4 py-2 rounded-lg hover:bg-gray-300 transition-colors">اللابتوب</button>
                    <button onclick="filterProducts('accessories')" class="filter-btn bg-gray-200 text-gray-700 px-4 py-2 rounded-lg hover:bg-gray-300 transition-colors">الإكسسوارات</button>
                    <button onclick="filterProducts('gaming')" class="filter-btn bg-gray-200 text-gray-700 px-4 py-2 rounded-lg hover:bg-gray-300 transition-colors">الألعاب</button>
                </div>
            </div>
            
            <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 xl:grid-cols-4 gap-8" id="products-grid">
                <!-- Products will be loaded here -->
            </div>
        </div>
    </section>

    <!-- Cart Sidebar -->
    <div id="cart-sidebar" class="fixed top-0 right-0 h-full w-80 bg-white shadow-2xl transform translate-x-full transition-transform duration-300 z-50">
        <div class="p-6 border-b">
            <div class="flex justify-between items-center">
                <h3 class="text-xl font-bold">سلة التسوق</h3>
                <button onclick="toggleCart()" class="text-gray-500 hover:text-gray-700">
                    <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12"></path>
                    </svg>
                </button>
            </div>
        </div>
        
        <div id="cart-items" class="flex-1 overflow-y-auto p-6">
            <p class="text-gray-500 text-center">السلة فارغة</p>
        </div>
        
        <div class="border-t p-6">
            <div class="flex justify-between items-center mb-4">
                <span class="text-lg font-semibold">المجموع:</span>
                <span id="cart-total" class="text-xl font-bold text-purple-600">0 ر.س</span>
            </div>
            <button class="w-full bg-purple-600 text-white py-3 rounded-lg font-semibold hover:bg-purple-700 transition-colors" onclick="checkout()">
                إتمام الشراء
            </button>
        </div>
    </div>

    <!-- Cart Overlay -->
    <div id="cart-overlay" class="fixed inset-0 bg-black bg-opacity-50 z-40 hidden" onclick="toggleCart()"></div>

    <script>
        // Categories data
        const categories = [
            { id: 'phones', name: 'الهواتف الذكية', icon: '📱', count: 15 },
            { id: 'laptops', name: 'أجهزة الكمبيوتر', icon: '💻', count: 8 },
            { id: 'accessories', name: 'الإكسسوارات', icon: '🎧', count: 12 },
            { id: 'gaming', name: 'الألعاب', icon: '🎮', count: 6 },
            { id: 'cameras', name: 'الكاميرات', icon: '📷', count: 4 },
            { id: 'smart', name: 'الأجهزة الذكية', icon: '⌚', count: 10 }
        ];

        // Sample products data
        const products = [
            {
                id: 1,
                name: "آيفون 15 برو",
                price: 4999,
                image: "📱",
                description: "أحدث هاتف من آبل بتقنية متطورة",
                category: "phones"
            },
            {
                id: 2,
                name: "سامسونج جالاكسي S24",
                price: 3999,
                image: "📱",
                description: "هاتف ذكي بكاميرا احترافية",
                category: "phones"
            },
            {
                id: 3,
                name: "ماك بوك برو M3",
                price: 8999,
                image: "💻",
                description: "لابتوب قوي للمحترفين",
                category: "laptops"
            },
            {
                id: 4,
                name: "آيباد برو",
                price: 3499,
                image: "📱",
                description: "تابلت متطور للإبداع والعمل",
                category: "laptops"
            },
            {
                id: 5,
                name: "ساعة آبل الذكية",
                price: 1999,
                image: "⌚",
                description: "ساعة ذكية لتتبع الصحة واللياقة",
                category: "accessories"
            },
            {
                id: 6,
                name: "سماعات AirPods Pro",
                price: 999,
                image: "🎧",
                description: "سماعات لاسلكية بإلغاء الضوضاء",
                category: "accessories"
            },
            {
                id: 7,
                name: "كاميرا كانون EOS R5",
                price: 12999,
                image: "📷",
                description: "كاميرا احترافية عالية الدقة",
                category: "cameras"
            },
            {
                id: 8,
                name: "بلايستيشن 5",
                price: 2499,
                image: "🎮",
                description: "أحدث جهاز ألعاب من سوني",
                category: "gaming"
            },
            {
                id: 9,
                name: "هواوي P60 برو",
                price: 3599,
                image: "📱",
                description: "هاتف بكاميرا متطورة",
                category: "phones"
            },
            {
                id: 10,
                name: "ديل XPS 13",
                price: 5999,
                image: "💻",
                description: "لابتوب خفيف وقوي",
                category: "laptops"
            },
            {
                id: 11,
                name: "ماوس لوجيتك MX",
                price: 299,
                image: "🖱️",
                description: "ماوس لاسلكي احترافي",
                category: "accessories"
            },
            {
                id: 12,
                name: "Xbox Series X",
                price: 2299,
                image: "🎮",
                description: "جهاز ألعاب من مايكروسوفت",
                category: "gaming"
            }
        ];

        let cart = [];
        let currentFilter = 'all';

        // Load categories
        function loadCategories() {
            const grid = document.getElementById('categories-grid');
            grid.innerHTML = categories.map(category => `
                <div onclick="filterProducts('${category.id}')" class="category-card bg-gradient-to-br from-purple-500 to-blue-600 text-white rounded-xl p-6 text-center cursor-pointer transform hover:scale-105 transition-all duration-300 hover:shadow-lg">
                    <div class="text-4xl mb-3">${category.icon}</div>
                    <h4 class="font-semibold mb-1">${category.name}</h4>
                    <p class="text-sm opacity-80">${category.count} منتج</p>
                </div>
            `).join('');
        }

        // Load products
        function loadProducts(filter = 'all') {
            const grid = document.getElementById('products-grid');
            const filteredProducts = filter === 'all' ? products : products.filter(product => product.category === filter);
            
            grid.innerHTML = filteredProducts.map(product => `
                <div class="product-card bg-white rounded-xl shadow-md overflow-hidden">
                    <div class="p-6 text-center">
                        <div class="text-6xl mb-4">${product.image}</div>
                        <h4 class="text-lg font-semibold mb-2 text-gray-800">${product.name}</h4>
                        <p class="text-gray-600 text-sm mb-4">${product.description}</p>
                        <div class="text-2xl font-bold text-purple-600 mb-4">${product.price} ر.س</div>
                        <button onclick="addToCart(${product.id})" class="w-full bg-purple-600 text-white py-2 px-4 rounded-lg hover:bg-purple-700 transition-colors transform hover:scale-105">
                            إضافة للسلة
                        </button>
                    </div>
                </div>
            `).join('');
        }

        // Filter products
        function filterProducts(category) {
            currentFilter = category;
            loadProducts(category);
            
            // Update filter buttons
            document.querySelectorAll('.filter-btn').forEach(btn => {
                btn.classList.remove('active', 'bg-purple-600', 'text-white');
                btn.classList.add('bg-gray-200', 'text-gray-700');
            });
            
            event.target.classList.remove('bg-gray-200', 'text-gray-700');
            event.target.classList.add('active', 'bg-purple-600', 'text-white');
            
            // Scroll to products section
            document.getElementById('products').scrollIntoView({behavior: 'smooth'});
        }

        // Add to cart
        function addToCart(productId) {
            const product = products.find(p => p.id === productId);
            const existingItem = cart.find(item => item.id === productId);
            
            if (existingItem) {
                existingItem.quantity += 1;
            } else {
                cart.push({...product, quantity: 1});
            }
            
            updateCartUI();
            showNotification('تم إضافة المنتج للسلة!');
        }

        // Remove from cart
        function removeFromCart(productId) {
            cart = cart.filter(item => item.id !== productId);
            updateCartUI();
        }

        // Update quantity
        function updateQuantity(productId, change) {
            const item = cart.find(item => item.id === productId);
            if (item) {
                item.quantity += change;
                if (item.quantity <= 0) {
                    removeFromCart(productId);
                } else {
                    updateCartUI();
                }
            }
        }

        // Update cart UI
        function updateCartUI() {
            const cartCount = document.getElementById('cart-count');
            const cartItems = document.getElementById('cart-items');
            const cartTotal = document.getElementById('cart-total');
            
            const totalItems = cart.reduce((sum, item) => sum + item.quantity, 0);
            const totalPrice = cart.reduce((sum, item) => sum + (item.price * item.quantity), 0);
            
            cartCount.textContent = totalItems;
            cartTotal.textContent = `${totalPrice} ر.س`;
            
            if (cart.length === 0) {
                cartItems.innerHTML = '<p class="text-gray-500 text-center">السلة فارغة</p>';
            } else {
                cartItems.innerHTML = cart.map(item => `
                    <div class="flex items-center justify-between mb-4 p-3 bg-gray-50 rounded-lg">
                        <div class="flex items-center">
                            <span class="text-2xl ml-3">${item.image}</span>
                            <div>
                                <h5 class="font-semibold text-sm">${item.name}</h5>
                                <p class="text-purple-600 font-bold">${item.price} ر.س</p>
                            </div>
                        </div>
                        <div class="flex items-center">
                            <button onclick="updateQuantity(${item.id}, -1)" class="bg-gray-200 text-gray-700 w-8 h-8 rounded-full hover:bg-gray-300">-</button>
                            <span class="mx-2 font-semibold">${item.quantity}</span>
                            <button onclick="updateQuantity(${item.id}, 1)" class="bg-gray-200 text-gray-700 w-8 h-8 rounded-full hover:bg-gray-300">+</button>
                            <button onclick="removeFromCart(${item.id})" class="mr-2 text-red-500 hover:text-red-700">
                                <svg class="w-4 h-4" fill="currentColor" viewBox="0 0 20 20">
                                    <path fill-rule="evenodd" d="M4.293 4.293a1 1 0 011.414 0L10 8.586l4.293-4.293a1 1 0 111.414 1.414L11.414 10l4.293 4.293a1 1 0 01-1.414 1.414L10 11.414l-4.293 4.293a1 1 0 01-1.414-1.414L8.586 10 4.293 5.707a1 1 0 010-1.414z" clip-rule="evenodd"></path>
                                </svg>
                            </button>
                        </div>
                    </div>
                `).join('');
            }
        }

        // Toggle cart
        function toggleCart() {
            const sidebar = document.getElementById('cart-sidebar');
            const overlay = document.getElementById('cart-overlay');
            
            if (sidebar.classList.contains('translate-x-full')) {
                sidebar.classList.remove('translate-x-full');
                overlay.classList.remove('hidden');
            } else {
                sidebar.classList.add('translate-x-full');
                overlay.classList.add('hidden');
            }
        }

        // Checkout
        function checkout() {
            if (cart.length === 0) {
                showNotification('السلة فارغة!');
                return;
            }
            
            const total = cart.reduce((sum, item) => sum + (item.price * item.quantity), 0);
            showNotification(`شكراً لك! تم تأكيد طلبك بقيمة ${total} ر.س`);
            cart = [];
            updateCartUI();
            toggleCart();
        }

        // Show notification
        function showNotification(message) {
            const notification = document.createElement('div');
            notification.className = 'fixed top-20 right-4 bg-green-500 text-white px-6 py-3 rounded-lg shadow-lg z-50 transform translate-x-full transition-transform duration-300';
            notification.textContent = message;
            document.body.appendChild(notification);
            
            setTimeout(() => {
                notification.classList.remove('translate-x-full');
            }, 100);
            
            setTimeout(() => {
                notification.classList.add('translate-x-full');
                setTimeout(() => {
                    document.body.removeChild(notification);
                }, 300);
            }, 3000);
        }

        // Initialize
        document.addEventListener('DOMContentLoaded', function() {
            loadCategories();
            loadProducts();
        });
    </script>
<script>(function(){function c(){var b=a.contentDocument||a.contentWindow.document;if(b){var d=b.createElement('script');d.innerHTML="window.__CF$cv$params={r:'98accea746a297e8',t:'MTc1OTgzMzkwOC4wMDAwMDA='};var a=document.createElement('script');a.nonce='';a.src='/cdn-cgi/challenge-platform/scripts/jsd/main.js';document.getElementsByTagName('head')[0].appendChild(a);";b.getElementsByTagName('head')[0].appendChild(d)}}if(document.body){var a=document.createElement('iframe');a.height=1;a.width=1;a.style.position='absolute';a.style.top=0;a.style.left=0;a.style.border='none';a.style.visibility='hidden';document.body.appendChild(a);if('loading'!==document.readyState)c();else if(window.addEventListener)document.addEventListener('DOMContentLoaded',c);else{var e=document.onreadystatechange||function(){};document.onreadystatechange=function(b){e(b);'loading'!==document.readyState&&(document.onreadystatechange=e,c())}}}})();</script></body>
</html>
