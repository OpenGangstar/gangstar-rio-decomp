/* _ZN7Vehicle21_calculatePercentSkidEf
 * Vehicle::_calculatePercentSkid(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 673
 * Address: 0x00620c48  Size: 0x90
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 673
 * Status: analysis listing
 */

00620c48 <_ZN7Vehicle21_calculatePercentSkidEf>:
  620c48:	e92d4010 	push	{r4, lr}
  620c4c:	ed2d8b02 	vstmdb	sp!, {d8}
  620c50:	e5903000 	ldr	r3, [r0]
  620c54:	ee081a10 	fmsr	s16, r1
  620c58:	e1a04000 	mov	r4, r0
  620c5c:	e1a0e00f 	mov	lr, pc
  620c60:	e593f148 	ldr	pc, [r3, #328]
  620c64:	eeb27a0e 	fconsts	s14, #46
  620c68:	ee070a90 	fmsr	s15, r0
  620c6c:	ee277a87 	fmuls	s14, s15, s14
  620c70:	eeb47ac8 	fcmpes	s14, s16
  620c74:	eef1fa10 	fmstat
  620c78:	5a000011 	bpl	620cc4 <_ZN7Vehicle21_calculatePercentSkidEf+0x7c>
  620c7c:	ed9f7a12 	flds	s14, [pc, #72]
  620c80:	ee277a87 	fmuls	s14, s15, s14
  620c84:	e2844e51 	add	r4, r4, #1296	; 0x510
  620c88:	eeb47ac8 	fcmpes	s14, s16
  620c8c:	eef1fa10 	fmstat
  620c90:	8eba6a0e 	fconstshi	s12, #174
  620c94:	8dd46a00 	fldshi	s13, [r4]
  620c98:	9d947a00 	fldsls	s14, [r4]
  620c9c:	8e677a86 	fmulshi	s15, s15, s12
  620ca0:	8e377a27 	faddshi	s14, s14, s15
  620ca4:	8e388a27 	faddshi	s16, s16, s15
  620ca8:	8ec87a07 	fdivshi	s15, s16, s14
  620cac:	8e277aa6 	fmulshi	s14, s15, s13
  620cb0:	eddf7a06 	flds	s15, [pc, #24]
  620cb4:	ee677a27 	fmuls	s15, s14, s15
  620cb8:	ee170a90 	fmrs	r0, s15
  620cbc:	ecbd8b02 	vldmia	sp!, {d8}
  620cc0:	e8bd8010 	pop	{r4, pc}
  620cc4:	eddf7a02 	flds	s15, [pc, #8]
  620cc8:	eafffffa 	b	620cb8 <_ZN7Vehicle21_calculatePercentSkidEf+0x70>
  620ccc:	420c0000 	.word	0x420c0000
  620cd0:	3f19999a 	.word	0x3f19999a
  620cd4:	00000000 	.word	0x00000000
