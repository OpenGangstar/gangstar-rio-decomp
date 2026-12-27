/* _ZN4Path17getClosestSegmentERKN6glitch4core8vector3dIfEERS3_
 * Path::getClosestSegment(glitch::core::vector3d<float> const&, glitch::core::vector3d<float>&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19903
 * Address: 0x004af170  Size: 0x1ac
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:Path
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 19903
 * Status: analysis listing
 */

004af170 <_ZN4Path17getClosestSegmentERKN6glitch4core8vector3dIfEERS3_>:
  4af170:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  4af174:	ed2d8b02 	vstmdb	sp!, {d8}
  4af178:	e24dd03c 	sub	sp, sp, #60	; 0x3c
  4af17c:	ed9f8a65 	flds	s16, [pc, #404]
  4af180:	e3a04000 	mov	r4, #0	; 0x0
  4af184:	e1a09001 	mov	r9, r1
  4af188:	e58d3004 	str	r3, [sp, #4]
  4af18c:	e1a0a000 	mov	sl, r0
  4af190:	e59130a4 	ldr	r3, [r1, #164]
  4af194:	e1a0b004 	mov	fp, r4
  4af198:	edd37a00 	flds	s15, [r3]
  4af19c:	e1a05002 	mov	r5, r2
  4af1a0:	edc07a00 	fsts	s15, [r0]
  4af1a4:	e283200c 	add	r2, r3, #12	; 0xc
  4af1a8:	edd37a01 	flds	s15, [r3, #4]
  4af1ac:	edc07a01 	fsts	s15, [r0, #4]
  4af1b0:	edd37a02 	flds	s15, [r3, #8]
  4af1b4:	edc07a02 	fsts	s15, [r0, #8]
  4af1b8:	edd37a03 	flds	s15, [r3, #12]
  4af1bc:	edc07a03 	fsts	s15, [r0, #12]
  4af1c0:	edd27a01 	flds	s15, [r2, #4]
  4af1c4:	edc07a04 	fsts	s15, [r0, #16]
  4af1c8:	edd27a02 	flds	s15, [r2, #8]
  4af1cc:	edc07a05 	fsts	s15, [r0, #20]
  4af1d0:	e28d202c 	add	r2, sp, #44	; 0x2c
  4af1d4:	e58d2008 	str	r2, [sp, #8]
  4af1d8:	e28d2014 	add	r2, sp, #20	; 0x14
  4af1dc:	e59130a4 	ldr	r3, [r1, #164]
  4af1e0:	e58d200c 	str	r2, [sp, #12]
  4af1e4:	edd37a00 	flds	s15, [r3]
  4af1e8:	e59d2004 	ldr	r2, [sp, #4]
  4af1ec:	edc27a00 	fsts	s15, [r2]
  4af1f0:	edd37a01 	flds	s15, [r3, #4]
  4af1f4:	edc27a01 	fsts	s15, [r2, #4]
  4af1f8:	edd37a02 	flds	s15, [r3, #8]
  4af1fc:	edc27a02 	fsts	s15, [r2, #8]
  4af200:	e59930a4 	ldr	r3, [r9, #164]
  4af204:	e1a02005 	mov	r2, r5
  4af208:	e59960a8 	ldr	r6, [r9, #168]
  4af20c:	e083c004 	add	ip, r3, r4
  4af210:	e284400c 	add	r4, r4, #12	; 0xc
  4af214:	e0636006 	rsb	r6, r3, r6
  4af218:	e59d0008 	ldr	r0, [sp, #8]
  4af21c:	e59d100c 	ldr	r1, [sp, #12]
  4af220:	e0838004 	add	r8, r3, r4
  4af224:	e1a07146 	asr	r7, r6, #2
  4af228:	e0876107 	add	r6, r7, r7, lsl #2
  4af22c:	e0866206 	add	r6, r6, r6, lsl #4
  4af230:	e0866406 	add	r6, r6, r6, lsl #8
  4af234:	e0866806 	add	r6, r6, r6, lsl #16
  4af238:	e0876086 	add	r6, r7, r6, lsl #1
  4af23c:	e2466001 	sub	r6, r6, #1	; 0x1
  4af240:	e15b0006 	cmp	fp, r6
  4af244:	e28bb001 	add	fp, fp, #1	; 0x1
  4af248:	2a00002e 	bcs	4af308 <_ZN4Path17getClosestSegmentERKN6glitch4core8vector3dIfEERS3_+0x198>
  4af24c:	eddc7a00 	flds	s15, [ip]
  4af250:	e0833004 	add	r3, r3, r4
  4af254:	edcd7a05 	fsts	s15, [sp, #20]
  4af258:	eddc7a01 	flds	s15, [ip, #4]
  4af25c:	edcd7a06 	fsts	s15, [sp, #24]
  4af260:	eddc7a02 	flds	s15, [ip, #8]
  4af264:	edcd7a07 	fsts	s15, [sp, #28]
  4af268:	edd37a00 	flds	s15, [r3]
  4af26c:	edcd7a08 	fsts	s15, [sp, #32]
  4af270:	edd87a01 	flds	s15, [r8, #4]
  4af274:	edcd7a09 	fsts	s15, [sp, #36]
  4af278:	edd87a02 	flds	s15, [r8, #8]
  4af27c:	edcd7a0a 	fsts	s15, [sp, #40]
  4af280:	ebfc674f 	bl	3c8fc4 <_ZN16CollisionHelpers15getClosestPointERKN6glitch4core6line3dIfEERKNS1_8vector3dIfEE>
  4af284:	eddd5a0c 	flds	s11, [sp, #48]
  4af288:	edd57a01 	flds	s15, [r5, #4]
  4af28c:	ee757ae7 	fsubs	s15, s11, s15
  4af290:	ed9d5a0b 	flds	s10, [sp, #44]
  4af294:	edd56a00 	flds	s13, [r5]
  4af298:	ed9d6a0d 	flds	s12, [sp, #52]
  4af29c:	ed957a02 	flds	s14, [r5, #8]
  4af2a0:	ee677aa7 	fmuls	s15, s15, s15
  4af2a4:	ee756a66 	fsubs	s13, s10, s13
  4af2a8:	ee467aa6 	fmacs	s15, s13, s13
  4af2ac:	ee367a47 	fsubs	s14, s12, s14
  4af2b0:	ee477a07 	fmacs	s15, s14, s14
  4af2b4:	eeb48ae7 	fcmpes	s16, s15
  4af2b8:	eef1fa10 	fmstat
  4af2bc:	daffffcf 	ble	4af200 <_ZN4Path17getClosestSegmentERKN6glitch4core8vector3dIfEERS3_+0x90>
  4af2c0:	e59d3004 	ldr	r3, [sp, #4]
  4af2c4:	ed835a00 	fsts	s10, [r3]
  4af2c8:	edc35a01 	fsts	s11, [r3, #4]
  4af2cc:	ed836a02 	fsts	s12, [r3, #8]
  4af2d0:	eeb08a67 	fcpys	s16, s15
  4af2d4:	eddd7a05 	flds	s15, [sp, #20]
  4af2d8:	edca7a00 	fsts	s15, [sl]
  4af2dc:	eddd7a06 	flds	s15, [sp, #24]
  4af2e0:	edca7a01 	fsts	s15, [sl, #4]
  4af2e4:	eddd7a07 	flds	s15, [sp, #28]
  4af2e8:	edca7a02 	fsts	s15, [sl, #8]
  4af2ec:	eddd7a08 	flds	s15, [sp, #32]
  4af2f0:	edca7a03 	fsts	s15, [sl, #12]
  4af2f4:	eddd7a09 	flds	s15, [sp, #36]
  4af2f8:	edca7a04 	fsts	s15, [sl, #16]
  4af2fc:	eddd7a0a 	flds	s15, [sp, #40]
  4af300:	edca7a05 	fsts	s15, [sl, #20]
  4af304:	eaffffbd 	b	4af200 <_ZN4Path17getClosestSegmentERKN6glitch4core8vector3dIfEERS3_+0x90>
  4af308:	e1a0000a 	mov	r0, sl
  4af30c:	e28dd03c 	add	sp, sp, #60	; 0x3c
  4af310:	ecbd8b02 	vldmia	sp!, {d8}
  4af314:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  4af318:	7f7fffff 	.word	0x7f7fffff
