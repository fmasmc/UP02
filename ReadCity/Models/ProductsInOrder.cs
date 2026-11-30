using System;
using System.Collections.Generic;

namespace ReadCity.ModelsNew;

public partial class ProductsInOrder
{
    public int IdOrder { get; set; }

    public int IdProduct { get; set; }

    public int? Count { get; set; }

    public virtual Order IdOrderNavigation { get; set; } = null!;

    public virtual Product IdProductNavigation { get; set; } = null!;
}
