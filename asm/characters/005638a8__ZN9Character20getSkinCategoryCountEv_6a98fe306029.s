/* _ZN9Character20getSkinCategoryCountEv
 * Character::getSkinCategoryCount()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1310
 * Address: 0x005638a8  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 1310
 * Status: analysis listing
 */

005638a8 <_ZN9Character20getSkinCategoryCountEv>:
  5638a8:	e92d4010 	push	{r4, lr}
  5638ac:	ebffffb4 	bl	563784 <_ZN9Character18GetModularSkinMeshEv>
  5638b0:	e3500000 	cmp	r0, #0	; 0x0
  5638b4:	0a000001 	beq	5638c0 <_ZN9Character20getSkinCategoryCountEv+0x18>
  5638b8:	e8bd4010 	pop	{r4, lr}
  5638bc:	ea09a495 	b	7ccb18 <_ZNK6glitch7collada28CModularSkinnedMeshSceneNode16getCategoryCountEv>
  5638c0:	e3e00000 	mvn	r0, #0	; 0x0
  5638c4:	e8bd8010 	pop	{r4, pc}
