# SPDX-License-Identifier: GPL-2.0-or-later
# FunctorCategories: Categories of functors
#
# Implementations
#

##
InstallMethodWithCache( FiniteCompletion,
        "for a CAP category",
        [ IsCapCategory, IsCapCategory ],
        
  function( fp_category, range_category_of_hom_structure )
    local name, category_filter, category_object_filter, category_morphism_filter,
          coPSh,
          finite_completion;
    
    ##
    name = @Concatenation( "FiniteCompletion( ", Name( fp_category ), " )" );
    
    ##
    category_filter = IsFiniteCompletion;
    category_object_filter = IsObjectInFiniteCompletion;
    category_morphism_filter = IsMorphismInFiniteCompletion;
    
    ## building the categorical tower:
    
    coPSh = CoPreSheaves( fp_category, range_category_of_hom_structure; FinalizeCategory = true, overhead = false );
    
    ##
    finite_completion =
      WrapperCategory( coPSh,
              @rec( name = name,
                   category_filter = category_filter,
                   category_object_filter = category_object_filter,
                   category_morphism_filter = category_morphism_filter,
                   only_primitive_operations = true )
              );
    
    SetUnderlyingCategory( finite_completion, fp_category );
    
    if (HasIsInitialCategory( fp_category ) && IsInitialCategory( fp_category ))
        @Assert( 0, [ ] == MissingOperationsForConstructivenessOfCategory( finite_completion, "IsEquippedWithHomomorphismStructure" ) );
    end;
    
    return finite_completion;
    
end );

##
@InstallMethod( FiniteCompletion,
        "for a CAP category",
        [ IsCapCategory ],
        
  function( fp_category )
    
    if (@not HasRangeCategoryOfHomomorphismStructure( fp_category ))
        TryNextMethod( );
    end;
    
    return FiniteCompletion( fp_category, RangeCategoryOfHomomorphismStructure( fp_category ) );
    
end );

##
@InstallMethod( EmbeddingOfUnderlyingCategory,
        "for a finite completion category",
        [ IsFiniteCompletion ],
        
  function( finite_completion )
    local Y;
    
    Y = CoYonedaEmbeddingOfSourceCategory( ModelingCategory( finite_completion ) );
    
    return PreCompose( Y, WrappingFunctor( finite_completion ) );
    
end );

##
@InstallMethod( /,
        "for a string and a finite completion category",
        [ IsString, IsFiniteCompletion ],
        
  function( name, finite_completion )
    local C, Y, c, Yc;
    
    C = UnderlyingCategory( finite_completion );
    
    Y = EmbeddingOfUnderlyingCategory( finite_completion );
    
    c = C[name];
    
    Yc = CallFuncListAtRuntime( ApplyFunctor, [ Y, c ] );
    
    if (IsObjectInFiniteCompletion( Yc ))
        
        SetIsInjective( Yc, true );
        
    elseif (IsMorphismInFiniteCompletion( Yc ))
        
        if (CanCompute( finite_completion, "IsMonomorphism" ))
            IsMonomorphism( Yc );
        end;
        
        if (CanCompute( finite_completion, "IsEpimorphism" ))
            IsEpimorphism( Yc );
        end;
        
        ## split mono/epi are preserved by any functor and reflected by fully faithful functors
        
        if (CanCompute( C, "IsSplitMonomorphism" ))
            SetIsSplitMonomorphism( Yc, IsSplitMonomorphism( c ) );
        end;
        
        if (CanCompute( C, "IsSplitEpimorphism" ))
            SetIsSplitEpimorphism( Yc, IsSplitEpimorphism( c ) );
        end;
        
        ## IsIsomorphism == IsSplitMonomorphism and IsSplitEpimorphism
        ## we add this here in case the logic is deactivated:
        if (CanCompute( C, "IsIsomorphism" ))
            SetIsIsomorphism( Yc, IsIsomorphism( c ) );
        end;
        
    end;
    
    return Yc;
    
end );

#= comment for Julia
INSTALL_DOT_METHOD( IsFiniteCompletion );
# =#

#= comment for Julia
##
@InstallMethod( \.,
        "for a cell in a finite completion category and a positive integer",
        [ IsCellInFiniteCompletion, IsPosInt ],
        
  function( cell, string_as_int )
    
    return UnderlyingCell( cell )[NameRNam( string_as_int ]);
    
end );
# =#
