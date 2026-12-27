/* _ZN6Weapon5debugEPN6glitch5video12IVideoDriverE
 * Weapon::debug(glitch::video::IVideoDriver*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6289
 * Address: 0x0044748c  Size: 0x11c
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Weapon
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 6289
 * Status: analysis listing
 */

0044748c <_ZN6Weapon5debugEPN6glitch5video12IVideoDriverE>:
  44748c:	e92d4070 	push	{r4, r5, r6, lr}
  447490:	ed2d8b02 	vstmdb	sp!, {d8}
  447494:	e24dd040 	sub	sp, sp, #64	; 0x40
  447498:	e1a04000 	mov	r4, r0
  44749c:	eb000a1e 	bl	449d1c <_ZNK6Weapon13getWeaponTypeEv>
  4474a0:	e3500001 	cmp	r0, #1	; 0x1
  4474a4:	0a000020 	beq	44752c <_ZN6Weapon5debugEPN6glitch5video12IVideoDriverE+0xa0>
  4474a8:	e28d5034 	add	r5, sp, #52	; 0x34
  4474ac:	e1a01004 	mov	r1, r4
  4474b0:	e1a00005 	mov	r0, r5
  4474b4:	ed9f8a3a 	flds	s16, [pc, #232]
  4474b8:	ebfffd41 	bl	4469c4 <_ZNK6Weapon19getWeaponShootStartEv>
  4474bc:	e28d0028 	add	r0, sp, #40	; 0x28
  4474c0:	e1a01004 	mov	r1, r4
  4474c4:	e28d601c 	add	r6, sp, #28	; 0x1c
  4474c8:	ebfffd5c 	bl	446a40 <_ZNK6Weapon23getWeaponShootDirectionEv>
  4474cc:	ed9d6a0a 	flds	s12, [sp, #40]
  4474d0:	eddd6a0d 	flds	s13, [sp, #52]
  4474d4:	ee466a08 	fmacs	s13, s12, s16
  4474d8:	ed9d7a0e 	flds	s14, [sp, #56]
  4474dc:	ed9d6a0b 	flds	s12, [sp, #44]
  4474e0:	eddd7a0f 	flds	s15, [sp, #60]
  4474e4:	e3a02000 	mov	r2, #0	; 0x0
  4474e8:	e7c7201f 	bfc	r2, #0, #8
  4474ec:	e1a00005 	mov	r0, r5
  4474f0:	e3822cff 	orr	r2, r2, #65280	; 0xff00
  4474f4:	e1a01006 	mov	r1, r6
  4474f8:	e7d7281f 	bfc	r2, #16, #8
  4474fc:	e38224ff 	orr	r2, r2, #-16777216	; 0xff000000
  447500:	ee067a08 	fmacs	s14, s12, s16
  447504:	edcd6a07 	fsts	s13, [sp, #28]
  447508:	eddd6a0c 	flds	s13, [sp, #48]
  44750c:	ee467a88 	fmacs	s15, s13, s16
  447510:	ed8d7a08 	fsts	s14, [sp, #32]
  447514:	edcd7a09 	fsts	s15, [sp, #36]
  447518:	ebfdafb9 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  44751c:	e1a00004 	mov	r0, r4
  447520:	eb000a2b 	bl	449dd4 <_ZNK6Weapon8isDoubleEv>
  447524:	e3500000 	cmp	r0, #0	; 0x0
  447528:	1a000002 	bne	447538 <_ZN6Weapon5debugEPN6glitch5video12IVideoDriverE+0xac>
  44752c:	e28dd040 	add	sp, sp, #64	; 0x40
  447530:	ecbd8b02 	vldmia	sp!, {d8}
  447534:	e8bd8070 	pop	{r4, r5, r6, pc}
  447538:	e1a00006 	mov	r0, r6
  44753c:	e1a01004 	mov	r1, r4
  447540:	ebfffd32 	bl	446a10 <_ZNK6Weapon25getSecondWeaponShootStartEv>
  447544:	e1a01004 	mov	r1, r4
  447548:	e28d0004 	add	r0, sp, #4	; 0x4
  44754c:	ebfffd61 	bl	446ad8 <_ZNK6Weapon29getSecondWeaponShootDirectionEv>
  447550:	ed9d6a01 	flds	s12, [sp, #4]
  447554:	eddd6a07 	flds	s13, [sp, #28]
  447558:	ee466a08 	fmacs	s13, s12, s16
  44755c:	eddd7a08 	flds	s15, [sp, #32]
  447560:	ed9d7a09 	flds	s14, [sp, #36]
  447564:	ed9d6a03 	flds	s12, [sp, #12]
  447568:	e3a02000 	mov	r2, #0	; 0x0
  44756c:	e7c7201f 	bfc	r2, #0, #8
  447570:	e1a00006 	mov	r0, r6
  447574:	e3822cff 	orr	r2, r2, #65280	; 0xff00
  447578:	e28d1010 	add	r1, sp, #16	; 0x10
  44757c:	e7d7281f 	bfc	r2, #16, #8
  447580:	e38224ff 	orr	r2, r2, #-16777216	; 0xff000000
  447584:	ee067a08 	fmacs	s14, s12, s16
  447588:	edcd6a04 	fsts	s13, [sp, #16]
  44758c:	eddd6a02 	flds	s13, [sp, #8]
  447590:	ee467a88 	fmacs	s15, s13, s16
  447594:	ed8d7a06 	fsts	s14, [sp, #24]
  447598:	edcd7a05 	fsts	s15, [sp, #20]
  44759c:	ebfdaf98 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  4475a0:	eaffffe1 	b	44752c <_ZN6Weapon5debugEPN6glitch5video12IVideoDriverE+0xa0>
  4475a4:	43480000 	.word	0x43480000
