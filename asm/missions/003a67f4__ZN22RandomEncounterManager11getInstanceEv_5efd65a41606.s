/* _ZN22RandomEncounterManager11getInstanceEv
 * RandomEncounterManager::getInstance()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17458
 * Address: 0x003a67f4  Size: 0x88
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:RandomEncounterManager; source candidate from embedded path
 * Source file candidate: RandomEncounterManager.cpp
 * Section: .text
 * Alias symbol indices: 17458
 * Status: analysis listing
 */

003a67f4 <_ZN22RandomEncounterManager11getInstanceEv>:
  3a67f4:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  3a67f8:	e59f4068 	ldr	r4, [pc, #104]	; 3a6868 <_ZN22RandomEncounterManager11getInstanceEv+0x74>
  3a67fc:	e59f3068 	ldr	r3, [pc, #104]	; 3a686c <_ZN22RandomEncounterManager11getInstanceEv+0x78>
  3a6800:	e08f4004 	add	r4, pc, r4
  3a6804:	e7946003 	ldr	r6, [r4, r3]
  3a6808:	e5963000 	ldr	r3, [r6]
  3a680c:	e3130001 	tst	r3, #1	; 0x1
  3a6810:	0a000002 	beq	3a6820 <_ZN22RandomEncounterManager11getInstanceEv+0x2c>
  3a6814:	e59f5054 	ldr	r5, [pc, #84]	; 3a6870 <_ZN22RandomEncounterManager11getInstanceEv+0x7c>
  3a6818:	e7940005 	ldr	r0, [r4, r5]
  3a681c:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  3a6820:	e1a00006 	mov	r0, r6
  3a6824:	ebff29a3 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  3a6828:	e3500000 	cmp	r0, #0	; 0x0
  3a682c:	0afffff8 	beq	3a6814 <_ZN22RandomEncounterManager11getInstanceEv+0x20>
  3a6830:	e59f5038 	ldr	r5, [pc, #56]	; 3a6870 <_ZN22RandomEncounterManager11getInstanceEv+0x7c>
  3a6834:	e7947005 	ldr	r7, [r4, r5]
  3a6838:	e1a00007 	mov	r0, r7
  3a683c:	eb036ba1 	bl	4816c8 <_ZN22RandomEncounterManagerC1Ev>
  3a6840:	e1a00006 	mov	r0, r6
  3a6844:	ebff2a49 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  3a6848:	e59f3024 	ldr	r3, [pc, #36]	; 3a6874 <_ZN22RandomEncounterManager11getInstanceEv+0x80>
  3a684c:	e1a00007 	mov	r0, r7
  3a6850:	e7941003 	ldr	r1, [r4, r3]
  3a6854:	e59f301c 	ldr	r3, [pc, #28]	; 3a6878 <_ZN22RandomEncounterManager11getInstanceEv+0x84>
  3a6858:	e7942003 	ldr	r2, [r4, r3]
  3a685c:	ebff286f 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  3a6860:	e7940005 	ldr	r0, [r4, r5]
  3a6864:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  3a6868:	00adeca4 	.word	0x00adeca4
  3a686c:	000016dc 	.word	0x000016dc
  3a6870:	00003804 	.word	0x00003804
  3a6874:	0000265c 	.word	0x0000265c
  3a6878:	00001838 	.word	0x00001838
