using Microsoft.EntityFrameworkCore;
using ReadCity.ModelsNew;

namespace ReadCity.Repositories;

public class ProductRepository
{
    public List<Product> GetAll()
    {
        using var db = new Up02Context();

        return db.Products
            .AsNoTracking()
            .Include(product => product.IdCategoryNavigation)
            .Include(product => product.IdManufacturerNavigation)
            .Include(product => product.IdMeasurementUnitNavigation)
            .Include(product => product.IdSuppliers)
            .OrderBy(product => product.IdProduct)
            .ToList();
    }

    public ProductDeletionResult Delete(int productId)
    {
        using var db = new Up02Context();

        var product = db.Products.FirstOrDefault(item => item.IdProduct == productId);
        if (product == null)
        {
            return new ProductDeletionResult(ProductDeletionStatus.NotFound);
        }

        if (db.ProductsInOrders.Any(item => item.IdProduct == productId))
        {
            return new ProductDeletionResult(ProductDeletionStatus.InOrder);
        }

        using var transaction = db.Database.BeginTransaction();
        db.Set<Dictionary<string, object>>("SuppliersInProduct")
            .Where(link => EF.Property<int>(link, "IdProduct") == productId)
            .ExecuteDelete();

        db.Products.Remove(product);
        db.SaveChanges();
        transaction.Commit();

        return new ProductDeletionResult(ProductDeletionStatus.Deleted, product.PictureName);
    }
}

public enum ProductDeletionStatus
{
    Deleted,
    NotFound,
    InOrder
}

public sealed record ProductDeletionResult(ProductDeletionStatus Status, string? PictureName = null);
