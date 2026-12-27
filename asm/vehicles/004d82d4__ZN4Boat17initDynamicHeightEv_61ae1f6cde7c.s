/* _ZN4Boat17initDynamicHeightEv
 * Boat::initDynamicHeight()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21467
 * Address: 0x004d82d4  Size: 0xb8
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Boat; source candidate from embedded path
 * Source file candidate: Boat.cpp
 * Section: .text
 * Alias symbol indices: 21467
 * Status: analysis listing
 */

004d82d4 <_ZN4Boat17initDynamicHeightEv>:
  4d82d4:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  4d82d8:	ed2d8b02 	vstmdb	sp!, {d8}
  4d82dc:	e59032dc 	ldr	r3, [r0, #732]
  4d82e0:	e24dd014 	sub	sp, sp, #20	; 0x14
  4d82e4:	e1a05000 	mov	r5, r0
  4d82e8:	e3530000 	cmp	r3, #0	; 0x0
  4d82ec:	da000023 	ble	4d8380 <_ZN4Boat17initDynamicHeightEv+0xac>
  4d82f0:	e3a04000 	mov	r4, #0	; 0x0
  4d82f4:	e59072e0 	ldr	r7, [r0, #736]
  4d82f8:	e1a06004 	mov	r6, r4
  4d82fc:	ed9f8a21 	flds	s16, [pc, #132]
  4d8300:	e0877004 	add	r7, r7, r4
  4d8304:	e595002c 	ldr	r0, [r5, #44]
  4d8308:	e287100c 	add	r1, r7, #12	; 0xc
  4d830c:	e2866001 	add	r6, r6, #1	; 0x1
  4d8310:	ebfbfc6f 	bl	3d74d4 <_ZN16PhysicAttributes14GetWaterHeightERKN6glitch4core8vector3dIfEE>
  4d8314:	e5870014 	str	r0, [r7, #20]
  4d8318:	e59532dc 	ldr	r3, [r5, #732]
  4d831c:	e59572e0 	ldr	r7, [r5, #736]
  4d8320:	e1530006 	cmp	r3, r6
  4d8324:	e0873004 	add	r3, r7, r4
  4d8328:	e2844050 	add	r4, r4, #80	; 0x50
  4d832c:	edd37a05 	flds	s15, [r3, #20]
  4d8330:	ee388a27 	fadds	s16, s16, s15
  4d8334:	cafffff1 	bgt	4d8300 <_ZN4Boat17initDynamicHeightEv+0x2c>
  4d8338:	e28d4004 	add	r4, sp, #4	; 0x4
  4d833c:	e1a01005 	mov	r1, r5
  4d8340:	e1a00004 	mov	r0, r4
  4d8344:	e5953000 	ldr	r3, [r5]
  4d8348:	e1a0e00f 	mov	lr, pc
  4d834c:	e593f06c 	ldr	pc, [r3, #108]
  4d8350:	edd57ab7 	flds	s15, [r5, #732]
  4d8354:	eef87ae7 	fsitos	s15, s15
  4d8358:	e5953000 	ldr	r3, [r5]
  4d835c:	e1a00005 	mov	r0, r5
  4d8360:	e1a01004 	mov	r1, r4
  4d8364:	eec87a27 	fdivs	s15, s16, s15
  4d8368:	edcd7a03 	fsts	s15, [sp, #12]
  4d836c:	e1a0e00f 	mov	lr, pc
  4d8370:	e593f07c 	ldr	pc, [r3, #124]
  4d8374:	e28dd014 	add	sp, sp, #20	; 0x14
  4d8378:	ecbd8b02 	vldmia	sp!, {d8}
  4d837c:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  4d8380:	ed9f8a00 	flds	s16, [pc]
  4d8384:	eaffffeb 	b	4d8338 <_ZN4Boat17initDynamicHeightEv+0x64>
  4d8388:	00000000 	.word	0x00000000
