namespace CoffeeShopMVC.Models.Interfaces
{
    public interface IOrderRepository
    {
        void PlaceOrder(Order order);

        List<Order> GetOrdersByUserId(string userId);
    }
}