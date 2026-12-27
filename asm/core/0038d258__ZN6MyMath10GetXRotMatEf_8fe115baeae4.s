/* _ZN6MyMath10GetXRotMatEf
 * MyMath::GetXRotMat(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4897
 * Address: 0x0038d258  Size: 0x158
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:MyMath
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 4897
 * Status: analysis listing
 */

0038d258 <_ZN6MyMath10GetXRotMatEf>:
  38d258:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  38d25c:	ed2d8b06 	vstmdb	sp!, {d8-d10}
  38d260:	eeb79a00 	fconsts	s18, #112
  38d264:	ee061a10 	fmsr	s12, r1
  38d268:	e24dd080 	sub	sp, sp, #128	; 0x80
  38d26c:	e1a04000 	mov	r4, r0
  38d270:	eddf8a4d 	flds	s17, [pc, #308]
  38d274:	edcd8a1d 	fsts	s17, [sp, #116]
  38d278:	edcd8a1e 	fsts	s17, [sp, #120]
  38d27c:	edcd8a1f 	fsts	s17, [sp, #124]
  38d280:	e28d6030 	add	r6, sp, #48	; 0x30
  38d284:	e28d5060 	add	r5, sp, #96	; 0x60
  38d288:	e28d7020 	add	r7, sp, #32	; 0x20
  38d28c:	e28d8050 	add	r8, sp, #80	; 0x50
  38d290:	e28da010 	add	sl, sp, #16	; 0x10
  38d294:	e28d9040 	add	r9, sp, #64	; 0x40
  38d298:	eeb7aac6 	fcvtds	d10, s12
  38d29c:	ed8d9a1c 	fsts	s18, [sp, #112]
  38d2a0:	ec510b1a 	vmov	r0, r1, d10
  38d2a4:	ebff8d68 	bl	37084c <_ZN3glf11GlobalsBaseD1Ev-0xcfc>
  38d2a8:	ec410b17 	vmov	d7, r0, r1
  38d2ac:	ec510b1a 	vmov	r0, r1, d10
  38d2b0:	eeb78bc7 	fcvtsd	s16, d7
  38d2b4:	ebff8d10 	bl	3706fc <_ZN3glf11GlobalsBaseD1Ev-0xe4c>
  38d2b8:	e28d3070 	add	r3, sp, #112	; 0x70
  38d2bc:	edcd8a18 	fsts	s17, [sp, #96]
  38d2c0:	edcd8a1b 	fsts	s17, [sp, #108]
  38d2c4:	edcd8a14 	fsts	s17, [sp, #80]
  38d2c8:	edcd8a17 	fsts	s17, [sp, #92]
  38d2cc:	edcd8a12 	fsts	s17, [sp, #72]
  38d2d0:	ed8d9a13 	fsts	s18, [sp, #76]
  38d2d4:	edcd8a10 	fsts	s17, [sp, #64]
  38d2d8:	edcd8a11 	fsts	s17, [sp, #68]
  38d2dc:	e1a0c00d 	mov	ip, sp
  38d2e0:	ed8d8a19 	fsts	s16, [sp, #100]
  38d2e4:	ed8d8a16 	fsts	s16, [sp, #88]
  38d2e8:	ec410b16 	vmov	d6, r0, r1
  38d2ec:	eef77bc6 	fcvtsd	s15, d6
  38d2f0:	e893000f 	ldm	r3, {r0, r1, r2, r3}
  38d2f4:	e886000f 	stm	r6, {r0, r1, r2, r3}
  38d2f8:	edcd7a1a 	fsts	s15, [sp, #104]
  38d2fc:	eef17a67 	fnegs	s15, s15
  38d300:	e895000f 	ldm	r5, {r0, r1, r2, r3}
  38d304:	edcd7a15 	fsts	s15, [sp, #84]
  38d308:	e887000f 	stm	r7, {r0, r1, r2, r3}
  38d30c:	e898000f 	ldm	r8, {r0, r1, r2, r3}
  38d310:	e88a000f 	stm	sl, {r0, r1, r2, r3}
  38d314:	eddd7a0c 	flds	s15, [sp, #48]
  38d318:	edc47a00 	fsts	s15, [r4]
  38d31c:	e899000f 	ldm	r9, {r0, r1, r2, r3}
  38d320:	eddd7a08 	flds	s15, [sp, #32]
  38d324:	edc47a04 	fsts	s15, [r4, #16]
  38d328:	eddd7a04 	flds	s15, [sp, #16]
  38d32c:	edc47a08 	fsts	s15, [r4, #32]
  38d330:	eddd7a0d 	flds	s15, [sp, #52]
  38d334:	edc47a01 	fsts	s15, [r4, #4]
  38d338:	eddd7a09 	flds	s15, [sp, #36]
  38d33c:	edc47a05 	fsts	s15, [r4, #20]
  38d340:	e88c000f 	stm	ip, {r0, r1, r2, r3}
  38d344:	eddd7a00 	flds	s15, [sp]
  38d348:	edc47a0c 	fsts	s15, [r4, #48]
  38d34c:	e1a00004 	mov	r0, r4
  38d350:	eddd7a05 	flds	s15, [sp, #20]
  38d354:	edc47a09 	fsts	s15, [r4, #36]
  38d358:	eddd7a01 	flds	s15, [sp, #4]
  38d35c:	edc47a0d 	fsts	s15, [r4, #52]
  38d360:	eddd7a0e 	flds	s15, [sp, #56]
  38d364:	edc47a02 	fsts	s15, [r4, #8]
  38d368:	eddd7a0a 	flds	s15, [sp, #40]
  38d36c:	edc47a06 	fsts	s15, [r4, #24]
  38d370:	eddd7a06 	flds	s15, [sp, #24]
  38d374:	edc47a0a 	fsts	s15, [r4, #40]
  38d378:	eddd7a02 	flds	s15, [sp, #8]
  38d37c:	edc47a0e 	fsts	s15, [r4, #56]
  38d380:	eddd7a0f 	flds	s15, [sp, #60]
  38d384:	edc47a03 	fsts	s15, [r4, #12]
  38d388:	eddd7a0b 	flds	s15, [sp, #44]
  38d38c:	edc47a07 	fsts	s15, [r4, #28]
  38d390:	eddd7a07 	flds	s15, [sp, #28]
  38d394:	edc47a0b 	fsts	s15, [r4, #44]
  38d398:	eddd7a03 	flds	s15, [sp, #12]
  38d39c:	edc47a0f 	fsts	s15, [r4, #60]
  38d3a0:	e28dd080 	add	sp, sp, #128	; 0x80
  38d3a4:	ecbd8b06 	vldmia	sp!, {d8-d10}
  38d3a8:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  38d3ac:	00000000 	.word	0x00000000
