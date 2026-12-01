
```jldoctest DummyCategoryInDoctrines.g
julia> using CAP, MonoidalCategories, CartesianCategories, Toposes, FinSetsForCAP, MatricesForHomalg, FreydCategoriesForCAP, ToolsForCategoricalTowers

julia> true
true

julia> D1 = DummyCategoryInDoctrines( [ "IsAbCategory" ] )
DummyCategoryInDoctrines( [ "IsAbCategory" ] )

julia> Display( D1 )
A CAP category with name DummyCategoryInDoctrines( [ "IsAbCategory" ] ):

16 primitive operations were used to derive 29 operations for this category which algorithmically
* IsAbCategory

julia> D2 = DummyCategoryInDoctrines( [ "IsAbCategory", "IsAbelianCategory" ] )
DummyCategoryInDoctrines( [ "IsAbelianCategory" ] )

julia> Display( D2 )
A CAP category with name DummyCategoryInDoctrines( [ "IsAbelianCategory" ] ):

33 primitive operations were used to derive 309 operations for this category which algorithmically
* IsAbelianCategory

julia> D3 = DummyCategoryInDoctrines(
                      [ "IsCategoryWithInitialObject",
                        "IsCategoryWithTerminalObject",
                        "IsCategoryWithZeroObject" ] )
DummyCategoryInDoctrines( [ "IsCategoryWithInitialObject", "IsCategoryWithTerminalObject", "IsCategoryWithZeroObject" ] )

julia> Display( D3 )
A CAP category with name DummyCategoryInDoctrines( [ "IsCategoryWithInitialObject", "IsCategoryWithTerminalObject", "IsCategoryWithZeroObject" ] ):

18 primitive operations were used to derive 41 operations for this category which algorithmically
* IsCategoryWithZeroObject

julia> D4 = DummyCategoryInDoctrines(
                      [ "IsCategoryWithInitialObject",
                        "IsCategoryWithTerminalObject",
                        "IsCategoryWithZeroObject" ]; minimal = true )
DummyCategoryInDoctrines( [ "IsCategoryWithZeroObject" ] )

julia> Display( D4 )
A CAP category with name DummyCategoryInDoctrines( [ "IsCategoryWithZeroObject" ] ):

14 primitive operations were used to derive 41 operations for this category which algorithmically
* IsCategoryWithZeroObject

```
