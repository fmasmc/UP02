using System;
using System.Collections.Generic;

namespace ReadCity.ModelsNew;

public partial class MeasurementUnit
{
    public string? Name { get; set; }

    public int IdUnit { get; set; }

    public virtual ICollection<Product> Products { get; set; } = new List<Product>();
}
