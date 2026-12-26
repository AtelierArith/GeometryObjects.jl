using GeometryObjects
using RecipesBase: apply_recipe
using Test

@testset "Circle3D recipe" begin
    circle = Circle3D(Point3D(1.0, -2.0, 3.5), 0.25)
    series = only(apply_recipe(Dict{Symbol,Any}(), circle))
    @test series.args == ([1.0], [-2.0], [3.5])
    @test series.plotattributes[:seriestype] == :scatter
    @test series.plotattributes[:markersize] == 2.5

    attrs = Dict{Symbol,Any}(:markersize => 8)
    @test only(apply_recipe(attrs, circle)).plotattributes[:markersize] == 8
end
