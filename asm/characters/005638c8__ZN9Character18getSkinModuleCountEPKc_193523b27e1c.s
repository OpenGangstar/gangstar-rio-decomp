/* _ZN9Character18getSkinModuleCountEPKc
 * Character::getSkinModuleCount(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35704
 * Address: 0x005638c8  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 35704
 * Status: analysis listing
 */

005638c8 <_ZN9Character18getSkinModuleCountEPKc>:
  5638c8:	e92d4070 	push	{r4, r5, r6, lr}
  5638cc:	e1a05001 	mov	r5, r1
  5638d0:	ebffffab 	bl	563784 <_ZN9Character18GetModularSkinMeshEv>
  5638d4:	e2504000 	subs	r4, r0, #0	; 0x0
  5638d8:	0a000005 	beq	5638f4 <_ZN9Character18getSkinModuleCountEPKc+0x2c>
  5638dc:	e1a01005 	mov	r1, r5
  5638e0:	eb09a480 	bl	7ccae8 <_ZNK6glitch7collada28CModularSkinnedMeshSceneNode13getCategoryIdEPKc>
  5638e4:	e1a01000 	mov	r1, r0
  5638e8:	e1a00004 	mov	r0, r4
  5638ec:	e8bd4070 	pop	{r4, r5, r6, lr}
  5638f0:	ea09a48a 	b	7ccb20 <_ZNK6glitch7collada28CModularSkinnedMeshSceneNode22getCategoryModuleCountEi>
  5638f4:	e3e00000 	mvn	r0, #0	; 0x0
  5638f8:	e8bd8070 	pop	{r4, r5, r6, pc}
