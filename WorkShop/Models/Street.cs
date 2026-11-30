using System;
using System.Collections.Generic;

namespace ReadCity.Models;

public partial class Street
{
    public string? StreetName { get; set; }

    public int? IdCity { get; set; }

    public int IdStreet { get; set; }

    public virtual ICollection<Adress> Adresses { get; set; } = new List<Adress>();

    public virtual City? IdCityNavigation { get; set; }
}
