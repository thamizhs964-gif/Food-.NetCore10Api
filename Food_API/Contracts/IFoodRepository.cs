using Food_API.DTO;
using static Food_API.Entities.Food;

namespace Food_API.Contracts
{
    public interface IFoodRepository
    {
        Task<int> AddAsync(FoodMaster foodMaster);

        Task<IEnumerable<FoodMaster>> GetAllAsync();

        Task<FoodMaster?> GetByIdAsync(int foodId);

        Task<bool> UpdateAsync(FoodMaster foodMaster);

        Task<bool> DeleteAsync(int foodId);

        Task<PagedResultDto<FoodMaster>> GetAllPagedAsync(
            string? foodCode,
            string? foodName,
            string? category,
            int pageNumber,
            int pageSize);
    }
}