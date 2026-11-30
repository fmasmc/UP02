using Microsoft.EntityFrameworkCore;
using ReadCity.ModelsNew;

namespace ReadCity.Repositories;

public class OrderEditorRepository
{
    public OrderEditorData GetEditorData(int? orderId)
    {
        using var db = new Up02Context();

        var statuses = db.OrderStatuses
            .AsNoTracking()
            .OrderBy(status => status.IdStatus)
            .Select(status => new OrderStatusOption(status.IdStatus, status.Status ?? string.Empty))
            .ToList();

        var pickupPoints = db.OrdersPointAdresses
            .AsNoTracking()
            .Include(point => point.IdStreetNavigation)
                .ThenInclude(street => street!.IdCityNavigation)
            .OrderBy(point => point.IdPoint)
            .AsEnumerable()
            .Select(point => new PickupPointOption(
                point.IdPoint,
                FormatAddress(point)))
            .ToList();

        var products = db.Products
            .AsNoTracking()
            .OrderBy(product => product.Article)
            .Select(product => new ProductOption(
                product.IdProduct,
                product.Article ?? string.Empty,
                product.ProductName ?? string.Empty))
            .ToList();

        OrderEditValues? orderValues = null;
        if (orderId.HasValue)
        {
            var order = db.Orders
                .AsNoTracking()
                .Include(item => item.ProductsInOrders)
                .FirstOrDefault(item => item.IdOrder == orderId.Value);

            if (order != null)
            {
                var firstProduct = order.ProductsInOrders.FirstOrDefault();
                orderValues = new OrderEditValues(
                    order.IdStatus,
                    order.IdOrderPointAdress,
                    order.OrderDate,
                    order.OrderDeliveryDate,
                    firstProduct?.IdProduct,
                    firstProduct?.Count ?? 1);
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
        using var db = new Up02Context();

        Order order;
        if (orderId.HasValue)
        {
            order = db.Orders
                .Include(item => item.ProductsInOrders)
                .FirstOrDefault(item => item.IdOrder == orderId.Value)
                ?? throw new InvalidOperationException("Заказ не найден.");

            db.ProductsInOrders.RemoveRange(order.ProductsInOrders);
            order.IdStatus = statusId;
            order.IdOrderPointAdress = pickupPointId;
            order.OrderDate = orderDate;
            order.OrderDeliveryDate = deliveryDate;
            order.ProductsInOrders.Add(new ProductsInOrder
            {
                IdProduct = productId,
                Count = quantity
            });
        }
        else
        {
            var lastRetrievalCode = db.Orders.Max(item => item.RetrievalCode) ?? 900;

            order = new Order
            {
                RetrievalCode = lastRetrievalCode + 1,
                IdUser = userId,
                IdStatus = statusId,
                IdOrderPointAdress = pickupPointId,
                OrderDate = orderDate,
                OrderDeliveryDate = deliveryDate
            };
            order.ProductsInOrders.Add(new ProductsInOrder
            {
                IdProduct = productId,
                Count = quantity
            });
            db.Orders.Add(order);
        }

        db.SaveChanges();
    }

    private static string FormatAddress(OrdersPointAdress point)
    {
        var parts = new[]
        {
            point.IdStreetNavigation?.IdCityNavigation?.Name,
            point.IdStreetNavigation?.StreetName,
            point.HomeNumber?.ToString()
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
