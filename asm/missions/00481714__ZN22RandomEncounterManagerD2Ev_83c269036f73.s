/* _ZN22RandomEncounterManagerD2Ev
 * RandomEncounterManager::~RandomEncounterManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18234
 * Address: 0x00481714  Size: 0x74
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:RandomEncounterManager; source candidate from embedded path
 * Source file candidate: RandomEncounterManager.cpp
 * Section: .text
 * Alias symbol indices: 18234
 * Status: analysis listing
 */

00481714 <_ZN22RandomEncounterManagerD2Ev>:
  481714:	e92d4070 	push	{r4, r5, r6, lr}
  481718:	e59f505c 	ldr	r5, [pc, #92]	; 48177c <_ZN22RandomEncounterManagerD2Ev+0x68>
  48171c:	e59f605c 	ldr	r6, [pc, #92]	; 481780 <_ZN22RandomEncounterManagerD2Ev+0x6c>
  481720:	e1a04000 	mov	r4, r0
  481724:	e08f5005 	add	r5, pc, r5
  481728:	e59f3054 	ldr	r3, [pc, #84]	; 481784 <_ZN22RandomEncounterManagerD2Ev+0x70>
  48172c:	e7952006 	ldr	r2, [r5, r6]
  481730:	e7953003 	ldr	r3, [r5, r3]
  481734:	e2833008 	add	r3, r3, #8	; 0x8
  481738:	e5803000 	str	r3, [r0]
  48173c:	e5923000 	ldr	r3, [r2]
  481740:	e3530000 	cmp	r3, #0	; 0x0
  481744:	0a000003 	beq	481758 <_ZN22RandomEncounterManagerD2Ev+0x44>
  481748:	e1a00003 	mov	r0, r3
  48174c:	e5933000 	ldr	r3, [r3]
  481750:	e1a0e00f 	mov	lr, pc
  481754:	e593f004 	ldr	pc, [r3, #4]
  481758:	e7953006 	ldr	r3, [r5, r6]
  48175c:	e3a01000 	mov	r1, #0	; 0x0
  481760:	e5831000 	str	r1, [r3]
  481764:	e5940014 	ldr	r0, [r4, #20]
  481768:	e1500001 	cmp	r0, r1
  48176c:	0a000000 	beq	481774 <_ZN22RandomEncounterManagerD2Ev+0x60>
  481770:	ebfc2b02 	bl	38c380 <_Z10CustomFreePvi>
  481774:	e1a00004 	mov	r0, r4
  481778:	e8bd8070 	pop	{r4, r5, r6, pc}
  48177c:	00a03d80 	.word	0x00a03d80
  481780:	00003444 	.word	0x00003444
  481784:	000017f4 	.word	0x000017f4
