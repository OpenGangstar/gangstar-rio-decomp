/* _ZN11TrackingLog7SaveLogEv
 * TrackingLog::SaveLog()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11513
 * Address: 0x0055e0e0  Size: 0xfc
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:TrackingLog; source candidate from embedded path
 * Source file candidate: TrackingLog.cpp
 * Section: .text
 * Alias symbol indices: 11513
 * Status: analysis listing
 */

0055e0e0 <_ZN11TrackingLog7SaveLogEv>:
  55e0e0:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  55e0e4:	e59f50e4 	ldr	r5, [pc, #228]	; 55e1d0 <_ZN11TrackingLog7SaveLogEv+0xf0>
  55e0e8:	e59f70e4 	ldr	r7, [pc, #228]	; 55e1d4 <_ZN11TrackingLog7SaveLogEv+0xf4>
  55e0ec:	e24ddd16 	sub	sp, sp, #1408	; 0x580
  55e0f0:	e08f5005 	add	r5, pc, r5
  55e0f4:	e24dd00c 	sub	sp, sp, #12	; 0xc
  55e0f8:	e59f10d8 	ldr	r1, [pc, #216]	; 55e1d8 <_ZN11TrackingLog7SaveLogEv+0xf8>
  55e0fc:	e28d4008 	add	r4, sp, #8	; 0x8
  55e100:	e7953007 	ldr	r3, [r5, r7]
  55e104:	e3a020a0 	mov	r2, #160	; 0xa0
  55e108:	e79f1001 	ldr	r1, [pc, r1]
  55e10c:	e1a06000 	mov	r6, r0
  55e110:	e1a00004 	mov	r0, r4
  55e114:	e5933000 	ldr	r3, [r3]
  55e118:	e58d3584 	str	r3, [sp, #1412]
  55e11c:	ebff5e87 	bl	535b40 <_ZN10FileStreamC1EPKci>
  55e120:	e1a00004 	mov	r0, r4
  55e124:	ebff5f5e 	bl	535ea4 <_ZNK10FileStream7IsValidEv>
  55e128:	e3500000 	cmp	r0, #0	; 0x0
  55e12c:	1a000009 	bne	55e158 <_ZN11TrackingLog7SaveLogEv+0x78>
  55e130:	e1a00004 	mov	r0, r4
  55e134:	ebff5eab 	bl	535be8 <_ZN10FileStreamD1Ev>
  55e138:	e7953007 	ldr	r3, [r5, r7]
  55e13c:	e59d2584 	ldr	r2, [sp, #1412]
  55e140:	e5933000 	ldr	r3, [r3]
  55e144:	e1520003 	cmp	r2, r3
  55e148:	1a00001f 	bne	55e1cc <_ZN11TrackingLog7SaveLogEv+0xec>
  55e14c:	e28ddf63 	add	sp, sp, #396	; 0x18c
  55e150:	e28ddb01 	add	sp, sp, #1024	; 0x400
  55e154:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
  55e158:	e5962004 	ldr	r2, [r6, #4]
  55e15c:	e3043ec5 	movw	r3, #20165	; 0x4ec5
  55e160:	e596c008 	ldr	ip, [r6, #8]
  55e164:	e34c34ec 	movt	r3, #50412	; 0xc4ec
  55e168:	e1a00004 	mov	r0, r4
  55e16c:	e2441004 	sub	r1, r4, #4	; 0x4
  55e170:	e062c00c 	rsb	ip, r2, ip
  55e174:	e3a02004 	mov	r2, #4	; 0x4
  55e178:	e1a0c14c 	asr	ip, ip, #2
  55e17c:	e0030c93 	mul	r3, r3, ip
  55e180:	e58d3004 	str	r3, [sp, #4]
  55e184:	ebff5f1f 	bl	535e08 <_ZN10FileStream5WriteEPKvi>
  55e188:	e59d3004 	ldr	r3, [sp, #4]
  55e18c:	e3530000 	cmp	r3, #0	; 0x0
  55e190:	da00000a 	ble	55e1c0 <_ZN11TrackingLog7SaveLogEv+0xe0>
  55e194:	e3a08000 	mov	r8, #0	; 0x0
  55e198:	e1a0a008 	mov	sl, r8
  55e19c:	e5960004 	ldr	r0, [r6, #4]
  55e1a0:	e1a01004 	mov	r1, r4
  55e1a4:	e28aa001 	add	sl, sl, #1	; 0x1
  55e1a8:	e0800008 	add	r0, r0, r8
  55e1ac:	e2888034 	add	r8, r8, #52	; 0x34
  55e1b0:	ebfffc9c 	bl	55d428 <_ZN16TrackingLogEntry4saveER10FileStream>
  55e1b4:	e59d3004 	ldr	r3, [sp, #4]
  55e1b8:	e153000a 	cmp	r3, sl
  55e1bc:	cafffff6 	bgt	55e19c <_ZN11TrackingLog7SaveLogEv+0xbc>
  55e1c0:	e1a00004 	mov	r0, r4
  55e1c4:	ebff5ef3 	bl	535d98 <_ZN10FileStream5CloseEv>
  55e1c8:	eaffffd8 	b	55e130 <_ZN11TrackingLog7SaveLogEv+0x50>
  55e1cc:	ebf84a16 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  55e1d0:	009273b4 	.word	0x009273b4
  55e1d4:	00004038 	.word	0x00004038
  55e1d8:	008cb6d4 	.word	0x008cb6d4
