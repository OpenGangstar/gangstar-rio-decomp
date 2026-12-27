/* _ZN16PhysicAttributes14GetWaterHeightERKN6glitch4core8vector3dIfEE
 * PhysicAttributes::GetWaterHeight(glitch::core::vector3d<float> const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35814
 * Address: 0x003d74d4  Size: 0xb4
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:PhysicAttributes; source candidate from embedded path
 * Source file candidate: PhysicAttributes.cpp
 * Section: .text
 * Alias symbol indices: 35814
 * Status: analysis listing
 */

003d74d4 <_ZN16PhysicAttributes14GetWaterHeightERKN6glitch4core8vector3dIfEE>:
  3d74d4:	e59f20a8 	ldr	r2, [pc, #168]	; 3d7584 <_ZN16PhysicAttributes14GetWaterHeightERKN6glitch4core8vector3dIfEE+0xb0>
  3d74d8:	eddf7a25 	flds	s15, [pc, #148]
  3d74dc:	e92d4010 	push	{r4, lr}
  3d74e0:	ed2d8b02 	vstmdb	sp!, {d8}
  3d74e4:	e79f2002 	ldr	r2, [pc, r2]
  3d74e8:	ed927a00 	flds	s14, [r2]
  3d74ec:	ee277a27 	fmuls	s14, s14, s15
  3d74f0:	e30139f1 	movw	r3, #6641	; 0x19f1
  3d74f4:	e3403576 	movt	r3, #1398	; 0x576
  3d74f8:	e1a04000 	mov	r4, r0
  3d74fc:	edd17a00 	flds	s15, [r1]
  3d7500:	ed9f8a1c 	flds	s16, [pc, #112]
  3d7504:	ee181a10 	fmrs	r1, s16
  3d7508:	eebc7ac7 	ftouizs	s14, s14
  3d750c:	ee172a10 	fmrs	r2, s14
  3d7510:	e0830293 	umull	r0, r3, r3, r2
  3d7514:	ed9f7a18 	flds	s14, [pc, #96]
  3d7518:	e3010770 	movw	r0, #6000	; 0x1770
  3d751c:	eef07ae7 	fabss	s15, s15
  3d7520:	e1a033a3 	lsr	r3, r3, #7
  3d7524:	e0602390 	mls	r0, r0, r3, r2
  3d7528:	ee060a90 	fmsr	s13, r0
  3d752c:	eef86a66 	fuitos	s13, s13
  3d7530:	ee867a87 	fdivs	s14, s13, s14
  3d7534:	ee477a08 	fmacs	s15, s14, s16
  3d7538:	ee170a90 	fmrs	r0, s15
  3d753c:	ebfe667e 	bl	370f3c <_ZN3glf11GlobalsBaseD1Ev-0x60c>
  3d7540:	eddf7a0e 	flds	s15, [pc, #56]
  3d7544:	ee060a90 	fmsr	s13, r0
  3d7548:	ee867a88 	fdivs	s14, s13, s16
  3d754c:	ee676a27 	fmuls	s13, s14, s15
  3d7550:	ee160a90 	fmrs	r0, s13
  3d7554:	ebfe673b 	bl	371248 <_ZN3glf11GlobalsBaseD1Ev-0x300>
  3d7558:	eeb27a0e 	fconsts	s14, #46
  3d755c:	edd47a02 	flds	s15, [r4, #8]
  3d7560:	ee060a90 	fmsr	s13, r0
  3d7564:	ee467a87 	fmacs	s15, s13, s14
  3d7568:	ee170a90 	fmrs	r0, s15
  3d756c:	ecbd8b02 	vldmia	sp!, {d8}
  3d7570:	e8bd8010 	pop	{r4, pc}
  3d7574:	447a0000 	.word	0x447a0000
  3d7578:	451c4000 	.word	0x451c4000
  3d757c:	45bb8000 	.word	0x45bb8000
  3d7580:	40c90fdb 	.word	0x40c90fdb
  3d7584:	00aaeaa4 	.word	0x00aaeaa4
