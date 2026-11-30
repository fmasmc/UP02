using Microsoft.EntityFrameworkCore;
using ReadCity.Models;

namespace ReadCity.Repositories;

public class ProductEditorRepository
{
    public ProductEditorData GetEditorData(int? productId)
    {
        using var db = new Up021Context();

        var categories = db.Categories
            .AsNoTracking()
            .OrderBy(category => category.Name)
            .Select(category => new ProductLookupOption(category.IdCategory, category.Name ?? string.Empty))
            .ToList();

        var manufacturers = db.Manufacturers
            .AsNoTracking()
            .OrderBy(manufacturer => manufacturer.Name)
            .Select(manufacturer => new ProductLookupOption(manufacturer.IdSupplier, manufacturer.Name ?? string.Empty))
            .ToList();

        var suppliers = db.Suppliers
            .AsNoTracking()
            .OrderBy(supplier => supplier.Name)
            .Select(supplier => new ProductLookupOption(supplier.IdSupplier, supplier.Name ?? string.Empty))
            .ToList();

        var units = db.Units
            .AsNoTracking()
            .OrderBy(unit => unit.Name)
            .Select(unit => new ProductLookupOption(unit.IdUnit, unit.Name ?? string.Empty))
            .ToList();

        ProductEditValues? productValues = null;
        if (productId.HasValue)
        {
            var product = db.Products
                .AsNoTracking()
                .FirstOrDefault(item => item.IdProduct == productId.Value);

            if (product != null)
            {
                productValues = new ProductEditValues(
                    product.Article,
                    product.Name,
                    product.Description,
                    product.Price,
                    product.AvaibleQuantity,
                    product.Discount,
                    product.Category,
                    product.Manufacturer,
                    product.Supplier,
                    product.Unit,
                    product.Image);
            }
        }

        return new ProductEditorData(categories, manufacturers, suppliers, units, productValues);
    }

    public void Save(ProductSaveRequest request)
    {
        using var db = new Up021Context();

        Product product;
        if (request.ProductId.HasValue)
        {
            product = db.Products
                .FirstOrDefault(item => item.IdProduct == request.ProductId.Value)
                ?? throw new InvalidOperationException("Товар не найден.");
        }
        else
        {
            product = new Product();
            db.Products.Add(product);
        }

        product.Article = request.Article;
        product.Name = request.ProductName;
        product.Description = request.Description;
        product.Price = decimal.ToInt32(request.Price);
        product.AvaibleQuantity = request.Stock;
        product.Discount = request.Discount;
        product.Category = request.CategoryId;
        product.Manufacturer = request.ManufacturerId;
        product.Supplier = request.SupplierId;
        product.Unit = request.MeasurementUnitId;
        product.Image = request.PictureName;

        db.SaveChanges();
    }
}

public sealed record ProductLookupOption(int Id, string Name);

public sealed record ProductEditValues(
    string? Article,
    string? ProductName,
    string? Description,
    int? Price,
    int? Stock,
    int? Discount,
    int? CategoryId,
    int? ManufacturerId,
    int? SupplierId,
    int? MeasurementUnitId,
    string? PictureName);

public sealed record ProductEditorData(
    List<ProductLookupOption> Categories,
    List<ProductLookupOption> Manufacturers,
    List<ProductLookupOption> Suppliers,
    List<ProductLookupOption> Units,
    ProductEditValues? Product);

public sealed record ProductSaveRequest(
    int? ProductId,
    string Article,
    string ProductName,
    string? Description,
    decimal Price,
    int Stock,
    int Discount,
    int CategoryId,
    int ManufacturerId,
    int SupplierId,
    int MeasurementUnitId,
    string? PictureName);
