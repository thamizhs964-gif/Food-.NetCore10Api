using Food_API.DTO;

namespace Food_API.Contracts
{
    public interface IFoodService
    {
        Task<int> AddAsync(FoodMasterDto foodMaster);

        Task<IEnumerable<FoodMasterDto>> GetAllAsync();

        Task<FoodMasterDto?> GetByIdAsync(int foodId);

        Task<bool> UpdateAsync(FoodMasterDto foodMaster);

        Task<bool> DeleteAsync(int foodId);

        Task<PagedResultDto<FoodMasterDto>> GetAllPagedAsync(
            string? foodCode,
            string? foodName,
            string? category,
            int pageNumber,
            int pageSize);
    }
}