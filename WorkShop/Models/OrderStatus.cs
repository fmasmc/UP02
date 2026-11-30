using System;
using System.Collections.Generic;

namespace ReadCity.Models;

public partial class OrderStatus
{
    public string? Name { get; set; }

    public int IdStatus { get; set; }

    public virtual ICollection<Order> Orders { get; set; } = new List<Order>();
}
