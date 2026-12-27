/* _Z17GetLowResFarPlanev
 * GetLowResFarPlane()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12256
 * Address: 0x00469710  Size: 0xd8
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GetLowResFarPlane
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 12256
 * Status: analysis listing
 */

00469710 <_Z17GetLowResFarPlanev>:
  469710:	e92d4010 	push	{r4, lr}
  469714:	ed2d8b02 	vstmdb	sp!, {d8}
  469718:	e24dd010 	sub	sp, sp, #16	; 0x10
  46971c:	ebfcf95f 	bl	3a7ca0 <_Z25GetLowResFarPlaneDistancev>
  469720:	eddf7a2b 	flds	s15, [pc, #172]
  469724:	ee080a10 	fmsr	s16, r0
  469728:	eeb48ae7 	fcmpes	s16, s15
  46972c:	eef1fa10 	fmstat
  469730:	5a000020 	bpl	4697b8 <_Z17GetLowResFarPlanev+0xa8>
  469734:	e59f30a8 	ldr	r3, [pc, #168]	; 4697e4 <_Z17GetLowResFarPlanev+0xd4>
  469738:	e79f3003 	ldr	r3, [pc, r3]
  46973c:	e5934000 	ldr	r4, [r3]
  469740:	e3540000 	cmp	r4, #0	; 0x0
  469744:	0a000020 	beq	4697cc <_Z17GetLowResFarPlanev+0xbc>
  469748:	e5943000 	ldr	r3, [r4]
  46974c:	e1a00004 	mov	r0, r4
  469750:	e1a0e00f 	mov	lr, pc
  469754:	e593f140 	ldr	pc, [r3, #320]
  469758:	e3500000 	cmp	r0, #0	; 0x0
  46975c:	11a04000 	movne	r4, r0
  469760:	e28d0004 	add	r0, sp, #4	; 0x4
  469764:	e1a01004 	mov	r1, r4
  469768:	e5943000 	ldr	r3, [r4]
  46976c:	e1a0e00f 	mov	lr, pc
  469770:	e593f06c 	ldr	pc, [r3, #108]
  469774:	eddd6a03 	flds	s13, [sp, #12]
  469778:	eddf7a16 	flds	s15, [pc, #88]
  46977c:	ee766ae7 	fsubs	s13, s13, s15
  469780:	eddf7a15 	flds	s15, [pc, #84]
  469784:	ed9f7a12 	flds	s14, [pc, #72]
  469788:	eec66aa7 	fdivs	s13, s13, s15
  46978c:	ee777a48 	fsubs	s15, s14, s16
  469790:	eeb06a48 	fcpys	s12, s16
  469794:	ee066aa7 	fmacs	s12, s13, s15
  469798:	eeb46ac7 	fcmpes	s12, s14
  46979c:	eef07a46 	fcpys	s15, s12
  4697a0:	eef1fa10 	fmstat
  4697a4:	cef07a47 	fcpysgt	s15, s14
  4697a8:	ca000003 	bgt	4697bc <_Z17GetLowResFarPlanev+0xac>
  4697ac:	eeb48ae7 	fcmpes	s16, s15
  4697b0:	eef1fa10 	fmstat
  4697b4:	da000000 	ble	4697bc <_Z17GetLowResFarPlanev+0xac>
  4697b8:	eef07a48 	fcpys	s15, s16
  4697bc:	ee170a90 	fmrs	r0, s15
  4697c0:	e28dd010 	add	sp, sp, #16	; 0x10
  4697c4:	ecbd8b02 	vldmia	sp!, {d8}
  4697c8:	e8bd8010 	pop	{r4, pc}
  4697cc:	eddf6a03 	flds	s13, [pc, #12]
  4697d0:	eaffffe8 	b	469778 <_Z17GetLowResFarPlanev+0x68>
  4697d4:	476a6000 	.word	0x476a6000
  4697d8:	447a0000 	.word	0x447a0000
  4697dc:	457a0000 	.word	0x457a0000
  4697e0:	00000000 	.word	0x00000000
  4697e4:	00a1f4b4 	.word	0x00a1f4b4
