/* _ZNK5World19AreCollisionsLoadedEv
 * World::AreCollisionsLoaded() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20992
 * Address: 0x003efac4  Size: 0x100
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:World; source candidate from embedded path
 * Source file candidate: World.cpp
 * Section: .text
 * Alias symbol indices: 20992
 * Status: analysis listing
 */

003efac4 <_ZNK5World19AreCollisionsLoadedEv>:
  3efac4:	e92d4ff8 	push	{r3, r4, r5, r6, r7, r8, r9, sl, fp, lr}
  3efac8:	e5902018 	ldr	r2, [r0, #24]
  3efacc:	e1a07000 	mov	r7, r0
  3efad0:	e3520000 	cmp	r2, #0	; 0x0
  3efad4:	0a000035 	beq	3efbb0 <_ZNK5World19AreCollisionsLoadedEv+0xec>
  3efad8:	e59fa0d8 	ldr	sl, [pc, #216]	; 3efbb8 <_ZNK5World19AreCollisionsLoadedEv+0xf4>
  3efadc:	e3a03000 	mov	r3, #0	; 0x0
  3efae0:	e59f90d4 	ldr	r9, [pc, #212]	; 3efbbc <_ZNK5World19AreCollisionsLoadedEv+0xf8>
  3efae4:	e1a05003 	mov	r5, r3
  3efae8:	e59fb0d0 	ldr	fp, [pc, #208]	; 3efbc0 <_ZNK5World19AreCollisionsLoadedEv+0xfc>
  3efaec:	e08fa00a 	add	sl, pc, sl
  3efaf0:	e08f9009 	add	r9, pc, r9
  3efaf4:	e3a08f4f 	mov	r8, #316	; 0x13c
  3efaf8:	e08fb00b 	add	fp, pc, fp
  3efafc:	ea00000b 	b	3efb30 <_ZNK5World19AreCollisionsLoadedEv+0x6c>
  3efb00:	e5940020 	ldr	r0, [r4, #32]
  3efb04:	e3500000 	cmp	r0, #0	; 0x0
  3efb08:	0a00001c 	beq	3efb80 <_ZNK5World19AreCollisionsLoadedEv+0xbc>
  3efb0c:	e2800010 	add	r0, r0, #16	; 0x10
  3efb10:	eb142dd3 	bl	8fb264 <_ZN3glf5Mutex6UnlockEv>
  3efb14:	e3560000 	cmp	r6, #0	; 0x0
  3efb18:	0a000022 	beq	3efba8 <_ZNK5World19AreCollisionsLoadedEv+0xe4>
  3efb1c:	e5972018 	ldr	r2, [r7, #24]
  3efb20:	e2855001 	add	r5, r5, #1	; 0x1
  3efb24:	e1550002 	cmp	r5, r2
  3efb28:	e1a03005 	mov	r3, r5
  3efb2c:	2a00001f 	bcs	3efbb0 <_ZNK5World19AreCollisionsLoadedEv+0xec>
  3efb30:	e597401c 	ldr	r4, [r7, #28]
  3efb34:	e3a06000 	mov	r6, #0	; 0x0
  3efb38:	e0244398 	mla	r4, r8, r3, r4
  3efb3c:	e5943020 	ldr	r3, [r4, #32]
  3efb40:	e1530006 	cmp	r3, r6
  3efb44:	e2830010 	add	r0, r3, #16	; 0x10
  3efb48:	0afffff4 	beq	3efb20 <_ZNK5World19AreCollisionsLoadedEv+0x5c>
  3efb4c:	eb142dbc 	bl	8fb244 <_ZN3glf5Mutex4LockEv>
  3efb50:	e594208c 	ldr	r2, [r4, #140]
  3efb54:	e594307c 	ldr	r3, [r4, #124]
  3efb58:	e1520003 	cmp	r2, r3
  3efb5c:	1affffe7 	bne	3efb00 <_ZNK5World19AreCollisionsLoadedEv+0x3c>
  3efb60:	e59460b4 	ldr	r6, [r4, #180]
  3efb64:	e59430a4 	ldr	r3, [r4, #164]
  3efb68:	e5940020 	ldr	r0, [r4, #32]
  3efb6c:	e1560003 	cmp	r6, r3
  3efb70:	13a06000 	movne	r6, #0	; 0x0
  3efb74:	03a06001 	moveq	r6, #1	; 0x1
  3efb78:	e3500000 	cmp	r0, #0	; 0x0
  3efb7c:	1affffe2 	bne	3efb0c <_ZNK5World19AreCollisionsLoadedEv+0x48>
  3efb80:	e1a0000a 	mov	r0, sl
  3efb84:	e3a010a6 	mov	r1, #166	; 0xa6
  3efb88:	e1a02009 	mov	r2, r9
  3efb8c:	e1a0300b 	mov	r3, fp
  3efb90:	ebfe05fa 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3efb94:	e5940020 	ldr	r0, [r4, #32]
  3efb98:	e2800010 	add	r0, r0, #16	; 0x10
  3efb9c:	eb142db0 	bl	8fb264 <_ZN3glf5Mutex6UnlockEv>
  3efba0:	e3560000 	cmp	r6, #0	; 0x0
  3efba4:	1affffdc 	bne	3efb1c <_ZNK5World19AreCollisionsLoadedEv+0x58>
  3efba8:	e1a00006 	mov	r0, r6
  3efbac:	e8bd8ff8 	pop	{r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}
  3efbb0:	e3a00001 	mov	r0, #1	; 0x1
  3efbb4:	e8bd8ff8 	pop	{r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}
  3efbb8:	0093a2a8 	.word	0x0093a2a8
  3efbbc:	009430c4 	.word	0x009430c4
  3efbc0:	0093a2d8 	.word	0x0093a2d8
