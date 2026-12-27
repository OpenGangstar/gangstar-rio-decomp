/* _ZN11LevelObject8onSetLodEh
 * LevelObject::onSetLod(unsigned char)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11006
 * Address: 0x003cdc44  Size: 0xcc
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:LevelObject; source candidate from embedded path
 * Source file candidate: LevelObject.cpp
 * Section: .text
 * Alias symbol indices: 11006
 * Status: analysis listing
 */

003cdc44 <_ZN11LevelObject8onSetLodEh>:
  3cdc44:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  3cdc48:	e1a07000 	mov	r7, r0
  3cdc4c:	e1a08001 	mov	r8, r1
  3cdc50:	ebff0e54 	bl	3915a8 <_Z9GetDevicev>
  3cdc54:	e5973058 	ldr	r3, [r7, #88]
  3cdc58:	e3530000 	cmp	r3, #0	; 0x0
  3cdc5c:	0a000024 	beq	3cdcf4 <_ZN11LevelObject8onSetLodEh+0xb0>
  3cdc60:	e0882088 	add	r2, r8, r8, lsl #1
  3cdc64:	e0831102 	add	r1, r3, r2, lsl #2
  3cdc68:	e7932102 	ldr	r2, [r3, r2, lsl #2]
  3cdc6c:	e5911004 	ldr	r1, [r1, #4]
  3cdc70:	e0622001 	rsb	r2, r2, r1
  3cdc74:	e1b02122 	lsrs	r2, r2, #2
  3cdc78:	0a00001f 	beq	3cdcfc <_ZN11LevelObject8onSetLodEh+0xb8>
  3cdc7c:	e3a05000 	mov	r5, #0	; 0x0
  3cdc80:	e1a0a005 	mov	sl, r5
  3cdc84:	e0831005 	add	r1, r3, r5
  3cdc88:	e7932005 	ldr	r2, [r3, r5]
  3cdc8c:	e5911004 	ldr	r1, [r1, #4]
  3cdc90:	e0621001 	rsb	r1, r2, r1
  3cdc94:	e1b01121 	lsrs	r1, r1, #2
  3cdc98:	0a000011 	beq	3cdce4 <_ZN11LevelObject8onSetLodEh+0xa0>
  3cdc9c:	e15a0008 	cmp	sl, r8
  3cdca0:	13a06000 	movne	r6, #0	; 0x0
  3cdca4:	03a06001 	moveq	r6, #1	; 0x1
  3cdca8:	e3a04000 	mov	r4, #0	; 0x0
  3cdcac:	e7923104 	ldr	r3, [r2, r4, lsl #2]
  3cdcb0:	e1a01006 	mov	r1, r6
  3cdcb4:	e2844001 	add	r4, r4, #1	; 0x1
  3cdcb8:	e1a00003 	mov	r0, r3
  3cdcbc:	e5933000 	ldr	r3, [r3]
  3cdcc0:	e1a0e00f 	mov	lr, pc
  3cdcc4:	e593f054 	ldr	pc, [r3, #84]
  3cdcc8:	e5973058 	ldr	r3, [r7, #88]
  3cdccc:	e0831005 	add	r1, r3, r5
  3cdcd0:	e7932005 	ldr	r2, [r3, r5]
  3cdcd4:	e5911004 	ldr	r1, [r1, #4]
  3cdcd8:	e0621001 	rsb	r1, r2, r1
  3cdcdc:	e1540141 	cmp	r4, r1, asr #2
  3cdce0:	3afffff1 	bcc	3cdcac <_ZN11LevelObject8onSetLodEh+0x68>
  3cdce4:	e28aa001 	add	sl, sl, #1	; 0x1
  3cdce8:	e285500c 	add	r5, r5, #12	; 0xc
  3cdcec:	e35a0006 	cmp	sl, #6	; 0x6
  3cdcf0:	1affffe3 	bne	3cdc84 <_ZN11LevelObject8onSetLodEh+0x40>
  3cdcf4:	e1a00008 	mov	r0, r8
  3cdcf8:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  3cdcfc:	e3580000 	cmp	r8, #0	; 0x0
  3cdd00:	0affffdd 	beq	3cdc7c <_ZN11LevelObject8onSetLodEh+0x38>
  3cdd04:	e2488001 	sub	r8, r8, #1	; 0x1
  3cdd08:	e6ef8078 	uxtb	r8, r8
  3cdd0c:	eaffffd3 	b	3cdc60 <_ZN11LevelObject8onSetLodEh+0x1c>
