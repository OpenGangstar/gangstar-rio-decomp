/* _ZN22RandomEncounterManagerD1Ev
 * RandomEncounterManager::~RandomEncounterManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16461
 * Address: 0x00481788  Size: 0x74
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:RandomEncounterManager; source candidate from embedded path
 * Source file candidate: RandomEncounterManager.cpp
 * Section: .text
 * Alias symbol indices: 16461
 * Status: analysis listing
 */

00481788 <_ZN22RandomEncounterManagerD1Ev>:
  481788:	e92d4070 	push	{r4, r5, r6, lr}
  48178c:	e59f505c 	ldr	r5, [pc, #92]	; 4817f0 <_ZN22RandomEncounterManagerD1Ev+0x68>
  481790:	e59f605c 	ldr	r6, [pc, #92]	; 4817f4 <_ZN22RandomEncounterManagerD1Ev+0x6c>
  481794:	e1a04000 	mov	r4, r0
  481798:	e08f5005 	add	r5, pc, r5
  48179c:	e59f3054 	ldr	r3, [pc, #84]	; 4817f8 <_ZN22RandomEncounterManagerD1Ev+0x70>
  4817a0:	e7952006 	ldr	r2, [r5, r6]
  4817a4:	e7953003 	ldr	r3, [r5, r3]
  4817a8:	e2833008 	add	r3, r3, #8	; 0x8
  4817ac:	e5803000 	str	r3, [r0]
  4817b0:	e5923000 	ldr	r3, [r2]
  4817b4:	e3530000 	cmp	r3, #0	; 0x0
  4817b8:	0a000003 	beq	4817cc <_ZN22RandomEncounterManagerD1Ev+0x44>
  4817bc:	e1a00003 	mov	r0, r3
  4817c0:	e5933000 	ldr	r3, [r3]
  4817c4:	e1a0e00f 	mov	lr, pc
  4817c8:	e593f004 	ldr	pc, [r3, #4]
  4817cc:	e7953006 	ldr	r3, [r5, r6]
  4817d0:	e3a01000 	mov	r1, #0	; 0x0
  4817d4:	e5831000 	str	r1, [r3]
  4817d8:	e5940014 	ldr	r0, [r4, #20]
  4817dc:	e1500001 	cmp	r0, r1
  4817e0:	0a000000 	beq	4817e8 <_ZN22RandomEncounterManagerD1Ev+0x60>
  4817e4:	ebfc2ae5 	bl	38c380 <_Z10CustomFreePvi>
  4817e8:	e1a00004 	mov	r0, r4
  4817ec:	e8bd8070 	pop	{r4, r5, r6, pc}
  4817f0:	00a03d0c 	.word	0x00a03d0c
  4817f4:	00003444 	.word	0x00003444
  4817f8:	000017f4 	.word	0x000017f4
