using System;
using System.Collections.Generic;

namespace ReadCity.ModelsNew;

public partial class OrdersPointAdress
{
    public int? PostIndex { get; set; }

    public int? IdStreet { get; set; }

    public int? HomeNumber { get; set; }

    public int IdPoint { get; set; }

    public virtual Street? IdStreetNavigation { get; set; }

    public virtual ICollection<Order> Orders { get; set; } = new List<Order>();
}
