using Microsoft.EntityFrameworkCore;
using ReadCity.Models;

namespace ReadCity.Repositories;

public class UserRepository
{
    public User? FindByCredentials(string login, string password)
    {
        using var db = new Up021Context();

        return db.Users
            .AsNoTracking()
            .Include(user => user.RoleNavigation)
            .FirstOrDefault(user => user.Login == login && user.Password == password);
    }
}
