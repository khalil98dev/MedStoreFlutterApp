import 'package:flutter/material.dart';
import 'package:medstore_app/domain/entities/cart_item.dart';
import '../../presentation/controllers/product_controller.dart';
import '../../presentation/controllers/cart_controller.dart';

class ProductsScreen extends StatefulWidget {
  final CartController cartController;

  const ProductsScreen({Key? key, required this.cartController})
      : super(key: key);

  @override
  State<ProductsScreen> createState() => _ProductsScreenState();
}

class _ProductsScreenState extends State<ProductsScreen>
    with TickerProviderStateMixin {
  final ProductController _productController = ProductController();
  late AnimationController _staggerController;

  @override
  void initState() {
    super.initState();
    _staggerController = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    );
    _productController.loadProducts();
    _productController.addListener(_onProductsLoaded);
  }

  void _onProductsLoaded() {
    if (!_productController.isLoading &&
        _productController.products.isNotEmpty) {
      _staggerController.forward();
    }
  }

  @override
  void dispose() {
    _productController.removeListener(_onProductsLoaded);
    _productController.dispose();
    _staggerController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _productController,
      builder: (context, child) {
        if (_productController.isLoading) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                TweenAnimationBuilder<double>(
                  tween: Tween(begin: 0.0, end: 1.0),
                  duration: const Duration(seconds: 1),
                  builder: (context, value, child) {
                    return CircularProgressIndicator(
                      value: null,
                      color: const Color(0xFFEC407A),
                      strokeWidth: 3,
                    );
                  },
                ),
                const SizedBox(height: 16),
                const Text(
                  'Loading lessons...',
                  style: TextStyle(color: Colors.grey, fontSize: 14),
                ),
              ],
            ),
          );
        }

        return GridView.builder(
          padding: const EdgeInsets.all(16),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 0.58,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
          ),
          itemCount: _productController.products.length,
          itemBuilder: (context, index) {
            final product = _productController.products[index];
            final delay = index * 0.1;

            return AnimatedBuilder(
              animation: _staggerController,
              builder: (context, child) {
                final animationValue = Curves.easeOut.transform(
                  (((_staggerController.value - delay).clamp(0.0, 1.0)) /
                          (1.0 - delay))
                      .clamp(0.0, 1.0),
                );

                return Opacity(
                  opacity: animationValue,
                  child: Transform.translate(
                    offset: Offset(0, 30 * (1 - animationValue)),
                    child: child,
                  ),
                );
              },
              child: _ProductCard(
                product: product,
                cartController: widget.cartController,
              ),
            );
          },
        );
      },
    );
  }
}

class _ProductCard extends StatefulWidget {
  final dynamic product;
  final CartController cartController;

  const _ProductCard({required this.product, required this.cartController});

  @override
  State<_ProductCard> createState() => _ProductCardState();
}

