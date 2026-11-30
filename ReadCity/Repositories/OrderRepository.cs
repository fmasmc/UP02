using Microsoft.EntityFrameworkCore;
using ReadCity.ModelsNew;

namespace ReadCity.Repositories;

public class OrderRepository
{
    public List<OrderListItem> GetAll()
    {
        using var db = new Up02Context();

        return db.Orders
            .AsNoTracking()
            .Include(order => order.IdStatusNavigation)
            .Include(order => order.IdOrderPointAdressNavigation)
                .ThenInclude(address => address!.IdStreetNavigation)
                .ThenInclude(street => street!.IdCityNavigation)
            .Include(order => order.ProductsInOrders)
                .ThenInclude(item => item.IdProductNavigation)
            .OrderBy(order => order.IdOrder)
            .AsEnumerable()
            .Select(order => new OrderListItem
            {
                Id = order.IdOrder,
                Code = order.RetrievalCode ?? order.IdOrder,
                StatusName = order.IdStatusNavigation?.Status ?? string.Empty,
                PickupPointAddress = FormatAddress(order.IdOrderPointAdressNavigation),
                OrderDate = order.OrderDate,
                DeliveryDate = order.OrderDeliveryDate,
                ArticlesText = string.Join(", ", order.ProductsInOrders
                    .Select(item => item.IdProductNavigation.Article)
                    .Where(article => !string.IsNullOrWhiteSpace(article)))
            })
            .ToList();
    }

    public bool Delete(int orderId)
    {
        using var db = new Up02Context();

        var order = db.Orders.Find(orderId);
        if (order == null)
        {
            return false;
        }

        var productsInOrder = db.ProductsInOrders
            .Where(item => item.IdOrder == orderId)
            .ToList();
        db.ProductsInOrders.RemoveRange(productsInOrder);
        db.Orders.Remove(order);
        db.SaveChanges();

        return true;
    }

    private static string FormatAddress(OrdersPointAdress? address)
    {
        if (address == null)
        {
            return string.Empty;
        }

        var parts = new[]
        {
            address.IdStreetNavigation?.IdCityNavigation?.Name,
            address.IdStreetNavigation?.StreetName,
            address.HomeNumber?.ToString()
        };

        return string.Join(", ", parts.Where(part => !string.IsNullOrWhiteSpace(part)));
    }
}

public sealed class OrderListItem
{
    public int Id { get; init; }
    public int Code { get; init; }
    public string StatusName { get; init; } = string.Empty;
    public string PickupPointAddress { get; init; } = string.Empty;
    public DateOnly? OrderDate { get; init; }
    public DateOnly? DeliveryDate { get; init; }
    public string ArticlesText { get; init; } = string.Empty;
}
