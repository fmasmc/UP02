using System;
using System.Collections.Generic;

namespace ReadCity.Models;

public partial class Product
{
    public string? Article { get; set; }

    public string? Name { get; set; }

    public int? Unit { get; set; }

    public int? Price { get; set; }

    public int? Supplier { get; set; }

    public int? Manufacturer { get; set; }

    public int? Category { get; set; }

    public int? Discount { get; set; }

    public int? AvaibleQuantity { get; set; }

    public string? Description { get; set; }

    public string? Image { get; set; }

    public int IdProduct { get; set; }

    public virtual Category? CategoryNavigation { get; set; }

    public virtual Manufacturer? ManufacturerNavigation { get; set; }

    public virtual ICollection<OrderProduct> OrderProducts { get; set; } = new List<OrderProduct>();

    public virtual Supplier? SupplierNavigation { get; set; }

    public virtual Unit? UnitNavigation { get; set; }
}
