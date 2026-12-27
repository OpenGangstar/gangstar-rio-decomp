/* _ZN11LevelObject4hideEb
 * LevelObject::hide(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14774
 * Address: 0x0038a838  Size: 0x60
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:LevelObject; source candidate from embedded path
 * Source file candidate: LevelObject.cpp
 * Section: .text
 * Alias symbol indices: 14774
 * Status: analysis listing
 */

0038a838 <_ZN11LevelObject4hideEb>:
  38a838:	e92d4010 	push	{r4, lr}
  38a83c:	e5903024 	ldr	r3, [r0, #36]
  38a840:	e1a04000 	mov	r4, r0
  38a844:	e3530000 	cmp	r3, #0	; 0x0
  38a848:	0a000005 	beq	38a864 <_ZN11LevelObject4hideEb+0x2c>
  38a84c:	e1a00003 	mov	r0, r3
  38a850:	e3a01000 	mov	r1, #0	; 0x0
  38a854:	e5933000 	ldr	r3, [r3]
  38a858:	e1a0e00f 	mov	lr, pc
  38a85c:	e593f054 	ldr	pc, [r3, #84]
  38a860:	e8bd8010 	pop	{r4, pc}
  38a864:	e59f0020 	ldr	r0, [pc, #32]	; 38a88c <_ZN11LevelObject4hideEb+0x54>
  38a868:	e3a010a6 	mov	r1, #166	; 0xa6
  38a86c:	e59f201c 	ldr	r2, [pc, #28]	; 38a890 <_ZN11LevelObject4hideEb+0x58>
  38a870:	e59f301c 	ldr	r3, [pc, #28]	; 38a894 <_ZN11LevelObject4hideEb+0x5c>
  38a874:	e08f0000 	add	r0, pc, r0
  38a878:	e08f2002 	add	r2, pc, r2
  38a87c:	e08f3003 	add	r3, pc, r3
  38a880:	ebff9abe 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  38a884:	e5943024 	ldr	r3, [r4, #36]
  38a888:	eaffffef 	b	38a84c <_ZN11LevelObject4hideEb+0x14>
  38a88c:	0099f520 	.word	0x0099f520
  38a890:	009a4588 	.word	0x009a4588
  38a894:	0099f554 	.word	0x0099f554
