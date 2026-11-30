using System;
using System.Collections.Generic;

namespace ReadCity.Models;

public partial class Manufacturer
{
    public string? Name { get; set; }

    public int IdSupplier { get; set; }

    public virtual ICollection<Product> Products { get; set; } = new List<Product>();
}
