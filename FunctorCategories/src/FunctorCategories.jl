module FunctorCategories

@nospecialize

using MatricesForHomalg

using CAP

using MonoidalCategories

using CartesianCategories

using QuotientCategories

using LinearAlgebraForCAP

using LinearClosuresForCAP

using AdditiveClosuresForCAP

using FreydCategoriesForCAP

using ToolsForCategoricalTowers

using Toposes

using FinSetsForCAP

using FpCategories

using FpLinearCategories

using LocalesForCAP

using FiniteCocompletions

using PresheafCategories

using SubcategoriesForCAP

using SliceCategories

using GeneralizedMorphismsForCAP

include("pre_init.jl")

include("init.jl")

include("post_init.jl")

# export all symbols
# many thanks to https://discourse.julialang.org/t/exportall/4970/16
for n in names(@__MODULE__; all=true)
    if Base.isidentifier(n) && n ∉ (Symbol(@__MODULE__), :eval, :include, :__init__, :CAP_STATE) && n ∉ ExcludedNames
        @eval export $n
    end
end

for dep in (MatricesForHomalg, CAP, MonoidalCategories, CartesianCategories, QuotientCategories, LinearAlgebraForCAP, LinearClosuresForCAP, AdditiveClosuresForCAP, FreydCategoriesForCAP, ToolsForCategoricalTowers, Toposes, FinSetsForCAP, FpCategories, FpLinearCategories, LocalesForCAP, FiniteCocompletions, PresheafCategories, SubcategoriesForCAP, SliceCategories, GeneralizedMorphismsForCAP)
    for n in names(dep; all=true, imported=true)
        if Base.isexported(dep, n) && n ∉ ExcludedNames &&
           (!isdefined(dep, n) || !(getfield(dep, n) isa Module))
            Core.eval(@__MODULE__, Expr(:export, n))
        end
    end
end

end # module FunctorCategories
