/* _ZN11LevelObject4showEb
 * LevelObject::show(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11180
 * Address: 0x0038a898  Size: 0x60
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:LevelObject; source candidate from embedded path
 * Source file candidate: LevelObject.cpp
 * Section: .text
 * Alias symbol indices: 11180
 * Status: analysis listing
 */

0038a898 <_ZN11LevelObject4showEb>:
  38a898:	e92d4010 	push	{r4, lr}
  38a89c:	e5903024 	ldr	r3, [r0, #36]
  38a8a0:	e1a04000 	mov	r4, r0
  38a8a4:	e3530000 	cmp	r3, #0	; 0x0
  38a8a8:	0a000005 	beq	38a8c4 <_ZN11LevelObject4showEb+0x2c>
  38a8ac:	e1a00003 	mov	r0, r3
  38a8b0:	e3a01001 	mov	r1, #1	; 0x1
  38a8b4:	e5933000 	ldr	r3, [r3]
  38a8b8:	e1a0e00f 	mov	lr, pc
  38a8bc:	e593f054 	ldr	pc, [r3, #84]
  38a8c0:	e8bd8010 	pop	{r4, pc}
  38a8c4:	e59f0020 	ldr	r0, [pc, #32]	; 38a8ec <_ZN11LevelObject4showEb+0x54>
  38a8c8:	e3a010a6 	mov	r1, #166	; 0xa6
  38a8cc:	e59f201c 	ldr	r2, [pc, #28]	; 38a8f0 <_ZN11LevelObject4showEb+0x58>
  38a8d0:	e59f301c 	ldr	r3, [pc, #28]	; 38a8f4 <_ZN11LevelObject4showEb+0x5c>
  38a8d4:	e08f0000 	add	r0, pc, r0
  38a8d8:	e08f2002 	add	r2, pc, r2
  38a8dc:	e08f3003 	add	r3, pc, r3
  38a8e0:	ebff9aa6 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  38a8e4:	e5943024 	ldr	r3, [r4, #36]
  38a8e8:	eaffffef 	b	38a8ac <_ZN11LevelObject4showEb+0x14>
  38a8ec:	0099f4c0 	.word	0x0099f4c0
  38a8f0:	009a4528 	.word	0x009a4528
  38a8f4:	0099f4f4 	.word	0x0099f4f4
