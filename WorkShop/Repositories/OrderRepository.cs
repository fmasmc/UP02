using Microsoft.EntityFrameworkCore;
using ReadCity.Models;

namespace ReadCity.Repositories;

public class OrderRepository
{
    public List<OrderListItem> GetAll()
    {
        using var db = new Up021Context();

        return db.Orders
            .AsNoTracking()
            .Include(order => order.OrderStateNavigation)
            .Include(order => order.AdressNavigation)
                .ThenInclude(address => address!.IdStreetNavigation)
                .ThenInclude(street => street!.IdCityNavigation)
            .Include(order => order.OrderProducts)
                .ThenInclude(item => item.Product)
            .OrderBy(order => order.IdOrder)
            .AsEnumerable()
            .Select(order => new OrderListItem
            {
                Id = order.IdOrder,
                Code = order.ObtainingCode ?? order.IdOrder,
                StatusName = order.OrderStateNavigation?.Name ?? string.Empty,
                PickupPointAddress = FormatAddress(order.AdressNavigation),
                OrderDate = order.OrderDate,
                DeliveryDate = order.DeliveryDate,
                ArticlesText = string.Join(", ", order.OrderProducts
                    .Select(item => item.Product.Article)
                    .Where(article => !string.IsNullOrWhiteSpace(article)))
            })
            .ToList();
    }

    public bool Delete(int orderId)
    {
        using var db = new Up021Context();

        var order = db.Orders.Find(orderId);
        if (order == null)
        {
            return false;
        }

        var orderProducts = db.OrderProducts
            .Where(item => item.OrderId == orderId)
            .ToList();
        db.OrderProducts.RemoveRange(orderProducts);
        db.Orders.Remove(order);
        db.SaveChanges();

        return true;
    }

    private static string FormatAddress(Adress? address)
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
