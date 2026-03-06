puts "Cleaning database..."
Review.destroy_all
Restaurant.destroy_all

puts "Creating restaurants..."

restaurants = [
  {
    name: "Dishoom",
    address: "7 Boundary Street, London",
    phone_number: "020 7420 9302",
    category: "italian",
    reviews: [
      { content: "Amazing food! Best pasta in London", rating: 5 },
      { content: "Great atmosphere but a bit expensive", rating: 4 }
    ]
  },
  {
    name: "Pizza East",
    address: "56 Shoreditch High Street, London",
    phone_number: "020 7729 1888",
    category: "italian",
    reviews: [
      { content: "Best pizza in town!", rating: 5 },
      { content: "Service was slow but food was good", rating: 3 }
    ]
  },
  # ... outros restaurantes com suas reviews
]

restaurants.each do |restaurant_data|
  reviews_data = restaurant_data.delete(:reviews)

  begin
    restaurant = Restaurant.create!(restaurant_data)
    puts "Created #{restaurant.name}"

    if reviews_data
      reviews_data.each do |review_data|
        review = Review.new(review_data)
        review.restaurant = restaurant
        review.save!
        puts "  Added review: '#{review_data[:content]}' - #{review_data[:rating]}/5"
      end
    end
  rescue => e
    puts "Failed to create #{restaurant_data[:name]}: #{e.message}"
  end
end

puts "Finished! Created #{Restaurant.count} restaurants and #{Review.count} reviews."
