namespace Food_API.DTO
    {
        public class FoodMasterDto
        {
            public int FoodId { get; set; }
            public string FoodCode { get; set; }
            public string FoodName { get; set; }
            public string Category { get; set; }
            public string? Description { get; set; }
            public decimal Price { get; set; }
            public int Quantity { get; set; }
            public string UOM { get; set; }
            public bool? IsAvailable { get; set; }
            public bool? IsActive { get; set; }
            public string? CreatedBy { get; set; }
            public DateTime? CreatedDate { get; set; }
            public string? UpdatedBy { get; set; }
            public DateTime? UpdatedDate { get; set; }
        }
    }

