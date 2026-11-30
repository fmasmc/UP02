using System;
using System.Collections.Generic;

namespace ReadCity.ModelsNew;

public partial class Product
{
    public string? Article { get; set; }

    public string? ProductName { get; set; }

    public int? IdMeasurementUnit { get; set; }

    public decimal? Price { get; set; }

    public int? IdManufacturer { get; set; }

    public int? IdCategory { get; set; }

    public int? Discount { get; set; }

    public int? Stock { get; set; }

    public string? Description { get; set; }

    public string? PictureName { get; set; }

    public int IdProduct { get; set; }

    public virtual ProductCategory? IdCategoryNavigation { get; set; }

    public virtual Manufacturer? IdManufacturerNavigation { get; set; }

    public virtual MeasurementUnit? IdMeasurementUnitNavigation { get; set; }

    public virtual ICollection<ProductsInOrder> ProductsInOrders { get; set; } = new List<ProductsInOrder>();

    public virtual ICollection<Supplier> IdSuppliers { get; set; } = new List<Supplier>();
}
