/* _ZN9EngineCar16updateVisibilityEv
 * EngineCar::updateVisibility()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23654
 * Address: 0x004fcdcc  Size: 0x254
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:EngineCar
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 23654
 * Status: analysis listing
 */

004fcdcc <_ZN9EngineCar16updateVisibilityEv>:
  4fcdcc:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  4fcdd0:	ed2d8b06 	vstmdb	sp!, {d8-d10}
  4fcdd4:	e24dd02c 	sub	sp, sp, #44	; 0x2c
  4fcdd8:	e1a06000 	mov	r6, r0
  4fcddc:	eb0011f0 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  4fcde0:	eb0014bc 	bl	5020d8 <_ZNK13CameraManager11getPositionEv>
  4fcde4:	e1a01006 	mov	r1, r6
  4fcde8:	e5963000 	ldr	r3, [r6]
  4fcdec:	e1a02000 	mov	r2, r0
  4fcdf0:	e28d001c 	add	r0, sp, #28	; 0x1c
  4fcdf4:	ed929a02 	flds	s18, [r2, #8]
  4fcdf8:	ed928a00 	flds	s16, [r2]
  4fcdfc:	edd28a01 	flds	s17, [r2, #4]
  4fce00:	e1a0e00f 	mov	lr, pc
  4fce04:	e593f06c 	ldr	pc, [r3, #108]
  4fce08:	eddd9a08 	flds	s19, [sp, #32]
  4fce0c:	ee799ae8 	fsubs	s19, s19, s17
  4fce10:	e1a00006 	mov	r0, r6
  4fce14:	ed9daa07 	flds	s20, [sp, #28]
  4fce18:	edddaa09 	flds	s21, [sp, #36]
  4fce1c:	ebffffdc 	bl	4fcd94 <_ZN9EngineCar14getTrainLengthEv>
  4fce20:	ed9f7a7c 	flds	s14, [pc, #496]
  4fce24:	ee697aa9 	fmuls	s15, s19, s19
  4fce28:	ee3aaa48 	fsubs	s20, s20, s16
  4fce2c:	ee4a7a0a 	fmacs	s15, s20, s20
  4fce30:	ee060a90 	fmsr	s13, r0
  4fce34:	ee7aaac9 	fsubs	s21, s21, s18
  4fce38:	ee4a7aaa 	fmacs	s15, s21, s21
  4fce3c:	ee467ae6 	fnmacs	s15, s13, s13
  4fce40:	eef47ac7 	fcmpes	s15, s14
  4fce44:	eef1fa10 	fmstat
  4fce48:	43a03001 	movmi	r3, #1	; 0x1
  4fce4c:	45c6317c 	strbmi	r3, [r6, #380]
  4fce50:	5a00003d 	bpl	4fcf4c <_ZN9EngineCar16updateVisibilityEv+0x180>
  4fce54:	e5963000 	ldr	r3, [r6]
  4fce58:	e28d0010 	add	r0, sp, #16	; 0x10
  4fce5c:	e1a01006 	mov	r1, r6
  4fce60:	e1a0e00f 	mov	lr, pc
  4fce64:	e593f06c 	ldr	pc, [r3, #108]
  4fce68:	eddd7a05 	flds	s15, [sp, #20]
  4fce6c:	ee777ae8 	fsubs	s15, s15, s17
  4fce70:	ed9d7a04 	flds	s14, [sp, #16]
  4fce74:	e5963008 	ldr	r3, [r6, #8]
  4fce78:	e3130002 	tst	r3, #2	; 0x2
  4fce7c:	ee677aa7 	fmuls	s15, s15, s15
  4fce80:	ee377a48 	fsubs	s14, s14, s16
  4fce84:	ee477a07 	fmacs	s15, s14, s14
  4fce88:	ed9d7a06 	flds	s14, [sp, #24]
  4fce8c:	ee377a49 	fsubs	s14, s14, s18
  4fce90:	ee477a07 	fmacs	s15, s14, s14
  4fce94:	1a00003c 	bne	4fcf8c <_ZN9EngineCar16updateVisibilityEv+0x1c0>
  4fce98:	ed9f7a5e 	flds	s14, [pc, #376]
  4fce9c:	eef47ac7 	fcmpes	s15, s14
  4fcea0:	eef1fa10 	fmstat
  4fcea4:	5a000003 	bpl	4fceb8 <_ZN9EngineCar16updateVisibilityEv+0xec>
  4fcea8:	e5963000 	ldr	r3, [r6]
  4fceac:	e1a00006 	mov	r0, r6
  4fceb0:	e1a0e00f 	mov	lr, pc
  4fceb4:	e593f134 	ldr	pc, [r3, #308]
  4fceb8:	e5965170 	ldr	r5, [r6, #368]
  4fcebc:	e28d7004 	add	r7, sp, #4	; 0x4
  4fcec0:	ed9faa55 	flds	s20, [pc, #340]
  4fcec4:	eddf9a53 	flds	s19, [pc, #332]
  4fcec8:	e5963174 	ldr	r3, [r6, #372]
  4fcecc:	e1a00007 	mov	r0, r7
  4fced0:	e1530005 	cmp	r3, r5
  4fced4:	0a000023 	beq	4fcf68 <_ZN9EngineCar16updateVisibilityEv+0x19c>
  4fced8:	e4954004 	ldr	r4, [r5], #4
  4fcedc:	e1a01004 	mov	r1, r4
  4fcee0:	e5943000 	ldr	r3, [r4]
  4fcee4:	e1a0e00f 	mov	lr, pc
  4fcee8:	e593f06c 	ldr	pc, [r3, #108]
  4fceec:	eddd7a02 	flds	s15, [sp, #8]
  4fcef0:	ee777ae8 	fsubs	s15, s15, s17
  4fcef4:	ed9d7a01 	flds	s14, [sp, #4]
  4fcef8:	e5943008 	ldr	r3, [r4, #8]
  4fcefc:	e3130002 	tst	r3, #2	; 0x2
  4fcf00:	ee677aa7 	fmuls	s15, s15, s15
  4fcf04:	ee377a48 	fsubs	s14, s14, s16
  4fcf08:	ee477a07 	fmacs	s15, s14, s14
  4fcf0c:	ed9d7a03 	flds	s14, [sp, #12]
  4fcf10:	ee377a49 	fsubs	s14, s14, s18
  4fcf14:	ee477a07 	fmacs	s15, s14, s14
  4fcf18:	0a000036 	beq	4fcff8 <_ZN9EngineCar16updateVisibilityEv+0x22c>
  4fcf1c:	eef47aca 	fcmpes	s15, s20
  4fcf20:	e1a00004 	mov	r0, r4
  4fcf24:	eef1fa10 	fmstat
  4fcf28:	daffffe6 	ble	4fcec8 <_ZN9EngineCar16updateVisibilityEv+0xfc>
  4fcf2c:	e5943000 	ldr	r3, [r4]
  4fcf30:	e1a0e00f 	mov	lr, pc
  4fcf34:	e593f138 	ldr	pc, [r3, #312]
  4fcf38:	e5963174 	ldr	r3, [r6, #372]
  4fcf3c:	e1a00007 	mov	r0, r7
  4fcf40:	e1530005 	cmp	r3, r5
  4fcf44:	1affffe3 	bne	4fced8 <_ZN9EngineCar16updateVisibilityEv+0x10c>
  4fcf48:	ea000006 	b	4fcf68 <_ZN9EngineCar16updateVisibilityEv+0x19c>
  4fcf4c:	ed9f7a32 	flds	s14, [pc, #200]
  4fcf50:	eef47ac7 	fcmpes	s15, s14
  4fcf54:	eef1fa10 	fmstat
  4fcf58:	ca000005 	bgt	4fcf74 <_ZN9EngineCar16updateVisibilityEv+0x1a8>
  4fcf5c:	e5d6317c 	ldrb	r3, [r6, #380]
  4fcf60:	e3530000 	cmp	r3, #0	; 0x0
  4fcf64:	1affffba 	bne	4fce54 <_ZN9EngineCar16updateVisibilityEv+0x88>
  4fcf68:	e28dd02c 	add	sp, sp, #44	; 0x2c
  4fcf6c:	ecbd8b06 	vldmia	sp!, {d8-d10}
  4fcf70:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  4fcf74:	e5d6317c 	ldrb	r3, [r6, #380]
  4fcf78:	e3530000 	cmp	r3, #0	; 0x0
  4fcf7c:	1a00000b 	bne	4fcfb0 <_ZN9EngineCar16updateVisibilityEv+0x1e4>
  4fcf80:	e3a03000 	mov	r3, #0	; 0x0
  4fcf84:	e5c6317c 	strb	r3, [r6, #380]
  4fcf88:	eafffff6 	b	4fcf68 <_ZN9EngineCar16updateVisibilityEv+0x19c>
  4fcf8c:	ed9f7a22 	flds	s14, [pc, #136]
  4fcf90:	eef47ac7 	fcmpes	s15, s14
  4fcf94:	eef1fa10 	fmstat
  4fcf98:	daffffc6 	ble	4fceb8 <_ZN9EngineCar16updateVisibilityEv+0xec>
  4fcf9c:	e5963000 	ldr	r3, [r6]
  4fcfa0:	e1a00006 	mov	r0, r6
  4fcfa4:	e1a0e00f 	mov	lr, pc
  4fcfa8:	e593f138 	ldr	pc, [r3, #312]
  4fcfac:	eaffffc1 	b	4fceb8 <_ZN9EngineCar16updateVisibilityEv+0xec>
  4fcfb0:	e5963000 	ldr	r3, [r6]
  4fcfb4:	e1a00006 	mov	r0, r6
  4fcfb8:	e1a0e00f 	mov	lr, pc
  4fcfbc:	e593f138 	ldr	pc, [r3, #312]
  4fcfc0:	e5961174 	ldr	r1, [r6, #372]
  4fcfc4:	e5964170 	ldr	r4, [r6, #368]
  4fcfc8:	e1540001 	cmp	r4, r1
  4fcfcc:	0affffeb 	beq	4fcf80 <_ZN9EngineCar16updateVisibilityEv+0x1b4>
  4fcfd0:	e4943004 	ldr	r3, [r4], #4
  4fcfd4:	e5932008 	ldr	r2, [r3, #8]
  4fcfd8:	e3120002 	tst	r2, #2	; 0x2
  4fcfdc:	0afffff9 	beq	4fcfc8 <_ZN9EngineCar16updateVisibilityEv+0x1fc>
  4fcfe0:	e1a00003 	mov	r0, r3
  4fcfe4:	e5933000 	ldr	r3, [r3]
  4fcfe8:	e1a0e00f 	mov	lr, pc
  4fcfec:	e593f138 	ldr	pc, [r3, #312]
  4fcff0:	e5961174 	ldr	r1, [r6, #372]
  4fcff4:	eafffff3 	b	4fcfc8 <_ZN9EngineCar16updateVisibilityEv+0x1fc>
  4fcff8:	eef47ae9 	fcmpes	s15, s19
  4fcffc:	e1a00004 	mov	r0, r4
  4fd000:	eef1fa10 	fmstat
  4fd004:	5affffaf 	bpl	4fcec8 <_ZN9EngineCar16updateVisibilityEv+0xfc>
  4fd008:	e5943000 	ldr	r3, [r4]
  4fd00c:	e1a0e00f 	mov	lr, pc
  4fd010:	e593f134 	ldr	pc, [r3, #308]
  4fd014:	eaffffab 	b	4fcec8 <_ZN9EngineCar16updateVisibilityEv+0xfc>
  4fd018:	4d4bd90f 	.word	0x4d4bd90f
  4fd01c:	4d614e39 	.word	0x4d614e39
