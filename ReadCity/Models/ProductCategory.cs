using System;
using System.Collections.Generic;

namespace ReadCity.ModelsNew;

public partial class ProductCategory
{
    public string? CategoryName { get; set; }

    public int IdCategory { get; set; }

    public virtual ICollection<Product> Products { get; set; } = new List<Product>();
}
