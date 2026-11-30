using System;
using System.Collections.Generic;

namespace ReadCity.ModelsNew;

public partial class Manufacturer
{
    public string? Name { get; set; }

    public int IdManufacturer { get; set; }

    public virtual ICollection<Product> Products { get; set; } = new List<Product>();
}
