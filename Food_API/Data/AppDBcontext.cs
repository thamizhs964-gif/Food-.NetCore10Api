using Food_API.Entities;
using Microsoft.EntityFrameworkCore;
using static Food_API.Entities.Food;

namespace Food_API.Data
{
    public class AppDbContext : DbContext
    {
        public AppDbContext(DbContextOptions<AppDbContext> options)
            : base(options){}

        public DbSet<FoodMaster> FoodMaster { get; set; }

        protected override void OnModelCreating(ModelBuilder modelBuilder)
        {
            base.OnModelCreating(modelBuilder);
        }
    }
}