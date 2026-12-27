/* _ZN3GPS6updateEb
 * GPS::update(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34903
 * Address: 0x0042fe18  Size: 0x2e8
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:GPS; source candidate from embedded path
 * Source file candidate: GPS.cpp
 * Section: .text
 * Alias symbol indices: 34903
 * Status: analysis listing
 */

0042fe18 <_ZN3GPS6updateEb>:
  42fe18:	e92d4df0 	push	{r4, r5, r6, r7, r8, sl, fp, lr}
  42fe1c:	e59f52d0 	ldr	r5, [pc, #720]	; 4300f4 <_ZN3GPS6updateEb+0x2dc>
  42fe20:	e59f32d0 	ldr	r3, [pc, #720]	; 4300f8 <_ZN3GPS6updateEb+0x2e0>
  42fe24:	e24dd020 	sub	sp, sp, #32	; 0x20
  42fe28:	e08f5005 	add	r5, pc, r5
  42fe2c:	e28d7010 	add	r7, sp, #16	; 0x10
  42fe30:	e1a04000 	mov	r4, r0
  42fe34:	e1a08001 	mov	r8, r1
  42fe38:	e7953003 	ldr	r3, [r5, r3]
  42fe3c:	e1a00007 	mov	r0, r7
  42fe40:	e3a0ac01 	mov	sl, #256	; 0x100
  42fe44:	e3a0b000 	mov	fp, #0	; 0x0
  42fe48:	e5936000 	ldr	r6, [r3]
  42fe4c:	e1a01006 	mov	r1, r6
  42fe50:	e5963000 	ldr	r3, [r6]
  42fe54:	e1a0e00f 	mov	lr, pc
  42fe58:	e593f06c 	ldr	pc, [r3, #108]
  42fe5c:	e30038b8 	movw	r3, #2232	; 0x8b8
  42fe60:	e18600d3 	ldrd	r0, [r6, r3]
  42fe64:	e000200a 	and	r2, r0, sl
  42fe68:	e001300b 	and	r3, r1, fp
  42fe6c:	e3520c01 	cmp	r2, #256	; 0x100
  42fe70:	0a000001 	beq	42fe7c <_ZN3GPS6updateEb+0x64>
  42fe74:	e28dd020 	add	sp, sp, #32	; 0x20
  42fe78:	e8bd8df0 	pop	{r4, r5, r6, r7, r8, sl, fp, pc}
  42fe7c:	e3530000 	cmp	r3, #0	; 0x0
  42fe80:	1afffffb 	bne	42fe74 <_ZN3GPS6updateEb+0x5c>
  42fe84:	e3a0a502 	mov	sl, #8388608	; 0x800000
  42fe88:	e3a0b000 	mov	fp, #0	; 0x0
  42fe8c:	e000200a 	and	r2, r0, sl
  42fe90:	e001300b 	and	r3, r1, fp
  42fe94:	e3520502 	cmp	r2, #8388608	; 0x800000
  42fe98:	1afffff5 	bne	42fe74 <_ZN3GPS6updateEb+0x5c>
  42fe9c:	e3530000 	cmp	r3, #0	; 0x0
  42fea0:	1afffff3 	bne	42fe74 <_ZN3GPS6updateEb+0x5c>
  42fea4:	e5963000 	ldr	r3, [r6]
  42fea8:	e1a00006 	mov	r0, r6
  42feac:	e1a0e00f 	mov	lr, pc
  42feb0:	e593f140 	ldr	pc, [r3, #320]
  42feb4:	e5903000 	ldr	r3, [r0]
  42feb8:	e1a0e00f 	mov	lr, pc
  42febc:	e593f150 	ldr	pc, [r3, #336]
  42fec0:	e3500000 	cmp	r0, #0	; 0x0
  42fec4:	0affffea 	beq	42fe74 <_ZN3GPS6updateEb+0x5c>
  42fec8:	e5963000 	ldr	r3, [r6]
  42fecc:	e1a00006 	mov	r0, r6
  42fed0:	e1a0e00f 	mov	lr, pc
  42fed4:	e593f140 	ldr	pc, [r3, #320]
  42fed8:	e1a03000 	mov	r3, r0
  42fedc:	e1a01000 	mov	r1, r0
  42fee0:	e28d0004 	add	r0, sp, #4	; 0x4
  42fee4:	e5933000 	ldr	r3, [r3]
  42fee8:	e1a0e00f 	mov	lr, pc
  42feec:	e593f06c 	ldr	pc, [r3, #108]
  42fef0:	e3580000 	cmp	r8, #0	; 0x0
  42fef4:	eddd6a01 	flds	s13, [sp, #4]
  42fef8:	ed9d7a02 	flds	s14, [sp, #8]
  42fefc:	eddf7a7b 	flds	s15, [pc, #492]
  42ff00:	edc47a04 	fsts	s15, [r4, #16]
  42ff04:	edcd6a04 	fsts	s13, [sp, #16]
  42ff08:	ed8d7a05 	fsts	s14, [sp, #20]
  42ff0c:	edcd7a06 	fsts	s15, [sp, #24]
  42ff10:	1a000017 	bne	42ff74 <_ZN3GPS6updateEb+0x15c>
  42ff14:	e59f21e0 	ldr	r2, [pc, #480]	; 4300fc <_ZN3GPS6updateEb+0x2e4>
  42ff18:	e3073abc 	movw	r3, #31420	; 0x7abc
  42ff1c:	e3403001 	movt	r3, #1	; 0x1
  42ff20:	e2846008 	add	r6, r4, #8	; 0x8
  42ff24:	e7952002 	ldr	r2, [r5, r2]
  42ff28:	e5922000 	ldr	r2, [r2]
  42ff2c:	e7923003 	ldr	r3, [r2, r3]
  42ff30:	e593301c 	ldr	r3, [r3, #28]
  42ff34:	e1a00003 	mov	r0, r3
  42ff38:	e5933000 	ldr	r3, [r3]
  42ff3c:	e1a0e00f 	mov	lr, pc
  42ff40:	e593f010 	ldr	pc, [r3, #16]
  42ff44:	e1a01006 	mov	r1, r6
  42ff48:	e1a05000 	mov	r5, r0
  42ff4c:	e1a00007 	mov	r0, r7
  42ff50:	ebff139e 	bl	3f4dd0 <_ZNK6glitch4core8vector3dIfE17getDistanceFromSQERKS2_>
  42ff54:	edd47a37 	flds	s15, [r4, #220]
  42ff58:	ee070a10 	fmsr	s14, r0
  42ff5c:	eeb47a67 	fcmps	s14, s15
  42ff60:	eef1fa10 	fmstat
  42ff64:	5a00001b 	bpl	42ffd8 <_ZN3GPS6updateEb+0x1c0>
  42ff68:	e1a00004 	mov	r0, r4
  42ff6c:	eb000175 	bl	430548 <_ZN3GPS5cleanEv>
  42ff70:	eaffffbf 	b	42fe74 <_ZN3GPS6updateEb+0x5c>
  42ff74:	e2846008 	add	r6, r4, #8	; 0x8
  42ff78:	e1a00004 	mov	r0, r4
  42ff7c:	e1a01006 	mov	r1, r6
  42ff80:	ebfffd94 	bl	42f5d8 <_ZN3GPS15_computeNewPathERKN6glitch4core8vector3dIfEE>
  42ff84:	e59f3170 	ldr	r3, [pc, #368]	; 4300fc <_ZN3GPS6updateEb+0x2e4>
  42ff88:	eddd7a04 	flds	s15, [sp, #16]
  42ff8c:	edc47a08 	fsts	s15, [r4, #32]
  42ff90:	edc47a0b 	fsts	s15, [r4, #44]
  42ff94:	e7953003 	ldr	r3, [r5, r3]
  42ff98:	eddd7a05 	flds	s15, [sp, #20]
  42ff9c:	edc47a09 	fsts	s15, [r4, #36]
  42ffa0:	edc47a0c 	fsts	s15, [r4, #48]
  42ffa4:	eddd7a06 	flds	s15, [sp, #24]
  42ffa8:	edc47a0a 	fsts	s15, [r4, #40]
  42ffac:	edc47a0d 	fsts	s15, [r4, #52]
  42ffb0:	e5932000 	ldr	r2, [r3]
  42ffb4:	e3073abc 	movw	r3, #31420	; 0x7abc
  42ffb8:	e3403001 	movt	r3, #1	; 0x1
  42ffbc:	e7923003 	ldr	r3, [r2, r3]
  42ffc0:	e593301c 	ldr	r3, [r3, #28]
  42ffc4:	e1a00003 	mov	r0, r3
  42ffc8:	e5933000 	ldr	r3, [r3]
  42ffcc:	e1a0e00f 	mov	lr, pc
  42ffd0:	e593f010 	ldr	pc, [r3, #16]
  42ffd4:	e1a05000 	mov	r5, r0
  42ffd8:	e5d4303a 	ldrb	r3, [r4, #58]
  42ffdc:	e3530000 	cmp	r3, #0	; 0x0
  42ffe0:	0affffa3 	beq	42fe74 <_ZN3GPS6updateEb+0x5c>
  42ffe4:	e1a00007 	mov	r0, r7
  42ffe8:	e284102c 	add	r1, r4, #44	; 0x2c
  42ffec:	ebff1377 	bl	3f4dd0 <_ZNK6glitch4core8vector3dIfE17getDistanceFromSQERKS2_>
  42fff0:	edd47a33 	flds	s15, [r4, #204]
  42fff4:	ee070a10 	fmsr	s14, r0
  42fff8:	eeb47a67 	fcmps	s14, s15
  42fffc:	eef1fa10 	fmstat
  430000:	da000019 	ble	43006c <_ZN3GPS6updateEb+0x254>
  430004:	e59430d4 	ldr	r3, [r4, #212]
  430008:	e1530005 	cmp	r3, r5
  43000c:	2affff98 	bcs	42fe74 <_ZN3GPS6updateEb+0x5c>
  430010:	e59430d8 	ldr	r3, [r4, #216]
  430014:	e3530005 	cmp	r3, #5	; 0x5
  430018:	da00002e 	ble	4300d8 <_ZN3GPS6updateEb+0x2c0>
  43001c:	e1a01006 	mov	r1, r6
  430020:	e1a00004 	mov	r0, r4
  430024:	ebfffd6b 	bl	42f5d8 <_ZN3GPS15_computeNewPathERKN6glitch4core8vector3dIfEE>
  430028:	e3a02001 	mov	r2, #1	; 0x1
  43002c:	e3a03000 	mov	r3, #0	; 0x0
  430030:	e58430d8 	str	r3, [r4, #216]
  430034:	e59430d0 	ldr	r3, [r4, #208]
  430038:	e58420d8 	str	r2, [r4, #216]
  43003c:	e0855003 	add	r5, r5, r3
  430040:	e58450d4 	str	r5, [r4, #212]
  430044:	eddd7a04 	flds	s15, [sp, #16]
  430048:	edc47a08 	fsts	s15, [r4, #32]
  43004c:	edc47a0b 	fsts	s15, [r4, #44]
  430050:	eddd7a05 	flds	s15, [sp, #20]
  430054:	edc47a09 	fsts	s15, [r4, #36]
  430058:	edc47a0c 	fsts	s15, [r4, #48]
  43005c:	eddd7a06 	flds	s15, [sp, #24]
  430060:	edc47a0a 	fsts	s15, [r4, #40]
  430064:	edc47a0d 	fsts	s15, [r4, #52]
  430068:	eaffff81 	b	42fe74 <_ZN3GPS6updateEb+0x5c>
  43006c:	e5d4303a 	ldrb	r3, [r4, #58]
  430070:	e3530000 	cmp	r3, #0	; 0x0
  430074:	0affff7e 	beq	42fe74 <_ZN3GPS6updateEb+0x5c>
  430078:	e1a00007 	mov	r0, r7
  43007c:	e2841020 	add	r1, r4, #32	; 0x20
  430080:	ebff1352 	bl	3f4dd0 <_ZNK6glitch4core8vector3dIfE17getDistanceFromSQERKS2_>
  430084:	edd47a32 	flds	s15, [r4, #200]
  430088:	ee070a10 	fmsr	s14, r0
  43008c:	eeb47a67 	fcmps	s14, s15
  430090:	eef1fa10 	fmstat
  430094:	daffff76 	ble	42fe74 <_ZN3GPS6updateEb+0x5c>
  430098:	e1a01007 	mov	r1, r7
  43009c:	e1a00004 	mov	r0, r4
  4300a0:	e28d201f 	add	r2, sp, #31	; 0x1f
  4300a4:	ebfffede 	bl	42fc24 <_ZN3GPS11_updatePathERKN6glitch4core8vector3dIfEERb>
  4300a8:	e5dd301f 	ldrb	r3, [sp, #31]
  4300ac:	ed9d7a04 	flds	s14, [sp, #16]
  4300b0:	ed847a08 	fsts	s14, [r4, #32]
  4300b4:	eddd7a05 	flds	s15, [sp, #20]
  4300b8:	edc47a09 	fsts	s15, [r4, #36]
  4300bc:	eddd6a06 	flds	s13, [sp, #24]
  4300c0:	e3530000 	cmp	r3, #0	; 0x0
  4300c4:	edc46a0a 	fsts	s13, [r4, #40]
  4300c8:	1dc46a0d 	fstsne	s13, [r4, #52]
  4300cc:	1d847a0b 	fstsne	s14, [r4, #44]
  4300d0:	1dc47a0c 	fstsne	s15, [r4, #48]
  4300d4:	eaffff66 	b	42fe74 <_ZN3GPS6updateEb+0x5c>
  4300d8:	e1a01007 	mov	r1, r7
  4300dc:	e1a00004 	mov	r0, r4
  4300e0:	ebfffd51 	bl	42f62c <_ZN3GPS13_attachToPathERKN6glitch4core8vector3dIfEE>
  4300e4:	e59420d8 	ldr	r2, [r4, #216]
  4300e8:	e2822001 	add	r2, r2, #1	; 0x1
  4300ec:	eaffffd0 	b	430034 <_ZN3GPS6updateEb+0x21c>
  4300f0:	00000000 	.word	0x00000000
  4300f4:	00a5567c 	.word	0x00a5567c
  4300f8:	00003748 	.word	0x00003748
  4300fc:	000047e0 	.word	0x000047e0
