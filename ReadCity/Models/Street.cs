using System;
using System.Collections.Generic;

namespace ReadCity.ModelsNew;

public partial class Street
{
    public int? IdCity { get; set; }

    public string? StreetName { get; set; }

    public int IdStreet { get; set; }

    public virtual Citye? IdCityNavigation { get; set; }

    public virtual ICollection<OrdersPointAdress> OrdersPointAdresses { get; set; } = new List<OrdersPointAdress>();
}
