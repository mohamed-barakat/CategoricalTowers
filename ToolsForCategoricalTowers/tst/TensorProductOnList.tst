###############################################################
# Test TensorProductOnListOfObjects/Morphisms/WithGivenTensorProducts
###############################################################

gap> START_TEST("TensorProductOnList.tst");

gap> LoadPackage( "MonoidalCategories", false );
true
gap> LoadPackage( "ToolsForCategoricalTowers", false );
true
gap> S_withgiven := SyntacticCategoryInDoctrines( "IsStrictMonoidalCategory" : strict_category := true, with_given_objects_methods := true );
SyntacticCategoryInDoctrines( [ "IsStrictMonoidalCategory" ] )
gap> S_notwithgiven := SyntacticCategoryInDoctrines( "IsStrictMonoidalCategory" : strict_category := true, with_given_objects_methods := false );
SyntacticCategoryInDoctrines( [ "IsStrictMonoidalCategory" ] )
gap> A_with := "A_with" / S_withgiven;
<An object in SyntacticCategoryInDoctrines( [ "IsStrictMonoidalCategory" ] )>
gap> B_with := "B_with" / S_withgiven;
<An object in SyntacticCategoryInDoctrines( [ "IsStrictMonoidalCategory" ] )>
gap> A_notwith := "A_notwith" / S_notwithgiven;
<An object in SyntacticCategoryInDoctrines( [ "IsStrictMonoidalCategory" ] )>
gap> B_notwith := "B_notwith" / S_notwithgiven;
<An object in SyntacticCategoryInDoctrines( [ "IsStrictMonoidalCategory" ] )>
gap> f_with := MorphismConstructor( S_withgiven, A_with, Pair( "MorphismConstructor", [ S_withgiven, "f_with" ] ), B_with );
<A morphism in SyntacticCategoryInDoctrines( [ "IsStrictMonoidalCategory" ] )>
gap> g_with := MorphismConstructor( S_withgiven, A_with, Pair( "MorphismConstructor", [ S_withgiven, "g_with" ] ), B_with );
<A morphism in SyntacticCategoryInDoctrines( [ "IsStrictMonoidalCategory" ] )>
gap> f_notwith := MorphismConstructor( S_notwithgiven, A_notwith, Pair( "MorphismConstructor", [ S_notwithgiven, "f_notwith" ] ), B_notwith );
<A morphism in SyntacticCategoryInDoctrines( [ "IsStrictMonoidalCategory" ] )>
gap> g_notwith := MorphismConstructor( S_notwithgiven, A_notwith, Pair( "MorphismConstructor", [ S_notwithgiven, "g_notwith" ] ), B_notwith );
<A morphism in SyntacticCategoryInDoctrines( [ "IsStrictMonoidalCategory" ] )>
gap> h_with := MorphismConstructor( S_withgiven, A_with, Pair( "MorphismConstructor", [ S_withgiven, "h_with" ] ), B_with );
<A morphism in SyntacticCategoryInDoctrines( [ "IsStrictMonoidalCategory" ] )>
gap> h_notwith := MorphismConstructor( S_notwithgiven, A_notwith, Pair( "MorphismConstructor", [ S_notwithgiven, "h_notwith" ] ), B_notwith );
<A morphism in SyntacticCategoryInDoctrines( [ "IsStrictMonoidalCategory" ] )>
gap> left_fgh_with := TensorProductOnMorphisms( S_withgiven, TensorProductOnMorphisms( S_withgiven, f_with, g_with ), h_with );
<A morphism in SyntacticCategoryInDoctrines( [ "IsStrictMonoidalCategory" ] )>
gap> right_fgh_with := TensorProductOnMorphisms( S_withgiven, f_with, TensorProductOnMorphisms( S_withgiven, g_with, h_with ) );
<A morphism in SyntacticCategoryInDoctrines( [ "IsStrictMonoidalCategory" ] )>
gap> IsEqualForMorphisms( left_fgh_with, right_fgh_with );
true
gap> right_fgh_notwith := TensorProductOnMorphisms( S_notwithgiven, f_notwith, TensorProductOnMorphisms( S_notwithgiven, g_notwith, h_notwith ) );
<A morphism in SyntacticCategoryInDoctrines( [ "IsStrictMonoidalCategory" ] )>
gap> left_fgh_notwith := TensorProductOnMorphisms( S_notwithgiven, TensorProductOnMorphisms( S_notwithgiven, f_notwith, g_notwith ), h_notwith );
<A morphism in SyntacticCategoryInDoctrines( [ "IsStrictMonoidalCategory" ] )>
gap> IsEqualForMorphisms( left_fgh_notwith, right_fgh_notwith );
true
gap> fg_with := TensorProductOnMorphisms( S_withgiven, f_with, g_with );
<A morphism in SyntacticCategoryInDoctrines( [ "IsStrictMonoidalCategory" ] )>
gap> fg_notwith := TensorProductOnMorphisms( S_notwithgiven, f_notwith, g_notwith );
<A morphism in SyntacticCategoryInDoctrines( [ "IsStrictMonoidalCategory" ] )>
gap> I_with := TensorUnit( S_withgiven );
<An object in SyntacticCategoryInDoctrines( [ "IsStrictMonoidalCategory" ] )>
gap> I_notwith := TensorUnit( S_notwithgiven );
<An object in SyntacticCategoryInDoctrines( [ "IsStrictMonoidalCategory" ] )>
gap> idI_with := IdentityMorphism( I_with );;
gap> idI_notwith := IdentityMorphism( I_notwith );;
gap> ifg_with := TensorProductOnMorphisms( idI_with, fg_with );
<A morphism in SyntacticCategoryInDoctrines( [ "IsStrictMonoidalCategory" ] )>
gap> ifg_notwith := TensorProductOnMorphisms( idI_notwith, fg_notwith );
<A morphism in SyntacticCategoryInDoctrines( [ "IsStrictMonoidalCategory" ] )>
gap> IsEqualForMorphisms( ifg_with, fg_with );
true
gap> IsEqualForMorphisms( ifg_notwith, fg_notwith );
true
gap> if_with := TensorProductOnMorphisms( idI_with, f_with );
<A morphism in SyntacticCategoryInDoctrines( [ "IsStrictMonoidalCategory" ] )>
gap> if_notwith := TensorProductOnMorphisms( idI_notwith, f_notwith );
<A morphism in SyntacticCategoryInDoctrines( [ "IsStrictMonoidalCategory" ] )>
gap> IsEqualForObjects( S_withgiven, Source( if_with ), Source( f_with ) );
true
gap> IsEqualForObjects( S_notwithgiven, Source( if_notwith ), Source( f_notwith ) );
true
gap> STOP_TEST("TensorProductOnList.tst", 1);
