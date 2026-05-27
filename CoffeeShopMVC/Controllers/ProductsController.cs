using CoffeeShopMVC.Models.Interfaces;
using Microsoft.AspNetCore.Mvc;

namespace CoffeeShopMVC.Controllers
{
    public class ProductsController : Controller
    {
        private IProductRepository productRepository;
        private IShoppingCartRepository shoppingCartRepository;
        public ProductsController(IProductRepository productRepository,
        IShoppingCartRepository shoppingCartRepository)
        {
            this.productRepository = productRepository;
            this.shoppingCartRepository = shoppingCartRepository;
        }

        public IActionResult Shop()
        {
            var cartItems = shoppingCartRepository.GetAllShoppingCartItems();

            HttpContext.Session.SetInt32("CartCount",
                cartItems.Sum(x => x.Qty));

            return View(productRepository.GetAllProducts());
        }
        public IActionResult Detail(int id)
        {
            var product = productRepository.GetProductDetail(id);

            if (product != null)
            {
                return View(product);
            }

            return NotFound();
        }
    }
}
