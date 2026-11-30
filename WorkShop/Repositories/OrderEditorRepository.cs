using Microsoft.EntityFrameworkCore;
using ReadCity.Models;

namespace ReadCity.Repositories;

public class OrderEditorRepository
{
    public OrderEditorData GetEditorData(int? orderId)
    {
        using var db = new Up021Context();

        var statuses = db.OrderStatuses
            .AsNoTracking()
            .OrderBy(status => status.IdStatus)
            .Select(status => new OrderStatusOption(status.IdStatus, status.Name ?? string.Empty))
            .ToList();

        var pickupPoints = db.Adresses
            .AsNoTracking()
            .Include(address => address.IdStreetNavigation)
                .ThenInclude(street => street!.IdCityNavigation)
            .OrderBy(address => address.Id)
            .AsEnumerable()
            .Select(address => new PickupPointOption(address.Id, FormatAddress(address)))
            .ToList();

        var products = db.Products
            .AsNoTracking()
            .OrderBy(product => product.Article)
            .Select(product => new ProductOption(
                product.IdProduct,
                product.Article ?? string.Empty,
                product.Name ?? string.Empty))
            .ToList();

        OrderEditValues? orderValues = null;
        if (orderId.HasValue)
        {
            var order = db.Orders
                .AsNoTracking()
                .Include(item => item.OrderProducts)
                .FirstOrDefault(item => item.IdOrder == orderId.Value);

            if (order != null)
            {
                var firstProduct = order.OrderProducts.FirstOrDefault();
                orderValues = new OrderEditValues(
                    order.OrderState,
                    order.Adress,
                    order.OrderDate,
                    order.DeliveryDate,
                    firstProduct?.ProductId,
                    firstProduct?.AvaibleQuantity ?? 1);
            }
        }

        return new OrderEditorData(statuses, pickupPoints, products, orderValues);
    }

    public void Save(
        int? orderId,
        int? userId,
        int statusId,
        int pickupPointId,
        int productId,
        int quantity,
        DateOnly orderDate,
        DateOnly deliveryDate)
    {
        using var db = new Up021Context();
        using var transaction = db.Database.BeginTransaction();

        Order order;
        if (orderId.HasValue)
        {
            order = db.Orders
                .FirstOrDefault(item => item.IdOrder == orderId.Value)
                ?? throw new InvalidOperationException("Заказ не найден.");

            db.OrderProducts
                .Where(item => item.OrderId == order.IdOrder)
                .ExecuteDelete();

            order.OrderState = statusId;
            order.Adress = pickupPointId;
            order.OrderDate = orderDate;
            order.DeliveryDate = deliveryDate;
        }
        else
        {
            var lastObtainingCode = db.Orders.Max(item => item.ObtainingCode) ?? 900;

            order = new Order
            {
                ObtainingCode = lastObtainingCode + 1,
                User = userId,
                OrderState = statusId,
                Adress = pickupPointId,
                OrderDate = orderDate,
                DeliveryDate = deliveryDate
            };
            db.Orders.Add(order);
        }

        db.SaveChanges();
        db.OrderProducts.Add(new OrderProduct
        {
            OrderId = order.IdOrder,
            ProductId = productId,
            AvaibleQuantity = quantity
        });
        db.SaveChanges();
        transaction.Commit();
    }

    private static string FormatAddress(Adress address)
    {
        var parts = new[]
        {
            address.IdStreetNavigation?.IdCityNavigation?.Name,
            address.IdStreetNavigation?.StreetName,
            address.HomeNumber?.ToString()
        };

        return string.Join(", ", parts.Where(part => !string.IsNullOrWhiteSpace(part)));
    }
}

public sealed record OrderStatusOption(int Id, string Name);

public sealed record PickupPointOption(int Id, string FullAddress);

public sealed record ProductOption(int Id, string Article, string ProductName);

public sealed record OrderEditValues(
    int? StatusId,
    int? PickupPointId,
    DateOnly? OrderDate,
    DateOnly? DeliveryDate,
    int? ProductId,
    int Quantity);

public sealed record OrderEditorData(
    List<OrderStatusOption> Statuses,
    List<PickupPointOption> PickupPoints,
    List<ProductOption> Products,
    OrderEditValues? Order);
