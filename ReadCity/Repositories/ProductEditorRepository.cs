using Microsoft.EntityFrameworkCore;
using ReadCity.ModelsNew;

namespace ReadCity.Repositories;

public class ProductEditorRepository
{
    public ProductEditorData GetEditorData(int? productId)
    {
        using var db = new Up02Context();

        var categories = db.ProductCategories
            .AsNoTracking()
            .OrderBy(category => category.CategoryName)
            .Select(category => new ProductLookupOption(category.IdCategory, category.CategoryName ?? string.Empty))
            .ToList();

        var manufacturers = db.Manufacturers
            .AsNoTracking()
            .OrderBy(manufacturer => manufacturer.Name)
            .Select(manufacturer => new ProductLookupOption(manufacturer.IdManufacturer, manufacturer.Name ?? string.Empty))
            .ToList();

        var suppliers = db.Suppliers
            .AsNoTracking()
            .OrderBy(supplier => supplier.Name)
            .Select(supplier => new ProductLookupOption(supplier.IdSupplier, supplier.Name ?? string.Empty))
            .ToList();

        var units = db.MeasurementUnits
            .AsNoTracking()
            .OrderBy(unit => unit.Name)
            .Select(unit => new ProductLookupOption(unit.IdUnit, unit.Name ?? string.Empty))
            .ToList();

        ProductEditValues? productValues = null;
        if (productId.HasValue)
        {
            var product = db.Products
                .AsNoTracking()
                .Include(item => item.IdSuppliers)
                .FirstOrDefault(item => item.IdProduct == productId.Value);

            if (product != null)
            {
                productValues = new ProductEditValues(
                    product.Article,
                    product.ProductName,
                    product.Description,
                    product.Price,
                    product.Stock,
                    product.Discount,
                    product.IdCategory,
                    product.IdManufacturer,
                    product.IdSuppliers.FirstOrDefault()?.IdSupplier,
                    product.IdMeasurementUnit,
                    product.PictureName);
            }
        }

        return new ProductEditorData(categories, manufacturers, suppliers, units, productValues);
    }

    public void Save(ProductSaveRequest request)
    {
        using var db = new Up02Context();

        Product product;
        if (request.ProductId.HasValue)
        {
            product = db.Products
                .Include(item => item.IdSuppliers)
                .FirstOrDefault(item => item.IdProduct == request.ProductId.Value)
                ?? throw new InvalidOperationException("Товар не найден.");
        }
        else
        {
            product = new Product();
            db.Products.Add(product);
        }

        var supplier = db.Suppliers.Find(request.SupplierId)
            ?? throw new InvalidOperationException("Поставщик не найден.");

        product.Article = request.Article;
        product.ProductName = request.ProductName;
        product.Description = request.Description;
        product.Price = request.Price;
        product.Stock = request.Stock;
        product.Discount = request.Discount;
        product.IdCategory = request.CategoryId;
        product.IdManufacturer = request.ManufacturerId;
        product.IdMeasurementUnit = request.MeasurementUnitId;
        product.PictureName = request.PictureName;
        product.IdSuppliers.Clear();
        product.IdSuppliers.Add(supplier);

        db.SaveChanges();
    }
}

public sealed record ProductLookupOption(int Id, string Name);

public sealed record ProductEditValues(
    string? Article,
    string? ProductName,
    string? Description,
    decimal? Price,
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
