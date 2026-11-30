using System;
using System.Collections.Generic;

namespace ReadCity.ModelsNew;

public partial class OrderStatus
{
    public string? Status { get; set; }

    public int IdStatus { get; set; }

    public virtual ICollection<Order> Orders { get; set; } = new List<Order>();
}
