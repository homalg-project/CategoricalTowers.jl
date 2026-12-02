
```jldoctest FinQuiver.g
julia> using CAP, QuotientCategories, FpCategories

julia> true
true

julia> str = "q(0..5)[x:0->0,s:0->1,a:1->2,c:1->3,e:1->4,b:2->4,d:3->4,t:4->5,y:5->5]";

julia> q = FinQuiver( str )
FinQuiver( "q(0,1,2,3,4,5)[x:0→0,s:0→1,a:1→2,c:1→3,e:1→4,b:2→4,d:3→4,
t:4→5,y:5→5]" )

julia> QuiverName( q )
"q"

julia> NumberOfObjects( q )
6

julia> Display( LabelsOfObjects( q ) )
[ "0", "1", "2", "3", "4", "5" ]

julia> Display( SetOfObjects( q ) )
[ (0), (1), (2), (3), (4), (5) ]

julia> o = q["0"]
(0)

julia> ObjectIndex( o )
1

julia> IsIdenticalObj( o, ObjectConstructor( q, 1 ) )
true

julia> ObjectLabel( o )
"0"

julia> LaTeXOutput( o )
"0"

julia> NumberOfMorphisms( q )
9

julia> Display( LabelsOfMorphisms( q ) )
[ "x", "s", "a", "c", "e", "b", "d", "t", "y" ]

julia> Display( IndicesOfSources( q ) )
[ 1, 1, 2, 2, 2, 3, 4, 5, 6 ]

julia> Display( IndicesOfTargets( q ) )
[ 1, 2, 3, 4, 5, 5, 5, 6, 6 ]

julia> Display( SetOfMorphisms( q ) )
[ x:(0) → (0), s:(0) → (1), a:(1) → (2), c:(1) → (3), e:(1) → (4),
  b:(2) → (4), d:(3) → (4), t:(4) → (5), y:(5) → (5) ]

julia> m = q.y
y:(5) → (5)

julia> MorphismIndex( m )
9

julia> IsIdenticalObj( m, MorphismConstructor( q, q["5"], 9, q["5"] ) )
true

julia> MorphismLabel( m )
"y"

julia> Display( MorphismsOfExternalHom( q["0"], q["0"] ) )
[ x:(0) → (0) ]

julia> Display( MorphismsOfExternalHom( q["0"], q["1"] ) )
[ s:(0) → (1) ]

julia> q_op = OppositeQuiver( q )
FinQuiver( "q_op(0,1,2,3,4,5)[x:0→0,s:1→0,a:2→1,c:3→1,e:4→1,b:4→2,
d:4→3,t:5→4,y:5→5]" )

julia> Display( MorphismsOfExternalHom( q_op["1"], q_op["0"] ) )
[ s:(1) → (0) ]

julia> q_op_x_q = TensorProductOfFinQuivers( q_op, q );

julia> NumberOfObjects( q_op_x_q )
36

julia> NumberOfMorphisms( q_op_x_q )
108

```

```jldoctest FinQuiver.g
julia> using CAP, QuotientCategories, FpCategories

julia> q1 = RandomFinQuiver( 2, 4, false );

julia> q2 = RandomFinQuiver( 2, 4, true );

julia> @Assert( 0, NumberOfObjects( q1 ) == 2 )

julia> @Assert( 0, NumberOfMorphisms( q1 ) == 4 )

julia> @Assert( 0, Length( Filtered( SetOfMorphisms( q1 ), IsEndomorphism ) ) == 0 )

julia> @Assert( 0, Length( Filtered( SetOfMorphisms( q2 ), IsEndomorphism ) ) > 0 )

julia> q3 = FinQuiver( "q(3)[a:1->2,b:2->3]" )
FinQuiver( "q(1,2,3)[a:1→2,b:2→3]" )

julia> q4 = FinQuiver( "q(4..6)[a:4->5,b:5->6]" )
FinQuiver( "q(4,5,6)[a:4→5,b:5→6]" )

julia> Display( ExternalHoms( q3 )[1][2] )
[ a:(1) → (2) ]

julia> Display( ExternalHoms( q3 )[1][3] )
[  ]

```
