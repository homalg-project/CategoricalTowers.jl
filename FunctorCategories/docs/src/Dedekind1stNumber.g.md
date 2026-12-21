
```jldoctest Dedekind1stNumber.g
julia> using MatricesForHomalg, CAP, MonoidalCategories, CartesianCategories, QuotientCategories, LinearAlgebraForCAP, LinearClosuresForCAP, AdditiveClosuresForCAP, FreydCategoriesForCAP, ToolsForCategoricalTowers, Toposes, FinSetsForCAP, FpCategories, FpLinearCategories, LocalesForCAP, FiniteCocompletions, PresheafCategories, SubcategoriesForCAP, SliceCategories, GeneralizedMorphismsForCAP, FunctorCategories

julia> true
true

julia> I = CreateIntervalCategory( )
IntervalCategory

julia> IsBooleanAlgebra( I )
true

julia> ViewObj( SetOfObjects( I ) )
[ <(⊥)>, <(⊤)> ]

julia> ViewObj( SetOfGeneratingMorphisms( I ) )
[ (⊥)-[(⇒)]->(⊤) ]

julia> PSh = PreSheaves( I )
PreSheaves( IntervalCategory, IntervalCategory )

julia> IsHeytingAlgebra( PSh )
true

julia> Y = YonedaEmbeddingOfSourceCategory( PSh )
Yoneda embedding functor

julia> ViewObj( List( SetOfMorphisms( I ),
              m -> DecompositionOfMorphismInFinitelyGeneratedCategory( Y( m ) ) ) )
[ [  ], [ 1 ], [  ] ]

julia> t = Y( TerminalObject( I ) )
<An object in PreSheaves( IntervalCategory, IntervalCategory )>

julia> IsTerminal( t )
true

julia> Display( t )
Image of <(⊥)>:
<(⊤)>

Image of <(⊤)>:
<(⊤)>

Image of (⊥)-[(⇒)]->(⊤):
(⊤)-[(⊤)]->(⊤)

An object in PreSheaves( IntervalCategory, IntervalCategory )
given by the above data

julia> f = Y( InitialObject( I ) )
<An object in PreSheaves( IntervalCategory, IntervalCategory )>

julia> IsInitial( f )
false

julia> Display( f )
Image of <(⊥)>:
<(⊤)>

Image of <(⊤)>:
<(⊥)>

Image of (⊥)-[(⇒)]->(⊤):
(⊥)-[(⇒)]->(⊤)

An object in PreSheaves( IntervalCategory, IntervalCategory )
given by the above data

julia> i = InitialObject( PSh )
<An object in PreSheaves( IntervalCategory, IntervalCategory )>

julia> Display( i )
Image of <(⊥)>:
<(⊥)>

Image of <(⊤)>:
<(⊥)>

Image of (⊥)-[(⇒)]->(⊤):
(⊥)-[(⊥)]->(⊥)

An object in PreSheaves( IntervalCategory, IntervalCategory )
given by the above data

julia> gens = SetOfGeneratingMorphisms( PSh );

julia> ViewObj( gens )
[ <A morphism in PreSheaves( IntervalCategory, IntervalCategory )>,
  <A morphism in PreSheaves( IntervalCategory, IntervalCategory )> ]

julia> Display( gens[1] )
Image of <(⊥)>:
(⊥)-[(⇒)]->(⊤)

Image of <(⊤)>:
(⊥)-[(⊥)]->(⊥)

A morphism in PreSheaves( IntervalCategory, IntervalCategory )
given by the above data

julia> Display( gens[2] )
Image of <(⊥)>:
(⊤)-[(⊤)]->(⊤)

Image of <(⊤)>:
(⊥)-[(⇒)]->(⊤)

A morphism in PreSheaves( IntervalCategory, IntervalCategory )
given by the above data

julia> coYgens = List( gens, CoYonedaLemmaOnMorphisms );

julia> ViewObj( coYgens )
[ <A morphism in
   FiniteColimitCompletionWithStrictCoproducts( IntervalCategory )>,
  <A morphism in
   FiniteColimitCompletionWithStrictCoproducts( IntervalCategory )> ]

julia> ViewObj( List( coYgens, IsWellDefined ) )
[ true, true ]

julia> ViewObj( List( SetOfMorphisms( PSh ),
                DecompositionOfMorphismInFinitelyGeneratedCategory ) )
[ [  ], [ 0 ], [  ], [ 0, 1 ], [ 1 ], [  ] ]

```
