/* _ZN5World6UnloadEv
 * World::Unload()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3899
 * Address: 0x003efcdc  Size: 0xa4
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:World; source candidate from embedded path
 * Source file candidate: World.cpp
 * Section: .text
 * Alias symbol indices: 3899
 * Status: analysis listing
 */

003efcdc <_ZN5World6UnloadEv>:
  3efcdc:	e92d4070 	push	{r4, r5, r6, lr}
  3efce0:	e590301c 	ldr	r3, [r0, #28]
  3efce4:	e59f608c 	ldr	r6, [pc, #140]	; 3efd78 <_ZN5World6UnloadEv+0x9c>
  3efce8:	e1a05000 	mov	r5, r0
  3efcec:	e3530000 	cmp	r3, #0	; 0x0
  3efcf0:	e08f6006 	add	r6, pc, r6
  3efcf4:	0a000010 	beq	3efd3c <_ZN5World6UnloadEv+0x60>
  3efcf8:	e5132004 	ldr	r2, [r3, #-4]
  3efcfc:	e3a00f4f 	mov	r0, #316	; 0x13c
  3efd00:	e0203290 	mla	r0, r0, r2, r3
  3efd04:	e1530000 	cmp	r3, r0
  3efd08:	1a000001 	bne	3efd14 <_ZN5World6UnloadEv+0x38>
  3efd0c:	ea000008 	b	3efd34 <_ZN5World6UnloadEv+0x58>
  3efd10:	e1a00004 	mov	r0, r4
  3efd14:	e2404f4f 	sub	r4, r0, #316	; 0x13c
  3efd18:	e510313c 	ldr	r3, [r0, #-316]
  3efd1c:	e1a00004 	mov	r0, r4
  3efd20:	e1a0e00f 	mov	lr, pc
  3efd24:	e593f000 	ldr	pc, [r3]
  3efd28:	e595001c 	ldr	r0, [r5, #28]
  3efd2c:	e1500004 	cmp	r0, r4
  3efd30:	1afffff6 	bne	3efd10 <_ZN5World6UnloadEv+0x34>
  3efd34:	e2400008 	sub	r0, r0, #8	; 0x8
  3efd38:	ebfe724b 	bl	38c66c <_ZdaPv>
  3efd3c:	e59f4038 	ldr	r4, [pc, #56]	; 3efd7c <_ZN5World6UnloadEv+0xa0>
  3efd40:	e3a03000 	mov	r3, #0	; 0x0
  3efd44:	e585301c 	str	r3, [r5, #28]
  3efd48:	e7963004 	ldr	r3, [r6, r4]
  3efd4c:	e5933000 	ldr	r3, [r3]
  3efd50:	e3530000 	cmp	r3, #0	; 0x0
  3efd54:	0a000003 	beq	3efd68 <_ZN5World6UnloadEv+0x8c>
  3efd58:	e1a00003 	mov	r0, r3
  3efd5c:	e5933000 	ldr	r3, [r3]
  3efd60:	e1a0e00f 	mov	lr, pc
  3efd64:	e593f004 	ldr	pc, [r3, #4]
  3efd68:	e7963004 	ldr	r3, [r6, r4]
  3efd6c:	e3a02000 	mov	r2, #0	; 0x0
  3efd70:	e5832000 	str	r2, [r3]
  3efd74:	e8bd8070 	pop	{r4, r5, r6, pc}
  3efd78:	00a957b4 	.word	0x00a957b4
  3efd7c:	00000b2c 	.word	0x00000b2c
