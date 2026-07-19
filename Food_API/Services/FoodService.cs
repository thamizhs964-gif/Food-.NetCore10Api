using AutoMapper;
using Food_API.Contracts;
using Food_API.DTO;
using static Food_API.Entities.Food;

namespace Food_API.Services
{
    public class FoodService : IFoodService
    {
        private readonly IFoodRepository _repository;
        private readonly IMapper _mapper;

        public FoodService(
            IFoodRepository repository,
            IMapper mapper)
        {
            _repository = repository;
            _mapper = mapper;
        }

        public async Task<int> AddAsync(FoodMasterDto dto)
        {
            var entity = _mapper.Map<FoodMaster>(dto);
            return await _repository.AddAsync(entity);
        }

        public async Task<IEnumerable<FoodMasterDto>> GetAllAsync()
        {
            var items = await _repository.GetAllAsync();
            return _mapper.Map<IEnumerable<FoodMasterDto>>(items);
        }

        public async Task<FoodMasterDto?> GetByIdAsync(int foodId)
        {
            var item = await _repository.GetByIdAsync(foodId);

            return item == null
                ? null
                : _mapper.Map<FoodMasterDto>(item);
        }

        public async Task<bool> UpdateAsync(FoodMasterDto dto)
        {
            var entity = _mapper.Map<FoodMaster>(dto);
            return await _repository.UpdateAsync(entity);
        }

        public async Task<bool> DeleteAsync(int foodId)
        {
            return await _repository.DeleteAsync(foodId);
        }

        public async Task<PagedResultDto<FoodMasterDto>> GetAllPagedAsync(
            string? foodCode,
            string? foodName,
            string? category,
            int pageNumber,
            int pageSize)
        {
            var result = await _repository.GetAllPagedAsync(
                foodCode,
                foodName,
                category,
                pageNumber,
                pageSize);

            return new PagedResultDto<FoodMasterDto>
            {
                Data = _mapper.Map<IEnumerable<FoodMasterDto>>(result.Data),
                TotalRecords = result.TotalRecords
            };
        }
    }
}