using System;
using System.Collections.Generic;

namespace ReadCity.ModelsNew;

public partial class Supplier
{
    public string? Name { get; set; }

    public int IdSupplier { get; set; }

    public virtual ICollection<Product> IdProducts { get; set; } = new List<Product>();
}
