using CoffeeShopMVC.Models;
using CoffeeShopMVC.Models.Interfaces;
using Microsoft.AspNetCore.Mvc;
using System.Diagnostics;

namespace CoffeeShopMVC.Controllers
{
    public class HomeController : Controller
    {
        private readonly ILogger<HomeController> _logger;
        private IProductRepository productRepository;
        private IShoppingCartRepository shoppingCartRepository;
        public HomeController(ILogger<HomeController> logger,
        IProductRepository productRepository,
        IShoppingCartRepository shoppingCartRepository)
        {
            _logger = logger;
            this.productRepository = productRepository;
            this.shoppingCartRepository = shoppingCartRepository;
        }

        public IActionResult Index()
        {
            var items = shoppingCartRepository.GetAllShoppingCartItems();
            HttpContext.Session.SetInt32("CartCount", items.Sum(x => x.Qty));

            return View(productRepository.GetTrendingProducts());
        }

        public IActionResult Privacy()
        {
            return View();
        }

        public IActionResult Contact()
        {
            return View();
        }

        [ResponseCache(Duration = 0, Location = ResponseCacheLocation.None, NoStore = true)]
        public IActionResult Error()
        {
            return View(new ErrorViewModel { RequestId = Activity.Current?.Id ?? HttpContext.TraceIdentifier });
        }
    }
}
