
```jldoctest PathCategory.g
julia> using CAP, QuotientCategories, FpCategories

julia> true
true

julia> str = "q(0..5)[x:0->0,s:0->1,a:1->2,c:1->3,e:1->4,b:2->4,d:3->4,t:4->5,y:5->5]";

julia> q = FinQuiver( str )
FinQuiver( "q(0,1,2,3,4,5)[x:0→0,s:0→1,a:1→2,c:1→3,e:1→4,b:2→4,d:3→4,
t:4→5,y:5→5]" )

julia> C = PathCategory( q; admissible_order = "Dp" )
PathCategory( FinQuiver( "q(0,1,2,3,4,5)[x:0→0,s:0→1,a:1→2,c:1→3,e:1→4,
b:2→4,d:3→4,t:4→5,y:5→5]" ) )

julia> Display( C )
A CAP category with name PathCategory( FinQuiver( "q(0,1,2,3,4,5)[x:0→0,s:0→1,
a:1→2,c:1→3,e:1→4,b:2→4,d:3→4,t:4→5,y:5→5]" ) ):

19 primitive operations were used to derive 34 operations for this category
which algorithmically
* IsFinitelyPresentedCategory

julia> Display( SetOfObjects( C ) )
[ (0), (1), (2), (3), (4), (5) ]

julia> Display( SetOfGeneratingMorphisms( C ) )
[ x:(0) → (0), s:(0) → (1), a:(1) → (2), c:(1) → (3), e:(1) → (4),
  b:(2) → (4), d:(3) → (4), t:(4) → (5), y:(5) → (5) ]

julia> C["5"]
(5)

julia> ObjectIndex( C["5"] )
6

julia> C.id_5 == "id(5)" / C
true

julia> m = C["x^2*s*a*b*t*y^2"]
x^2⋅s⋅a⋅b⋅t⋅y^2:(0) → (5)

julia> m = C["x^2sabty^2"]
x^2⋅s⋅a⋅b⋅t⋅y^2:(0) → (5)

julia> IsWellDefined( m )
true

julia> MorphismLength( m )
8

julia> Display( MorphismIndices( m ) )
[ 1, 1, 2, 3, 6, 8, 9, 9 ]

julia> Perform( MorphismSupport( m ), Display )
x:(0) → (0)
x:(0) → (0)
s:(0) → (1)
a:(1) → (2)
b:(2) → (4)
t:(4) → (5)
y:(5) → (5)
y:(5) → (5)

julia> m == MorphismConstructor( C, Source( m ), [ MorphismLength( m ), MorphismIndices( m ) ], Target( m ) )
true

julia> relations = [ [ C.x^5, C.x ], [ C.y^5, C.y^2 ] ];

julia> qC = QuotientCategory( C, relations )
PathCategory( FinQuiver( "q(0,1,2,3,4,5)[x:0→0,s:0→1,a:1→2,c:1→3,e:1→4,
b:2→4,d:3→4,t:4→5,y:5→5]" ) ) / [ x^5 == x, y^5 == y^2 ]

julia> Display( qC )
A CAP category with name PathCategory( FinQuiver( "q(0,1,2,3,4,5)[x:0→0,s:0→1,
a:1→2,c:1→3,e:1→4,b:2→4,d:3→4,t:4→5,y:5→5]" ) ) / [ x^5 == x, y^5 == y^2 ]:

26 primitive operations were used to derive 67 operations for this category
which algorithmically
* IsCategoryWithDecidableColifts
* IsCategoryWithDecidableLifts
* IsFiniteCategory
* IsFinitelyPresentedCategory
* IsEquippedWithHomomorphismStructure

julia> "0" / qC
(0)

julia> ObjectIndex( qC["0"] )
1

julia> qC.x^7
[x^3]:(0) → (0)

julia> CanonicalRepresentative( qC.x^7 )
x^3:(0) → (0)

julia> HomomorphismStructureOnObjects( qC["0"], qC["5"] )
|75|

julia> Display( List( SetOfGeneratingMorphisms( qC ), IsMonomorphism ) )
[ false, true, true, true, true, true, true, true, false ]

julia> Display( List( SetOfGeneratingMorphisms( qC ), IsEpimorphism ) )
[ false, true, true, true, true, true, true, true, false ]

julia> C_op = OppositeOfObjectFiniteCategory( C )
PathCategory( FinQuiver( "q_op(0,1,2,3,4,5)[x:0→0,s:1→0,a:2→1,c:3→1,e:4→1,b:4→2,
d:4→3,t:5→4,y:5→5]" ) )

julia> IsIdenticalObj( OppositeOfObjectFiniteCategory( C_op ), C )
true

julia> qC_op = OppositeOfObjectFiniteCategory( qC )
PathCategory( FinQuiver( "q_op(0,1,2,3,4,5)[x:0→0,s:1→0,a:2→1,c:3→1,e:4→1,b:4→2,
d:4→3,t:5→4,y:5→5]" ) ) / [ x^5 == x, y^5 == y^2 ]

julia> IsIdenticalObj( OppositeOfObjectFiniteCategory( qC_op ), qC )
true

```
