/* _ZN8Airplane12startDrivingEv
 * Airplane::startDriving()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17542
 * Address: 0x004d4da8  Size: 0x158
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Airplane; source candidate from embedded path
 * Source file candidate: Airplane.cpp
 * Section: .text
 * Alias symbol indices: 17542
 * Status: analysis listing
 */

004d4da8 <_ZN8Airplane12startDrivingEv>:
  4d4da8:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  4d4dac:	e3a03001 	mov	r3, #1	; 0x1
  4d4db0:	e5803838 	str	r3, [r0, #2104]
  4d4db4:	e1a05000 	mov	r5, r0
  4d4db8:	ebfe3037 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  4d4dbc:	e59f4128 	ldr	r4, [pc, #296]	; 4d4eec <_ZN8Airplane12startDrivingEv+0x144>
  4d4dc0:	e08f4004 	add	r4, pc, r4
  4d4dc4:	e5903000 	ldr	r3, [r0]
  4d4dc8:	e3130001 	tst	r3, #1	; 0x1
  4d4dcc:	0a000004 	beq	4d4de4 <_ZN8Airplane12startDrivingEv+0x3c>
  4d4dd0:	e59f6118 	ldr	r6, [pc, #280]	; 4d4ef0 <_ZN8Airplane12startDrivingEv+0x148>
  4d4dd4:	e7943006 	ldr	r3, [r4, r6]
  4d4dd8:	e5d33000 	ldrb	r3, [r3]
  4d4ddc:	e3530000 	cmp	r3, #0	; 0x0
  4d4de0:	0a000002 	beq	4d4df0 <_ZN8Airplane12startDrivingEv+0x48>
  4d4de4:	e1a00005 	mov	r0, r5
  4d4de8:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  4d4dec:	ea052b09 	b	61fa18 <_ZN7Vehicle12startDrivingEv>
  4d4df0:	ebfaef8a 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  4d4df4:	eb0206c4 	bl	55690c <_ZNK13ScriptManager13isInCinematicEv>
  4d4df8:	e3500000 	cmp	r0, #0	; 0x0
  4d4dfc:	1afffff8 	bne	4d4de4 <_ZN8Airplane12startDrivingEv+0x3c>
  4d4e00:	e59537d0 	ldr	r3, [r5, #2000]
  4d4e04:	e3530000 	cmp	r3, #0	; 0x0
  4d4e08:	c59537dc 	ldrgt	r3, [r5, #2012]
  4d4e0c:	c5930000 	ldrgt	r0, [r3]
  4d4e10:	e59f30dc 	ldr	r3, [pc, #220]	; 4d4ef4 <_ZN8Airplane12startDrivingEv+0x14c>
  4d4e14:	e7943003 	ldr	r3, [r4, r3]
  4d4e18:	e5933000 	ldr	r3, [r3]
  4d4e1c:	e1530000 	cmp	r3, r0
  4d4e20:	1affffef 	bne	4d4de4 <_ZN8Airplane12startDrivingEv+0x3c>
  4d4e24:	e7943006 	ldr	r3, [r4, r6]
  4d4e28:	e3a02001 	mov	r2, #1	; 0x1
  4d4e2c:	e5c32000 	strb	r2, [r3]
  4d4e30:	ebfaeef5 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  4d4e34:	e5903004 	ldr	r3, [r0, #4]
  4d4e38:	e3530000 	cmp	r3, #0	; 0x0
  4d4e3c:	0affffe8 	beq	4d4de4 <_ZN8Airplane12startDrivingEv+0x3c>
  4d4e40:	e59f30b0 	ldr	r3, [pc, #176]	; 4d4ef8 <_ZN8Airplane12startDrivingEv+0x150>
  4d4e44:	e7943003 	ldr	r3, [r4, r3]
  4d4e48:	e5930000 	ldr	r0, [r3]
  4d4e4c:	ebfaf2b7 	bl	391930 <_ZN11Application18getPowerAConnectedEv>
  4d4e50:	e3500000 	cmp	r0, #0	; 0x0
  4d4e54:	1a000007 	bne	4d4e78 <_ZN8Airplane12startDrivingEv+0xd0>
  4d4e58:	e59f609c 	ldr	r6, [pc, #156]	; 4d4efc <_ZN8Airplane12startDrivingEv+0x154>
  4d4e5c:	e7943006 	ldr	r3, [r4, r6]
  4d4e60:	e5d37000 	ldrb	r7, [r3]
  4d4e64:	e3570000 	cmp	r7, #0	; 0x0
  4d4e68:	0a00000b 	beq	4d4e9c <_ZN8Airplane12startDrivingEv+0xf4>
  4d4e6c:	e3a02000 	mov	r2, #0	; 0x0
  4d4e70:	e5c32000 	strb	r2, [r3]
  4d4e74:	eaffffda 	b	4d4de4 <_ZN8Airplane12startDrivingEv+0x3c>
  4d4e78:	ebfaeee3 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  4d4e7c:	e59f6078 	ldr	r6, [pc, #120]	; 4d4efc <_ZN8Airplane12startDrivingEv+0x154>
  4d4e80:	e3a03000 	mov	r3, #0	; 0x0
  4d4e84:	e303110e 	movw	r1, #12558	; 0x310e
  4d4e88:	e3032276 	movw	r2, #12918	; 0x3276
  4d4e8c:	e5900004 	ldr	r0, [r0, #4]
  4d4e90:	eb03a502 	bl	5be2a0 <_ZN16InGameTextLayout12showTutorialEiii>
  4d4e94:	e7943006 	ldr	r3, [r4, r6]
  4d4e98:	eafffff3 	b	4d4e6c <_ZN8Airplane12startDrivingEv+0xc4>
  4d4e9c:	ebfa8126 	bl	37533c <_ZN3glf3App11GetInstanceEv>
  4d4ea0:	ebfa8155 	bl	3753fc <_ZNK3glf3App8isXperiaEv>
  4d4ea4:	e2508000 	subs	r8, r0, #0	; 0x0
  4d4ea8:	0a000007 	beq	4d4ecc <_ZN8Airplane12startDrivingEv+0x124>
  4d4eac:	ebfaeed6 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  4d4eb0:	e1a03007 	mov	r3, r7
  4d4eb4:	e303110e 	movw	r1, #12558	; 0x310e
  4d4eb8:	e303225a 	movw	r2, #12890	; 0x325a
  4d4ebc:	e5900004 	ldr	r0, [r0, #4]
  4d4ec0:	eb03a4f6 	bl	5be2a0 <_ZN16InGameTextLayout12showTutorialEiii>
  4d4ec4:	e7943006 	ldr	r3, [r4, r6]
  4d4ec8:	eaffffe7 	b	4d4e6c <_ZN8Airplane12startDrivingEv+0xc4>
  4d4ecc:	ebfaeece 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  4d4ed0:	e1a03008 	mov	r3, r8
  4d4ed4:	e303110e 	movw	r1, #12558	; 0x310e
  4d4ed8:	e303210f 	movw	r2, #12559	; 0x310f
  4d4edc:	e5900004 	ldr	r0, [r0, #4]
  4d4ee0:	eb03a4ee 	bl	5be2a0 <_ZN16InGameTextLayout12showTutorialEiii>
  4d4ee4:	e7943006 	ldr	r3, [r4, r6]
  4d4ee8:	eaffffdf 	b	4d4e6c <_ZN8Airplane12startDrivingEv+0xc4>
  4d4eec:	009b06e4 	.word	0x009b06e4
  4d4ef0:	00002624 	.word	0x00002624
  4d4ef4:	00003748 	.word	0x00003748
  4d4ef8:	000047e0 	.word	0x000047e0
  4d4efc:	00002510 	.word	0x00002510
