using Food_API.Contracts;
using Food_API.Data;
using Food_API.DTO;
using Food_API.Entities;
using Microsoft.Data.SqlClient;
using Microsoft.EntityFrameworkCore;
using System.Data;
using static Food_API.Entities.Food;

namespace Food_API.Repositories
{
    public class FoodRepositories : IFoodRepository
    {
        private readonly AppDbContext _dbContext;

        public FoodRepositories(AppDbContext dbContext)
        {
            _dbContext = dbContext;
        }

        public async Task<int> AddAsync(FoodMaster food)
        {
            var result = await _dbContext.Database.ExecuteSqlRawAsync(
                @"EXEC sp_FoodMaster_Insert
                    @FoodCode,
                    @FoodName,
                    @Category,
                    @Description,
                    @Price,
                    @Quantity,
                    @UOM,
                    @IsAvailable,
                    @IsActive",
                new SqlParameter("@FoodCode", food.FoodCode),
                new SqlParameter("@FoodName", food.FoodName),
                new SqlParameter("@Category", food.Category),
                new SqlParameter("@Description", (object?)food.Description ?? DBNull.Value),
                new SqlParameter("@Price", food.Price),
                new SqlParameter("@Quantity", food.Quantity),
                new SqlParameter("@UOM", food.UOM),
                new SqlParameter("@IsAvailable", food.IsAvailable),
                new SqlParameter("@IsActive", food.IsActive)
            );

            return result;
        }

        public async Task<bool> UpdateAsync(FoodMaster food)
        {
            var affectedRows = await _dbContext.Database.ExecuteSqlRawAsync(
                @"EXEC sp_FoodMaster_Update
                    @FoodId,
                    @FoodCode,
                    @FoodName,
                    @Category,
                    @Description,
                    @Price,
                    @Quantity,
                    @UOM,
                    @IsAvailable,
                    @IsActive",
                new SqlParameter("@FoodId", food.FoodId),
                new SqlParameter("@FoodCode", food.FoodCode),
                new SqlParameter("@FoodName", food.FoodName),
                new SqlParameter("@Category", food.Category),
                new SqlParameter("@Description", (object?)food.Description ?? DBNull.Value),
                new SqlParameter("@Price", food.Price),
                new SqlParameter("@Quantity", food.Quantity),
                new SqlParameter("@UOM", food.UOM),
                new SqlParameter("@IsAvailable", food.IsAvailable),
                new SqlParameter("@IsActive", food.IsActive)
            );

            return affectedRows > 0;
        }

        public async Task<FoodMaster?> GetByIdAsync(int id)
        {
            var items = await _dbContext.FoodMaster
                .FromSqlRaw("EXEC sp_FoodMaster_GetById @FoodId",
                    new SqlParameter("@FoodId", id))
                .AsNoTracking()
                .ToListAsync();

            return items.FirstOrDefault();
        }

        public async Task<IEnumerable<FoodMaster>> GetAllAsync()
        {
            return await _dbContext.FoodMaster
                .FromSqlRaw("EXEC sp_FoodMaster_GetAll")
                .ToListAsync();
        }

        public async Task<bool> DeleteAsync(int id)
        {
            var affectedRows = await _dbContext.Database.ExecuteSqlRawAsync(
                "EXEC sp_FoodMaster_Delete @FoodId",
                new SqlParameter("@FoodId", id));

            return affectedRows > 0;
        }

        public async Task<PagedResultDto<FoodMaster>> GetAllPagedAsync(
            string? foodCode,
            string? foodName,
            string? category,
            int pageNumber,
            int pageSize)
        {
            using var connection = _dbContext.Database.GetDbConnection();

            await connection.OpenAsync();

            using var command = connection.CreateCommand();

            command.CommandText = "sp_FoodMaster_GetPaged";
            command.CommandType = CommandType.StoredProcedure;

            command.Parameters.Add(
                new SqlParameter("@FoodCode", (object?)foodCode ?? DBNull.Value));

            command.Parameters.Add(
                new SqlParameter("@FoodName", (object?)foodName ?? DBNull.Value));

            command.Parameters.Add(
                new SqlParameter("@Category", (object?)category ?? DBNull.Value));

            command.Parameters.Add(
                new SqlParameter("@PageNumber", pageNumber));

            command.Parameters.Add(
                new SqlParameter("@PageSize", pageSize));

            using var reader = await command.ExecuteReaderAsync();

            var items = new List<FoodMaster>();

            while (await reader.ReadAsync())
            {
                items.Add(new FoodMaster
                {
                    FoodId = reader.GetInt32(0),
                    FoodCode = reader.GetString(1),
                    FoodName = reader.GetString(2),
                    Category = reader.GetString(3),
                    Description = reader.IsDBNull(4) ? null : reader.GetString(4),
                    Price = reader.GetDecimal(5),
                    Quantity = reader.GetInt32(6),
                    UOM = reader.GetString(7),
                    IsAvailable = reader.GetBoolean(8),
                    IsActive = reader.GetBoolean(9),
                    CreatedBy = reader.IsDBNull(10) ? null : reader.GetString(10),
                    CreatedDate = reader.IsDBNull(11) ? null : reader.GetDateTime(11),
                    UpdatedBy = reader.IsDBNull(12) ? null : reader.GetString(12),
                    UpdatedDate = reader.IsDBNull(13) ? null : reader.GetDateTime(13)
                });
            }

            await reader.NextResultAsync();

            int totalRecords = 0;

            if (await reader.ReadAsync())
            {
                totalRecords = reader.GetInt32(0);
            }

            return new PagedResultDto<FoodMaster>
            {
                Data = items,
                TotalRecords = totalRecords
            };
        }
    }
}