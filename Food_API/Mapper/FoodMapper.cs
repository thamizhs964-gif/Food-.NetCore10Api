using AutoMapper;
using Food_API.DTO;
using Food_API.Entities;
using static Food_API.Entities.Food;

namespace Food_API.Mapper
{
    public class FoodMasterProfile : Profile
    {
        public FoodMasterProfile()
        {
            CreateMap<FoodMaster, FoodMasterDto>()
                .ReverseMap();
        }
    }
}