class _ProductCardState extends State<_ProductCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _scaleController;
  late Animation<double> _scaleAnimation;
  bool _isPressed = false;
  int _quantity = 0;

  @override
  void initState() {
    super.initState();
    _scaleController = AnimationController(
      duration: const Duration(milliseconds: 150),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.95).animate(
      CurvedAnimation(parent: _scaleController, curve: Curves.easeInOut),
    );
    _updateQuantity();
    widget.cartController.addListener(_updateQuantity);
  }

  void _updateQuantity() {
    final itemInCart = widget.cartController.items.firstWhere(
      (item) => item.product.id == widget.product.id,
      orElse: () => CartItem(product: widget.product, quantity: 0),
    );
    if (mounted) {
      setState(() {
        _quantity = itemInCart.quantity;
      });
    }
  }

  @override
  void dispose() {
    widget.cartController.removeListener(_updateQuantity);
    _scaleController.dispose();
    super.dispose();
  }

  void _incrementQuantity() {
    if (!widget.product.isAvailable) return;

    widget.cartController.addToCart(widget.product);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.check_circle, color: Colors.white),
            const SizedBox(width: 12),
            Expanded(child: Text('${widget.product.name} added to cart')),
          ],
        ),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        backgroundColor: const Color(0xFFEC407A),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  void _decrementQuantity() {
    if (_quantity > 0) {
      widget.cartController.removeFromCart(widget.product);
    }
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: _scaleAnimation,
      child: Card(
        elevation: _isPressed ? 2 : 4,
        shadowColor: const Color(0xFFEC407A).withOpacity(0.2),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTapDown: (_) {
            setState(() => _isPressed = true);
            _scaleController.forward();
          },
          onTapUp: (_) {
            setState(() => _isPressed = false);
            _scaleController.reverse();
          },
          onTapCancel: () {
            setState(() => _isPressed = false);
            _scaleController.reverse();
          },
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                flex: 2,
                child: Stack(
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: widget.product.isAvailable
                              ? [
                                  Colors.pink.shade50,
                                  Colors.pink.shade100.withOpacity(0.3),
                                ]
                              : [
                                  Colors.grey.shade200,
                                  Colors.grey.shade300.withOpacity(0.3),
                                ],
                        ),
                        borderRadius: const BorderRadius.vertical(
                          top: Radius.circular(20),
                        ),
                      ),
                      child: Center(
                        child: Hero(
                          tag: 'product_${widget.product.id}',
                          child: Text(
                            widget.product.image,
                            style: TextStyle(
                              fontSize: 48,
                              color: widget.product.isAvailable
                                  ? null
                                  : Colors.grey,
                            ),
                          ),
                        ),
                      ),
                    ),
                    if (!widget.product.isAvailable)
                      Positioned(
                        top: 8,
                        right: 8,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.red.shade400,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Text(
                            'Not Available',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              Expanded(
                flex: 3,
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.product.name,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 13,
                          height: 1.2,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'By ${widget.product.teacher}',
                        style: TextStyle(
                          fontSize: 10,
                          color: Colors.grey.shade600,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'Year: ${widget.product.year}',
                        style: TextStyle(
                          fontSize: 10,
                          color: Colors.grey.shade600,
                        ),
                      ),
                      const Spacer(),
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              '\$${widget.product.price}',
                              style: TextStyle(
                                color: widget.product.isAvailable
                                    ? const Color(0xFFEC407A)
                                    : Colors.grey,
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          if (_quantity == 0)
                            Container(
                              decoration: BoxDecoration(
                                gradient: widget.product.isAvailable
                                    ? const LinearGradient(
                                        colors: [
                                          Color(0xFFEC407A),
                                          Color(0xFFD81B60),
                                        ],
                                      )
                                    : LinearGradient(
                                        colors: [
                                          Colors.grey.shade400,
                                          Colors.grey.shade500,
                                        ],
                                      ),
                                borderRadius: BorderRadius.circular(12),
                                boxShadow: widget.product.isAvailable
                                    ? [
                                        BoxShadow(
                                          color: const Color(
                                            0xFFEC407A,
                                          ).withOpacity(0.3),
                                          blurRadius: 8,
                                          offset: const Offset(0, 4),
                                        ),
                                      ]
                                    : [],
                              ),
                              child: Material(
                                color: Colors.transparent,
                                child: InkWell(
                                  borderRadius: BorderRadius.circular(12),
                                  onTap: widget.product.isAvailable
                                      ? _incrementQuantity
                                      : null,
                                  child: const Padding(
                                    padding: EdgeInsets.all(8),
                                    child: Icon(
                                      Icons.add_shopping_cart,
                                      color: Colors.white,
                                      size: 18,
                                    ),
                                  ),
                                ),
                              ),
                            )
                          else
                            Container(
                              decoration: BoxDecoration(
                                color: Colors.white,
                                border: Border.all(
                                  color: const Color(0xFFEC407A),
                                  width: 1.5,
                                ),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  InkWell(
                                    onTap: _decrementQuantity,
                                    borderRadius: const BorderRadius.only(
                                      topLeft: Radius.circular(12),
                                      bottomLeft: Radius.circular(12),
                                    ),
                                    child: const Padding(
                                      padding: EdgeInsets.symmetric(
                                        horizontal: 8,
                                        vertical: 6,
                                      ),
                                      child: Icon(
                                        Icons.remove,
                                        size: 16,
                                        color: Color(0xFFEC407A),
                                      ),
                                    ),
                                  ),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 8,
                                    ),
                                    child: Text(
                                      '$_quantity',
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 14,
                                        color: Color(0xFFEC407A),
                                      ),
                                    ),
                                  ),
                                  InkWell(
                                    onTap: _incrementQuantity,
                                    borderRadius: const BorderRadius.only(
                                      topRight: Radius.circular(12),
                                      bottomRight: Radius.circular(12),
                                    ),
                                    child: const Padding(
                                      padding: EdgeInsets.symmetric(
                                        horizontal: 8,
                                        vertical: 6,
                                      ),
                                      child: Icon(
                                        Icons.add,
                                        size: 16,
                                        color: Color(0xFFEC407A),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
