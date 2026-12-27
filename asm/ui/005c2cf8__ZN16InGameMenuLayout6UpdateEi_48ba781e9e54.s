/* _ZN16InGameMenuLayout6UpdateEi
 * InGameMenuLayout::Update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32295
 * Address: 0x005c2cf8  Size: 0x1d4
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:InGameMenuLayout
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 32295
 * Status: analysis listing
 */

005c2cf8 <_ZN16InGameMenuLayout6UpdateEi>:
  5c2cf8:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  5c2cfc:	ed2d8b04 	vstmdb	sp!, {d8-d9}
  5c2d00:	e24dd014 	sub	sp, sp, #20	; 0x14
  5c2d04:	e1a06000 	mov	r6, r0
  5c2d08:	e1a05001 	mov	r5, r1
  5c2d0c:	ebf7373e 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5c2d10:	e59f41a8 	ldr	r4, [pc, #424]	; 5c2ec0 <_ZN16InGameMenuLayout6UpdateEi+0x1c8>
  5c2d14:	e08f4004 	add	r4, pc, r4
  5c2d18:	e5d0a0b6 	ldrb	sl, [r0, #182]
  5c2d1c:	e35a0000 	cmp	sl, #0	; 0x0
  5c2d20:	0a000002 	beq	5c2d30 <_ZN16InGameMenuLayout6UpdateEi+0x38>
  5c2d24:	e28dd014 	add	sp, sp, #20	; 0x14
  5c2d28:	ecbd8b04 	vldmia	sp!, {d8-d9}
  5c2d2c:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
  5c2d30:	e59f318c 	ldr	r3, [pc, #396]	; 5c2ec4 <_ZN16InGameMenuLayout6UpdateEi+0x1cc>
  5c2d34:	ed9f8b59 	vldr	d8, [pc, #356]	; 5c2ea0 <_ZN16InGameMenuLayout6UpdateEi+0x1a8>
  5c2d38:	e7943003 	ldr	r3, [r4, r3]
  5c2d3c:	e5930000 	ldr	r0, [r3]
  5c2d40:	ebf6c984 	bl	375358 <_ZN3glf3App11GetInputMgrEv>
  5c2d44:	e1a0100a 	mov	r1, sl
  5c2d48:	eb0d13e7 	bl	907cec <_ZN3glf12InputManager11GetKeyboardEj>
  5c2d4c:	e1a07000 	mov	r7, r0
  5c2d50:	ebf73a36 	bl	391630 <_ZN11Application16GetViewportWidthEv>
  5c2d54:	e2877068 	add	r7, r7, #104	; 0x68
  5c2d58:	ee060a90 	fmsr	s13, r0
  5c2d5c:	eeb87be6 	fsitod	d7, s13
  5c2d60:	ee876b08 	fdivd	d6, d7, d8
  5c2d64:	ed9f7b4f 	vldr	d7, [pc, #316]	; 5c2ea8 <_ZN16InGameMenuLayout6UpdateEi+0x1b0>
  5c2d68:	ee269b07 	fmuld	d9, d6, d7
  5c2d6c:	ebf73a2f 	bl	391630 <_ZN11Application16GetViewportWidthEv>
  5c2d70:	eeb79bc9 	fcvtsd	s18, d9
  5c2d74:	ee060a90 	fmsr	s13, r0
  5c2d78:	eeb87be6 	fsitod	d7, s13
  5c2d7c:	e1a00007 	mov	r0, r7
  5c2d80:	ee876b08 	fdivd	d6, d7, d8
  5c2d84:	ed9f7b49 	vldr	d7, [pc, #292]	; 5c2eb0 <_ZN16InGameMenuLayout6UpdateEi+0x1b8>
  5c2d88:	ee268b07 	fmuld	d8, d6, d7
  5c2d8c:	eb0d09ea 	bl	90553c <_ZNK3glf12SimpleButton10WasPressedEv>
  5c2d90:	eeb78bc8 	fcvtsd	s16, d8
  5c2d94:	e3500000 	cmp	r0, #0	; 0x0
  5c2d98:	1a000016 	bne	5c2df8 <_ZN16InGameMenuLayout6UpdateEi+0x100>
  5c2d9c:	e1a00007 	mov	r0, r7
  5c2da0:	eb0d09ed 	bl	90555c <_ZNK3glf12SimpleButton11WasReleasedEv>
  5c2da4:	e3500000 	cmp	r0, #0	; 0x0
  5c2da8:	1a000028 	bne	5c2e50 <_ZN16InGameMenuLayout6UpdateEi+0x158>
  5c2dac:	ebfcf9fc 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  5c2db0:	ee075a90 	fmsr	s15, r5
  5c2db4:	eeb87ae7 	fsitos	s14, s15
  5c2db8:	eddf7a3e 	flds	s15, [pc, #248]
  5c2dbc:	ee676a27 	fmuls	s13, s14, s15
  5c2dc0:	ee161a90 	fmrs	r1, s13
  5c2dc4:	ebfcfff1 	bl	502d90 <_ZN13CameraManager6updateEf>
  5c2dc8:	e596300c 	ldr	r3, [r6, #12]
  5c2dcc:	e1a01005 	mov	r1, r5
  5c2dd0:	e1a00003 	mov	r0, r3
  5c2dd4:	e5933000 	ldr	r3, [r3]
  5c2dd8:	e1a0e00f 	mov	lr, pc
  5c2ddc:	e593f0c0 	ldr	pc, [r3, #192]
  5c2de0:	e1a00006 	mov	r0, r6
  5c2de4:	e1a01005 	mov	r1, r5
  5c2de8:	e28dd014 	add	sp, sp, #20	; 0x14
  5c2dec:	ecbd8b04 	vldmia	sp!, {d8-d9}
  5c2df0:	e8bd45f0 	pop	{r4, r5, r6, r7, r8, sl, lr}
  5c2df4:	eaffe2b0 	b	5bb8bc <_ZN18SpecialFlashLayout6UpdateEi>
  5c2df8:	e59f30c8 	ldr	r3, [pc, #200]	; 5c2ec8 <_ZN16InGameMenuLayout6UpdateEi+0x1d0>
  5c2dfc:	e3a08001 	mov	r8, #1	; 0x1
  5c2e00:	e7943003 	ldr	r3, [r4, r3]
  5c2e04:	e5c38000 	strb	r8, [r3]
  5c2e08:	ebf6c94b 	bl	37533c <_ZN3glf3App11GetInstanceEv>
  5c2e0c:	ebf6c951 	bl	375358 <_ZN3glf3App11GetInputMgrEv>
  5c2e10:	e1a0100a 	mov	r1, sl
  5c2e14:	eb0d13be 	bl	907d14 <_ZN3glf12InputManager10GetGamepadEj>
  5c2e18:	eddf7a27 	flds	s15, [pc, #156]
  5c2e1c:	ee387a67 	fsubs	s14, s16, s15
  5c2e20:	e1a0100a 	mov	r1, sl
  5c2e24:	e3a020d6 	mov	r2, #214	; 0xd6
  5c2e28:	e3a03003 	mov	r3, #3	; 0x3
  5c2e2c:	e58d8008 	str	r8, [sp, #8]
  5c2e30:	ee797a67 	fsubs	s15, s18, s15
  5c2e34:	ed8d7a01 	fsts	s14, [sp, #4]
  5c2e38:	edcd7a00 	fsts	s15, [sp]
  5c2e3c:	eb0d0e79 	bl	906828 <_ZN3glf7Gamepad15RaiseTouchEventEiNS_14InputEventTypeEjffb>
  5c2e40:	e1a00007 	mov	r0, r7
  5c2e44:	eb0d09c4 	bl	90555c <_ZNK3glf12SimpleButton11WasReleasedEv>
  5c2e48:	e3500000 	cmp	r0, #0	; 0x0
  5c2e4c:	0affffd6 	beq	5c2dac <_ZN16InGameMenuLayout6UpdateEi+0xb4>
  5c2e50:	e59f3070 	ldr	r3, [pc, #112]	; 5c2ec8 <_ZN16InGameMenuLayout6UpdateEi+0x1d0>
  5c2e54:	e3a07000 	mov	r7, #0	; 0x0
  5c2e58:	e7943003 	ldr	r3, [r4, r3]
  5c2e5c:	e5c37000 	strb	r7, [r3]
  5c2e60:	ebf6c935 	bl	37533c <_ZN3glf3App11GetInstanceEv>
  5c2e64:	ebf6c93b 	bl	375358 <_ZN3glf3App11GetInputMgrEv>
  5c2e68:	e1a01007 	mov	r1, r7
  5c2e6c:	eb0d13a8 	bl	907d14 <_ZN3glf12InputManager10GetGamepadEj>
  5c2e70:	eddf7a11 	flds	s15, [pc, #68]
  5c2e74:	ee388a67 	fsubs	s16, s16, s15
  5c2e78:	e1a01007 	mov	r1, r7
  5c2e7c:	e3a020d8 	mov	r2, #216	; 0xd8
  5c2e80:	e3a03003 	mov	r3, #3	; 0x3
  5c2e84:	e3a0c001 	mov	ip, #1	; 0x1
  5c2e88:	e58dc008 	str	ip, [sp, #8]
  5c2e8c:	ee399a67 	fsubs	s18, s18, s15
  5c2e90:	ed8d8a01 	fsts	s16, [sp, #4]
  5c2e94:	ed8d9a00 	fsts	s18, [sp]
  5c2e98:	eb0d0e62 	bl	906828 <_ZN3glf7Gamepad15RaiseTouchEventEiNS_14InputEventTypeEjffb>
  5c2e9c:	eaffffc2 	b	5c2dac <_ZN16InGameMenuLayout6UpdateEi+0xb4>
  5c2ea0:	00000000 	.word	0x00000000
  5c2ea4:	408ab000 	.word	0x408ab000
  5c2ea8:	00000000 	.word	0x00000000
  5c2eac:	407a9000 	.word	0x407a9000
  5c2eb0:	00000000 	.word	0x00000000
  5c2eb4:	40713000 	.word	0x40713000
  5c2eb8:	3a83126f 	.word	0x3a83126f
  5c2ebc:	42480000 	.word	0x42480000
  5c2ec0:	008c2790 	.word	0x008c2790
  5c2ec4:	000047e0 	.word	0x000047e0
  5c2ec8:	00001424 	.word	0x00001424
