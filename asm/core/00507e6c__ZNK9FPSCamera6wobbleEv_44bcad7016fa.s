/* _ZNK9FPSCamera6wobbleEv
 * FPSCamera::wobble() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19183
 * Address: 0x00507e6c  Size: 0xc0
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:FPSCamera
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 19183
 * Status: analysis listing
 */

00507e6c <_ZNK9FPSCamera6wobbleEv>:
  507e6c:	e59f20b0 	ldr	r2, [pc, #176]	; 507f24 <_ZNK9FPSCamera6wobbleEv+0xb8>
  507e70:	e3073abc 	movw	r3, #31420	; 0x7abc
  507e74:	e92d4010 	push	{r4, lr}
  507e78:	ed2d8b04 	vstmdb	sp!, {d8-d9}
  507e7c:	e79f2002 	ldr	r2, [pc, r2]
  507e80:	e3403001 	movt	r3, #1	; 0x1
  507e84:	e1a04000 	mov	r4, r0
  507e88:	e5922000 	ldr	r2, [r2]
  507e8c:	e7923003 	ldr	r3, [r2, r3]
  507e90:	e593301c 	ldr	r3, [r3, #28]
  507e94:	e1a00003 	mov	r0, r3
  507e98:	e5933000 	ldr	r3, [r3]
  507e9c:	e1a0e00f 	mov	lr, pc
  507ea0:	e593f010 	ldr	pc, [r3, #16]
  507ea4:	eddf7a1b 	flds	s15, [pc, #108]
  507ea8:	ee060a90 	fmsr	s13, r0
  507eac:	eeb88a66 	fuitos	s16, s13
  507eb0:	ee686a27 	fmuls	s13, s16, s15
  507eb4:	ee160a90 	fmrs	r0, s13
  507eb8:	ebf9a4e2 	bl	371248 <_ZN3glf11GlobalsBaseD1Ev-0x300>
  507ebc:	eddf7a16 	flds	s15, [pc, #88]
  507ec0:	ee287a27 	fmuls	s14, s16, s15
  507ec4:	ee080a90 	fmsr	s17, r0
  507ec8:	ee170a10 	fmrs	r0, s14
  507ecc:	ebf9a4dd 	bl	371248 <_ZN3glf11GlobalsBaseD1Ev-0x300>
  507ed0:	eddf7a12 	flds	s15, [pc, #72]
  507ed4:	ee686a27 	fmuls	s13, s16, s15
  507ed8:	ee090a10 	fmsr	s18, r0
  507edc:	ee160a90 	fmrs	r0, s13
  507ee0:	ebf9a4d8 	bl	371248 <_ZN3glf11GlobalsBaseD1Ev-0x300>
  507ee4:	e59f303c 	ldr	r3, [pc, #60]	; 507f28 <_ZNK9FPSCamera6wobbleEv+0xbc>
  507ee8:	e79f3003 	ldr	r3, [pc, r3]
  507eec:	edd37a00 	flds	s15, [r3]
  507ef0:	ee686aa7 	fmuls	s13, s17, s15
  507ef4:	ee297a27 	fmuls	s14, s18, s15
  507ef8:	edc46a00 	fsts	s13, [r4]
  507efc:	ed847a01 	fsts	s14, [r4, #4]
  507f00:	ee060a90 	fmsr	s13, r0
  507f04:	ee667aa7 	fmuls	s15, s13, s15
  507f08:	e1a00004 	mov	r0, r4
  507f0c:	edc47a02 	fsts	s15, [r4, #8]
  507f10:	ecbd8b04 	vldmia	sp!, {d8-d9}
  507f14:	e8bd8010 	pop	{r4, pc}
  507f18:	3b03126f 	.word	0x3b03126f
  507f1c:	3b23d70a 	.word	0x3b23d70a
  507f20:	3b30f27c 	.word	0x3b30f27c
  507f24:	00981e08 	.word	0x00981e08
  507f28:	00981e3c 	.word	0x00981e3c
