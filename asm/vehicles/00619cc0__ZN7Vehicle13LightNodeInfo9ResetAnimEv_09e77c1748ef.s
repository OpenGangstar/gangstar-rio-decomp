/* _ZN7Vehicle13LightNodeInfo9ResetAnimEv
 * Vehicle::LightNodeInfo::ResetAnim()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26408
 * Address: 0x00619cc0  Size: 0x10c
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 26408
 * Status: analysis listing
 */

00619cc0 <_ZN7Vehicle13LightNodeInfo9ResetAnimEv>:
  619cc0:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  619cc4:	e59f70f4 	ldr	r7, [pc, #244]	; 619dc0 <_ZN7Vehicle13LightNodeInfo9ResetAnimEv+0x100>
  619cc8:	e59f80f4 	ldr	r8, [pc, #244]	; 619dc4 <_ZN7Vehicle13LightNodeInfo9ResetAnimEv+0x104>
  619ccc:	e24dd00c 	sub	sp, sp, #12	; 0xc
  619cd0:	e59fa0f0 	ldr	sl, [pc, #240]	; 619dc8 <_ZN7Vehicle13LightNodeInfo9ResetAnimEv+0x108>
  619cd4:	e1a0400d 	mov	r4, sp
  619cd8:	e590300c 	ldr	r3, [r0, #12]
  619cdc:	e08f7007 	add	r7, pc, r7
  619ce0:	e5906018 	ldr	r6, [r0, #24]
  619ce4:	e08f8008 	add	r8, pc, r8
  619ce8:	e08fa00a 	add	sl, pc, sl
  619cec:	e28d5004 	add	r5, sp, #4	; 0x4
  619cf0:	e58d3004 	str	r3, [sp, #4]
  619cf4:	e58d6000 	str	r6, [sp]
  619cf8:	e3560000 	cmp	r6, #0	; 0x0
  619cfc:	0a000023 	beq	619d90 <_ZN7Vehicle13LightNodeInfo9ResetAnimEv+0xd0>
  619d00:	e1a00006 	mov	r0, r6
  619d04:	eb01fa60 	bl	69868c <_ZNK6glitch5scene10ISceneNode12getAnimatorsEv>
  619d08:	e5903000 	ldr	r3, [r0]
  619d0c:	e1530000 	cmp	r3, r0
  619d10:	0a00001e 	beq	619d90 <_ZN7Vehicle13LightNodeInfo9ResetAnimEv+0xd0>
  619d14:	e5933000 	ldr	r3, [r3]
  619d18:	e1500003 	cmp	r0, r3
  619d1c:	1afffffc 	bne	619d14 <_ZN7Vehicle13LightNodeInfo9ResetAnimEv+0x54>
  619d20:	e1a00006 	mov	r0, r6
  619d24:	eb01fa58 	bl	69868c <_ZNK6glitch5scene10ISceneNode12getAnimatorsEv>
  619d28:	e5906000 	ldr	r6, [r0]
  619d2c:	e5963008 	ldr	r3, [r6, #8]
  619d30:	e3530000 	cmp	r3, #0	; 0x0
  619d34:	0a00001a 	beq	619da4 <_ZN7Vehicle13LightNodeInfo9ResetAnimEv+0xe4>
  619d38:	e1a00003 	mov	r0, r3
  619d3c:	e5933000 	ldr	r3, [r3]
  619d40:	e1a0e00f 	mov	lr, pc
  619d44:	e593f044 	ldr	pc, [r3, #68]
  619d48:	e5906000 	ldr	r6, [r0]
  619d4c:	e3560000 	cmp	r6, #0	; 0x0
  619d50:	0a00000e 	beq	619d90 <_ZN7Vehicle13LightNodeInfo9ResetAnimEv+0xd0>
  619d54:	e1a00006 	mov	r0, r6
  619d58:	e3a01000 	mov	r1, #0	; 0x0
  619d5c:	e5963000 	ldr	r3, [r6]
  619d60:	e1a0e00f 	mov	lr, pc
  619d64:	e593f044 	ldr	pc, [r3, #68]
  619d68:	e1a00006 	mov	r0, r6
  619d6c:	e5961010 	ldr	r1, [r6, #16]
  619d70:	e5963000 	ldr	r3, [r6]
  619d74:	e1a0e00f 	mov	lr, pc
  619d78:	e593f010 	ldr	pc, [r3, #16]
  619d7c:	e1a00006 	mov	r0, r6
  619d80:	e5963000 	ldr	r3, [r6]
  619d84:	e3a01000 	mov	r1, #0	; 0x0
  619d88:	e1a0e00f 	mov	lr, pc
  619d8c:	e593f04c 	ldr	pc, [r3, #76]
  619d90:	e1540005 	cmp	r4, r5
  619d94:	15b46004 	ldrne	r6, [r4, #4]!
  619d98:	1affffd6 	bne	619cf8 <_ZN7Vehicle13LightNodeInfo9ResetAnimEv+0x38>
  619d9c:	e28dd00c 	add	sp, sp, #12	; 0xc
  619da0:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
  619da4:	e1a0300a 	mov	r3, sl
  619da8:	e1a00007 	mov	r0, r7
  619dac:	e3a010a6 	mov	r1, #166	; 0xa6
  619db0:	e1a02008 	mov	r2, r8
  619db4:	ebf55d71 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  619db8:	e5963008 	ldr	r3, [r6, #8]
  619dbc:	eaffffdd 	b	619d38 <_ZN7Vehicle13LightNodeInfo9ResetAnimEv+0x78>
  619dc0:	007100b8 	.word	0x007100b8
  619dc4:	0073c144 	.word	0x0073c144
  619dc8:	007100e8 	.word	0x007100e8
