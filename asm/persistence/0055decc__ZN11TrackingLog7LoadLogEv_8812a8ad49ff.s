/* _ZN11TrackingLog7LoadLogEv
 * TrackingLog::LoadLog()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35046
 * Address: 0x0055decc  Size: 0x214
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:TrackingLog; source candidate from embedded path
 * Source file candidate: TrackingLog.cpp
 * Section: .text
 * Alias symbol indices: 35046
 * Status: analysis listing
 */

0055decc <_ZN11TrackingLog7LoadLogEv>:
  55decc:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  55ded0:	e59f61f8 	ldr	r6, [pc, #504]	; 55e0d0 <_ZN11TrackingLog7LoadLogEv+0x204>
  55ded4:	e59f71f8 	ldr	r7, [pc, #504]	; 55e0d4 <_ZN11TrackingLog7LoadLogEv+0x208>
  55ded8:	e24ddd17 	sub	sp, sp, #1472	; 0x5c0
  55dedc:	e08f6006 	add	r6, pc, r6
  55dee0:	e24dd004 	sub	sp, sp, #4	; 0x4
  55dee4:	e59f11ec 	ldr	r1, [pc, #492]	; 55e0d8 <_ZN11TrackingLog7LoadLogEv+0x20c>
  55dee8:	e28d5040 	add	r5, sp, #64	; 0x40
  55deec:	e7963007 	ldr	r3, [r6, r7]
  55def0:	e3a02081 	mov	r2, #129	; 0x81
  55def4:	e79f1001 	ldr	r1, [pc, r1]
  55def8:	e1a04000 	mov	r4, r0
  55defc:	e1a00005 	mov	r0, r5
  55df00:	e5933000 	ldr	r3, [r3]
  55df04:	e58d35bc 	str	r3, [sp, #1468]
  55df08:	ebff5f0c 	bl	535b40 <_ZN10FileStreamC1EPKci>
  55df0c:	e1a00005 	mov	r0, r5
  55df10:	ebff5fe3 	bl	535ea4 <_ZNK10FileStream7IsValidEv>
  55df14:	e3500000 	cmp	r0, #0	; 0x0
  55df18:	1a000009 	bne	55df44 <_ZN11TrackingLog7LoadLogEv+0x78>
  55df1c:	e1a00005 	mov	r0, r5
  55df20:	ebff5f30 	bl	535be8 <_ZN10FileStreamD1Ev>
  55df24:	e7963007 	ldr	r3, [r6, r7]
  55df28:	e59d25bc 	ldr	r2, [sp, #1468]
  55df2c:	e5933000 	ldr	r3, [r3]
  55df30:	e1520003 	cmp	r2, r3
  55df34:	1a00005b 	bne	55e0a8 <_ZN11TrackingLog7LoadLogEv+0x1dc>
  55df38:	e28ddf71 	add	sp, sp, #452	; 0x1c4
  55df3c:	e28ddb01 	add	sp, sp, #1024	; 0x400
  55df40:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  55df44:	e2451004 	sub	r1, r5, #4	; 0x4
  55df48:	e3a02004 	mov	r2, #4	; 0x4
  55df4c:	e1a00005 	mov	r0, r5
  55df50:	e59f8184 	ldr	r8, [pc, #388]	; 55e0dc <_ZN11TrackingLog7LoadLogEv+0x210>
  55df54:	ebff5f9f 	bl	535dd8 <_ZN10FileStream4ReadEPvi>
  55df58:	e9940408 	ldmib	r4, {r3, sl}
  55df5c:	e3040ec5 	movw	r0, #20165	; 0x4ec5
  55df60:	e34c04ec 	movt	r0, #50412	; 0xc4ec
  55df64:	e59d203c 	ldr	r2, [sp, #60]
  55df68:	e063e00a 	rsb	lr, r3, sl
  55df6c:	e7968008 	ldr	r8, [r6, r8]
  55df70:	e3e01000 	mvn	r1, #0	; 0x0
  55df74:	e3a0c000 	mov	ip, #0	; 0x0
  55df78:	e1a0e14e 	asr	lr, lr, #2
  55df7c:	e58dc010 	str	ip, [sp, #16]
  55df80:	e58dc008 	str	ip, [sp, #8]
  55df84:	e288c00c 	add	ip, r8, #12	; 0xc
  55df88:	e0000e90 	mul	r0, r0, lr
  55df8c:	e58d102c 	str	r1, [sp, #44]
  55df90:	e58d1014 	str	r1, [sp, #20]
  55df94:	e58d1018 	str	r1, [sp, #24]
  55df98:	e1520000 	cmp	r2, r0
  55df9c:	e58dc038 	str	ip, [sp, #56]
  55dfa0:	e58d101c 	str	r1, [sp, #28]
  55dfa4:	e58d1020 	str	r1, [sp, #32]
  55dfa8:	e58d1024 	str	r1, [sp, #36]
  55dfac:	e58d1028 	str	r1, [sp, #40]
  55dfb0:	3a000022 	bcc	55e040 <_ZN11TrackingLog7LoadLogEv+0x174>
  55dfb4:	e28d3010 	add	r3, sp, #16	; 0x10
  55dfb8:	e0602002 	rsb	r2, r0, r2
  55dfbc:	e1a0100a 	mov	r1, sl
  55dfc0:	e2433008 	sub	r3, r3, #8	; 0x8
  55dfc4:	e2840004 	add	r0, r4, #4	; 0x4
  55dfc8:	eb0002e9 	bl	55eb74 <_ZNSt6vectorI16TrackingLogEntrySaIS0_EE6insertEN9__gnu_cxx17__normal_iteratorIPS0_S2_EEjRKS0_>
  55dfcc:	e59da038 	ldr	sl, [sp, #56]
  55dfd0:	e24aa00c 	sub	sl, sl, #12	; 0xc
  55dfd4:	e15a0008 	cmp	sl, r8
  55dfd8:	1a000033 	bne	55e0ac <_ZN11TrackingLog7LoadLogEv+0x1e0>
  55dfdc:	e5943004 	ldr	r3, [r4, #4]
  55dfe0:	e3049ec5 	movw	r9, #20165	; 0x4ec5
  55dfe4:	e5942008 	ldr	r2, [r4, #8]
  55dfe8:	e34c94ec 	movt	r9, #50412	; 0xc4ec
  55dfec:	e0632002 	rsb	r2, r3, r2
  55dff0:	e1a02142 	asr	r2, r2, #2
  55dff4:	e0020299 	mul	r2, r9, r2
  55dff8:	e3520000 	cmp	r2, #0	; 0x0
  55dffc:	0affffc6 	beq	55df1c <_ZN11TrackingLog7LoadLogEv+0x50>
  55e000:	e3a00000 	mov	r0, #0	; 0x0
  55e004:	e3a0a034 	mov	sl, #52	; 0x34
  55e008:	e1a08000 	mov	r8, r0
  55e00c:	e020309a 	mla	r0, sl, r0, r3
  55e010:	e1a01005 	mov	r1, r5
  55e014:	ebfffd4e 	bl	55d554 <_ZN16TrackingLogEntry4loadER10FileStream>
  55e018:	e5943004 	ldr	r3, [r4, #4]
  55e01c:	e5942008 	ldr	r2, [r4, #8]
  55e020:	e2888001 	add	r8, r8, #1	; 0x1
  55e024:	e1a00008 	mov	r0, r8
  55e028:	e0632002 	rsb	r2, r3, r2
  55e02c:	e1a02142 	asr	r2, r2, #2
  55e030:	e0020299 	mul	r2, r9, r2
  55e034:	e1580002 	cmp	r8, r2
  55e038:	3afffff3 	bcc	55e00c <_ZN11TrackingLog7LoadLogEv+0x140>
  55e03c:	eaffffb6 	b	55df1c <_ZN11TrackingLog7LoadLogEv+0x50>
  55e040:	e3a01034 	mov	r1, #52	; 0x34
  55e044:	e0233291 	mla	r3, r1, r2, r3
  55e048:	e153000a 	cmp	r3, sl
  55e04c:	0a000007 	beq	55e070 <_ZN11TrackingLog7LoadLogEv+0x1a4>
  55e050:	e1a09003 	mov	r9, r3
  55e054:	e599b030 	ldr	fp, [r9, #48]
  55e058:	e24bb00c 	sub	fp, fp, #12	; 0xc
  55e05c:	e15b0008 	cmp	fp, r8
  55e060:	1a000004 	bne	55e078 <_ZN11TrackingLog7LoadLogEv+0x1ac>
  55e064:	e2899034 	add	r9, r9, #52	; 0x34
  55e068:	e159000a 	cmp	r9, sl
  55e06c:	1afffff8 	bne	55e054 <_ZN11TrackingLog7LoadLogEv+0x188>
  55e070:	e5843008 	str	r3, [r4, #8]
  55e074:	eaffffd4 	b	55dfcc <_ZN11TrackingLog7LoadLogEv+0x100>
  55e078:	e28b0008 	add	r0, fp, #8	; 0x8
  55e07c:	e3e01000 	mvn	r1, #0	; 0x0
  55e080:	e58d3004 	str	r3, [sp, #4]
  55e084:	eb1c9795 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  55e088:	e59d3004 	ldr	r3, [sp, #4]
  55e08c:	e3500000 	cmp	r0, #0	; 0x0
  55e090:	cafffff3 	bgt	55e064 <_ZN11TrackingLog7LoadLogEv+0x198>
  55e094:	e1a0000b 	mov	r0, fp
  55e098:	e3a01000 	mov	r1, #0	; 0x0
  55e09c:	ebf8b8b7 	bl	38c380 <_Z10CustomFreePvi>
  55e0a0:	e59d3004 	ldr	r3, [sp, #4]
  55e0a4:	eaffffee 	b	55e064 <_ZN11TrackingLog7LoadLogEv+0x198>
  55e0a8:	ebf84a5f 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  55e0ac:	e28a0008 	add	r0, sl, #8	; 0x8
  55e0b0:	e3e01000 	mvn	r1, #0	; 0x0
  55e0b4:	eb1c9789 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  55e0b8:	e3500000 	cmp	r0, #0	; 0x0
  55e0bc:	caffffc6 	bgt	55dfdc <_ZN11TrackingLog7LoadLogEv+0x110>
  55e0c0:	e1a0000a 	mov	r0, sl
  55e0c4:	e3a01000 	mov	r1, #0	; 0x0
  55e0c8:	ebf8b8ac 	bl	38c380 <_Z10CustomFreePvi>
  55e0cc:	eaffffc2 	b	55dfdc <_ZN11TrackingLog7LoadLogEv+0x110>
  55e0d0:	009275c8 	.word	0x009275c8
  55e0d4:	00004038 	.word	0x00004038
  55e0d8:	008cb8e8 	.word	0x008cb8e8
  55e0dc:	000041b8 	.word	0x000041b8
