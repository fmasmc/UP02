using Microsoft.EntityFrameworkCore;
using ReadCity.Models;

namespace ReadCity.Repositories;

public class ProductRepository
{
    public List<Product> GetAll()
    {
        using var db = new Up021Context();

        return db.Products
            .AsNoTracking()
            .Include(product => product.CategoryNavigation)
            .Include(product => product.ManufacturerNavigation)
            .Include(product => product.SupplierNavigation)
            .Include(product => product.UnitNavigation)
            .OrderBy(product => product.IdProduct)
            .ToList();
    }

    public ProductDeletionResult Delete(int productId)
    {
        using var db = new Up021Context();

        var product = db.Products.FirstOrDefault(item => item.IdProduct == productId);
        if (product == null)
        {
            return new ProductDeletionResult(ProductDeletionStatus.NotFound);
        }

        if (db.OrderProducts.Any(item => item.ProductId == productId))
        {
            return new ProductDeletionResult(ProductDeletionStatus.InOrder);
        }

        db.Products.Remove(product);
        db.SaveChanges();

        return new ProductDeletionResult(ProductDeletionStatus.Deleted, product.Image);
    }
}

public enum ProductDeletionStatus
{
    Deleted,
    NotFound,
    InOrder
}

public sealed record ProductDeletionResult(ProductDeletionStatus Status, string? PictureName = null);
