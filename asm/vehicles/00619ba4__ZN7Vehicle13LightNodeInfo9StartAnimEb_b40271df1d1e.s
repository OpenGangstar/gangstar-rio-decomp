/* _ZN7Vehicle13LightNodeInfo9StartAnimEb
 * Vehicle::LightNodeInfo::StartAnim(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7522
 * Address: 0x00619ba4  Size: 0x11c
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 7522
 * Status: analysis listing
 */

00619ba4 <_ZN7Vehicle13LightNodeInfo9StartAnimEb>:
  619ba4:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  619ba8:	e1a06000 	mov	r6, r0
  619bac:	e24dd008 	sub	sp, sp, #8	; 0x8
  619bb0:	e1a07001 	mov	r7, r1
  619bb4:	e59f80f8 	ldr	r8, [pc, #248]	; 619cb4 <_ZN7Vehicle13LightNodeInfo9StartAnimEb+0x110>
  619bb8:	e3a01001 	mov	r1, #1	; 0x1
  619bbc:	e59fa0f4 	ldr	sl, [pc, #244]	; 619cb8 <_ZN7Vehicle13LightNodeInfo9StartAnimEb+0x114>
  619bc0:	ebffff58 	bl	619928 <_ZN7Vehicle13LightNodeInfo6EnableEb>
  619bc4:	e59f90f0 	ldr	r9, [pc, #240]	; 619cbc <_ZN7Vehicle13LightNodeInfo9StartAnimEb+0x118>
  619bc8:	e1a0400d 	mov	r4, sp
  619bcc:	e596300c 	ldr	r3, [r6, #12]
  619bd0:	e28d5004 	add	r5, sp, #4	; 0x4
  619bd4:	e5966018 	ldr	r6, [r6, #24]
  619bd8:	e08f8008 	add	r8, pc, r8
  619bdc:	e08fa00a 	add	sl, pc, sl
  619be0:	e08f9009 	add	r9, pc, r9
  619be4:	e58d3004 	str	r3, [sp, #4]
  619be8:	e58d6000 	str	r6, [sp]
  619bec:	e3560000 	cmp	r6, #0	; 0x0
  619bf0:	0a000023 	beq	619c84 <_ZN7Vehicle13LightNodeInfo9StartAnimEb+0xe0>
  619bf4:	e1a00006 	mov	r0, r6
  619bf8:	eb01faa3 	bl	69868c <_ZNK6glitch5scene10ISceneNode12getAnimatorsEv>
  619bfc:	e5903000 	ldr	r3, [r0]
  619c00:	e1530000 	cmp	r3, r0
  619c04:	0a00001e 	beq	619c84 <_ZN7Vehicle13LightNodeInfo9StartAnimEb+0xe0>
  619c08:	e5933000 	ldr	r3, [r3]
  619c0c:	e1500003 	cmp	r0, r3
  619c10:	1afffffc 	bne	619c08 <_ZN7Vehicle13LightNodeInfo9StartAnimEb+0x64>
  619c14:	e1a00006 	mov	r0, r6
  619c18:	eb01fa9b 	bl	69868c <_ZNK6glitch5scene10ISceneNode12getAnimatorsEv>
  619c1c:	e5906000 	ldr	r6, [r0]
  619c20:	e5963008 	ldr	r3, [r6, #8]
  619c24:	e3530000 	cmp	r3, #0	; 0x0
  619c28:	0a00001a 	beq	619c98 <_ZN7Vehicle13LightNodeInfo9StartAnimEb+0xf4>
  619c2c:	e1a00003 	mov	r0, r3
  619c30:	e5933000 	ldr	r3, [r3]
  619c34:	e1a0e00f 	mov	lr, pc
  619c38:	e593f044 	ldr	pc, [r3, #68]
  619c3c:	e5906000 	ldr	r6, [r0]
  619c40:	e3560000 	cmp	r6, #0	; 0x0
  619c44:	0a00000e 	beq	619c84 <_ZN7Vehicle13LightNodeInfo9StartAnimEb+0xe0>
  619c48:	e1a00006 	mov	r0, r6
  619c4c:	e1a01007 	mov	r1, r7
  619c50:	e5963000 	ldr	r3, [r6]
  619c54:	e1a0e00f 	mov	lr, pc
  619c58:	e593f044 	ldr	pc, [r3, #68]
  619c5c:	e1a00006 	mov	r0, r6
  619c60:	e5961010 	ldr	r1, [r6, #16]
  619c64:	e5963000 	ldr	r3, [r6]
  619c68:	e1a0e00f 	mov	lr, pc
  619c6c:	e593f010 	ldr	pc, [r3, #16]
  619c70:	e1a00006 	mov	r0, r6
  619c74:	e5963000 	ldr	r3, [r6]
  619c78:	e3a015fe 	mov	r1, #1065353216	; 0x3f800000
  619c7c:	e1a0e00f 	mov	lr, pc
  619c80:	e593f04c 	ldr	pc, [r3, #76]
  619c84:	e1540005 	cmp	r4, r5
  619c88:	15b46004 	ldrne	r6, [r4, #4]!
  619c8c:	1affffd6 	bne	619bec <_ZN7Vehicle13LightNodeInfo9StartAnimEb+0x48>
  619c90:	e28dd008 	add	sp, sp, #8	; 0x8
  619c94:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  619c98:	e1a03009 	mov	r3, r9
  619c9c:	e1a00008 	mov	r0, r8
  619ca0:	e3a010a6 	mov	r1, #166	; 0xa6
  619ca4:	e1a0200a 	mov	r2, sl
  619ca8:	ebf55db4 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  619cac:	e5963008 	ldr	r3, [r6, #8]
  619cb0:	eaffffdd 	b	619c2c <_ZN7Vehicle13LightNodeInfo9StartAnimEb+0x88>
  619cb4:	007101bc 	.word	0x007101bc
  619cb8:	0073c24c 	.word	0x0073c24c
  619cbc:	007101f0 	.word	0x007101f0
