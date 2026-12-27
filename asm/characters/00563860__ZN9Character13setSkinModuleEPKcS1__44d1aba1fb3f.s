/* _ZN9Character13setSkinModuleEPKcS1_
 * Character::setSkinModule(char const*, char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30394
 * Address: 0x00563860  Size: 0x48
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 30394
 * Status: analysis listing
 */

00563860 <_ZN9Character13setSkinModuleEPKcS1_>:
  563860:	e92d4070 	push	{r4, r5, r6, lr}
  563864:	e1a06001 	mov	r6, r1
  563868:	e1a05002 	mov	r5, r2
  56386c:	ebffffc4 	bl	563784 <_ZN9Character18GetModularSkinMeshEv>
  563870:	e2504000 	subs	r4, r0, #0	; 0x0
  563874:	08bd8070 	popeq	{r4, r5, r6, pc}
  563878:	e1a01006 	mov	r1, r6
  56387c:	eb09a499 	bl	7ccae8 <_ZNK6glitch7collada28CModularSkinnedMeshSceneNode13getCategoryIdEPKc>
  563880:	e1a01005 	mov	r1, r5
  563884:	e1a06000 	mov	r6, r0
  563888:	e1a00004 	mov	r0, r4
  56388c:	eb09a499 	bl	7ccaf8 <_ZNK6glitch7collada28CModularSkinnedMeshSceneNode11getModuleIdEPKc>
  563890:	e1a01006 	mov	r1, r6
  563894:	e3a03001 	mov	r3, #1	; 0x1
  563898:	e1a02000 	mov	r2, r0
  56389c:	e1a00004 	mov	r0, r4
  5638a0:	e8bd4070 	pop	{r4, r5, r6, lr}
  5638a4:	ea09a49f 	b	7ccb28 <_ZN6glitch7collada28CModularSkinnedMeshSceneNode17setCategoryModuleEiib>
