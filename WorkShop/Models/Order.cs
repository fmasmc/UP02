using System;
using System.Collections.Generic;

namespace ReadCity.Models;

public partial class Order
{
    public string? Article { get; set; }

    public DateOnly? OrderDate { get; set; }

    public DateOnly? DeliveryDate { get; set; }

    public int? Adress { get; set; }

    public int? User { get; set; }

    public int? ObtainingCode { get; set; }

    public int? OrderState { get; set; }

    public int IdOrder { get; set; }

    public virtual Adress? AdressNavigation { get; set; }

    public virtual ICollection<OrderProduct> OrderProducts { get; set; } = new List<OrderProduct>();

    public virtual OrderStatus? OrderStateNavigation { get; set; }

    public virtual User? UserNavigation { get; set; }
}
