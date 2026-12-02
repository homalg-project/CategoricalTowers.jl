
```jldoctest TerminalCategory.g
julia> using CAP, MatricesForHomalg, LinearAlgebraForCAP, MonoidalCategories, CartesianCategories, ToolsForCategoricalTowers, Toposes, FinSetsForCAP, PresheafCategories

julia> true
true

julia> true
true

julia> T = PreSheaves( InitialCategory( ) )
PreSheaves( InitialCategory( ), InitialCategory( ) )

julia> IsIdenticalObj( T, RangeCategoryOfHomomorphismStructure( T ) )
true

julia> IsTerminalCategory( T )
true

julia> Display( T )
A CAP category with name PreSheaves( InitialCategory( ), InitialCategory( ) ):

127 primitive operations were used to derive 662 operations for this category which algorithmically
* IsCategoryWithDecidableColifts
* IsCategoryWithDecidableLifts
* IsFiniteCategory
* IsEquippedWithHomomorphismStructure
* IsLinearCategoryOverCommutativeRing
* IsLeftClosedMonoidalCategory
* IsLeftCoclosedMonoidalCategory
* IsBicartesianCoclosedCategory
* IsRigidSymmetricClosedMonoidalCategory
* IsRigidSymmetricCoclosedMonoidalCategory
* IsAbelianCategoryWithEnoughInjectives
* IsAbelianCategoryWithEnoughProjectives
* IsAdditiveMonoidalCategory
* IsElementaryTopos
and not yet algorithmically
* IsFinitelyPresentedCategory
* IsLinearCategoryOverCommutativeRingWithFinitelyGeneratedFreeExternalHoms
and furthermore mathematically
* IsLocallyOfFiniteInjectiveDimension
* IsLocallyOfFiniteProjectiveDimension
* IsSkeletalCategory
* IsStrictCartesianCategory
* IsStrictCocartesianCategory
* IsStrictMonoidalCategory
* IsSymmetricMonoidalCategoryStructureGivenByCoproduct
* IsSymmetricMonoidalCategoryStructureGivenByDirectProduct
* IsTerminalCategory

julia> i = InitialObject( T )
<An object in PreSheaves( InitialCategory( ), InitialCategory( ) )>

julia> t = TerminalObject( T )
<An object in PreSheaves( InitialCategory( ), InitialCategory( ) )>

julia> z = ZeroObject( T )
<An object in PreSheaves( InitialCategory( ), InitialCategory( ) )>

julia> Display( i )
An object in PreSheaves( InitialCategory( ), InitialCategory( ) ).

julia> Display( t )
An object in PreSheaves( InitialCategory( ), InitialCategory( ) ).

julia> Display( z )
An object in PreSheaves( InitialCategory( ), InitialCategory( ) ).

julia> IsIdenticalObj( i, z )
false

julia> IsIdenticalObj( t, z )
false

julia> IsEqualForObjects( i, z )
true

julia> IsEqualForObjects( t, z )
true

julia> IsWellDefined( z )
true

julia> id_z = IdentityMorphism( z );

julia> fn_z = ZeroObjectFunctorial( T );

julia> IsWellDefined( id_z )
true

julia> IsWellDefined( fn_z )
true

julia> IsEqualForMorphisms( id_z, fn_z )
true

julia> IsCongruentForMorphisms( id_z, fn_z )
true

```
