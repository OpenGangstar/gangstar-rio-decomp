/* _ZN16JetpackingCamera4initEP11LevelObjecti
 * JetpackingCamera::init(LevelObject*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12654
 * Address: 0x00508680  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:JetpackingCamera; source candidate from embedded path
 * Source file candidate: JetpackingCamera.cpp
 * Section: .text
 * Alias symbol indices: 12654
 * Status: analysis listing
 */

00508680 <_ZN16JetpackingCamera4initEP11LevelObjecti>:
  508680:	e92d4070 	push	{r4, r5, r6, lr}
  508684:	e1a05001 	mov	r5, r1
  508688:	e1a04000 	mov	r4, r0
  50868c:	ebfffea5 	bl	508128 <_ZN16JetpackingCamera5_initEP11LevelObjectNS_13eCamDirectionE>
  508690:	e3550000 	cmp	r5, #0	; 0x0
  508694:	e3a03000 	mov	r3, #0	; 0x0
  508698:	e5843074 	str	r3, [r4, #116]
  50869c:	e5c43048 	strb	r3, [r4, #72]
  5086a0:	e5c43020 	strb	r3, [r4, #32]
  5086a4:	08bd8070 	popeq	{r4, r5, r6, pc}
  5086a8:	e5950050 	ldr	r0, [r5, #80]
  5086ac:	eb0348d4 	bl	5daa04 <_ZN17GameObjectManager9isJetpackEi>
  5086b0:	e3500000 	cmp	r0, #0	; 0x0
  5086b4:	15845070 	strne	r5, [r4, #112]
  5086b8:	e8bd8070 	pop	{r4, r5, r6, pc}
