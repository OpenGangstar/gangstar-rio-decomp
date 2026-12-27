/* _ZN17SceneAnimationSet18getColladaDatabaseEiPKc
 * SceneAnimationSet::getColladaDatabase(int, char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35145
 * Address: 0x004ced90  Size: 0xc4
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:SceneAnimationSet; source candidate from embedded path
 * Source file candidate: SceneAnimationSet.cpp
 * Section: .text
 * Alias symbol indices: 35145
 * Status: analysis listing
 */

004ced90 <_ZN17SceneAnimationSet18getColladaDatabaseEiPKc>:
  4ced90:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  4ced94:	e59f40b0 	ldr	r4, [pc, #176]	; 4cee4c <_ZN17SceneAnimationSet18getColladaDatabaseEiPKc+0xbc>
  4ced98:	e59f70b0 	ldr	r7, [pc, #176]	; 4cee50 <_ZN17SceneAnimationSet18getColladaDatabaseEiPKc+0xc0>
  4ced9c:	e1a06100 	lsl	r6, r0, #2
  4ceda0:	e08f4004 	add	r4, pc, r4
  4ceda4:	e0862000 	add	r2, r6, r0
  4ceda8:	e24dd02c 	sub	sp, sp, #44	; 0x2c
  4cedac:	e1a05000 	mov	r5, r0
  4cedb0:	e7943007 	ldr	r3, [r4, r7]
  4cedb4:	e7932102 	ldr	r2, [r3, r2, lsl #2]
  4cedb8:	e3520000 	cmp	r2, #0	; 0x0
  4cedbc:	0a000003 	beq	4cedd0 <_ZN17SceneAnimationSet18getColladaDatabaseEiPKc+0x40>
  4cedc0:	e0865005 	add	r5, r6, r5
  4cedc4:	e0830105 	add	r0, r3, r5, lsl #2
  4cedc8:	e28dd02c 	add	sp, sp, #44	; 0x2c
  4cedcc:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
  4cedd0:	e28d8014 	add	r8, sp, #20	; 0x14
  4cedd4:	e1a00008 	mov	r0, r8
  4cedd8:	eb0b8899 	bl	7b1044 <_ZN6glitch7collada16CColladaDatabaseC1EPKcPNS0_15CColladaFactoryE>
  4ceddc:	e59d0014 	ldr	r0, [sp, #20]
  4cede0:	e3500000 	cmp	r0, #0	; 0x0
  4cede4:	e58d0000 	str	r0, [sp]
  4cede8:	0a000002 	beq	4cedf8 <_ZN17SceneAnimationSet18getColladaDatabaseEiPKc+0x68>
  4cedec:	e2800004 	add	r0, r0, #4	; 0x4
  4cedf0:	e3a01001 	mov	r1, #1	; 0x1
  4cedf4:	ebfadf91 	bl	386c40 <__aeabi_uwrite8+0x610>
  4cedf8:	e7942007 	ldr	r2, [r4, r7]
  4cedfc:	e0861005 	add	r1, r6, r5
  4cee00:	e3a03000 	mov	r3, #0	; 0x0
  4cee04:	e59da000 	ldr	sl, [sp]
  4cee08:	e58d3010 	str	r3, [sp, #16]
  4cee0c:	e082c101 	add	ip, r2, r1, lsl #2
  4cee10:	e792e101 	ldr	lr, [r2, r1, lsl #2]
  4cee14:	e1a0000d 	mov	r0, sp
  4cee18:	e782a101 	str	sl, [r2, r1, lsl #2]
  4cee1c:	e58d3008 	str	r3, [sp, #8]
  4cee20:	e58de000 	str	lr, [sp]
  4cee24:	e58d300c 	str	r3, [sp, #12]
  4cee28:	e59c3004 	ldr	r3, [ip, #4]
  4cee2c:	e58d3004 	str	r3, [sp, #4]
  4cee30:	e59d3018 	ldr	r3, [sp, #24]
  4cee34:	e58c3004 	str	r3, [ip, #4]
  4cee38:	eb0b89c7 	bl	7b155c <_ZN6glitch7collada16CColladaDatabaseD1Ev>
  4cee3c:	e1a00008 	mov	r0, r8
  4cee40:	eb0b89c5 	bl	7b155c <_ZN6glitch7collada16CColladaDatabaseD1Ev>
  4cee44:	e7943007 	ldr	r3, [r4, r7]
  4cee48:	eaffffdc 	b	4cedc0 <_ZN17SceneAnimationSet18getColladaDatabaseEiPKc+0x30>
  4cee4c:	009b6704 	.word	0x009b6704
  4cee50:	000011c0 	.word	0x000011c0
