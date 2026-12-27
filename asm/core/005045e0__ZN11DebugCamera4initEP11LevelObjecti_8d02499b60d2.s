/* _ZN11DebugCamera4initEP11LevelObjecti
 * DebugCamera::init(LevelObject*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26221
 * Address: 0x005045e0  Size: 0x1c4
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:DebugCamera
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 26221
 * Status: analysis listing
 */

005045e0 <_ZN11DebugCamera4initEP11LevelObjecti>:
  5045e0:	e92d43d0 	push	{r4, r6, r7, r8, r9, lr}
  5045e4:	ed2d8b04 	vstmdb	sp!, {d8-d9}
  5045e8:	e1a04000 	mov	r4, r0
  5045ec:	e24dd060 	sub	sp, sp, #96	; 0x60
  5045f0:	e3a02000 	mov	r2, #0	; 0x0
  5045f4:	ebfff286 	bl	501014 <_ZN6Camera4initEP11LevelObjecti>
  5045f8:	e5943004 	ldr	r3, [r4, #4]
  5045fc:	e3530000 	cmp	r3, #0	; 0x0
  504600:	0a000048 	beq	504728 <_ZN11DebugCamera4initEP11LevelObjecti+0x148>
  504604:	ebfa193b 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  504608:	e3a06002 	mov	r6, #2	; 0x2
  50460c:	ebfc79f1 	bl	422dd8 <_ZN11CHudManager4hideEv>
  504610:	e5943004 	ldr	r3, [r4, #4]
  504614:	eddf7a5f 	flds	s15, [pc, #380]
  504618:	edcd7a17 	fsts	s15, [sp, #92]
  50461c:	edcd7a15 	fsts	s15, [sp, #84]
  504620:	edcd7a16 	fsts	s15, [sp, #88]
  504624:	e593204c 	ldr	r2, [r3, #76]
  504628:	e3a07000 	mov	r7, #0	; 0x0
  50462c:	e1c281d8 	ldrd	r8, [r2, #24]
  504630:	e0080006 	and	r0, r8, r6
  504634:	e0091007 	and	r1, r9, r7
  504638:	e1902001 	orrs	r2, r0, r1
  50463c:	1a00003e 	bne	50473c <_ZN11DebugCamera4initEP11LevelObjecti+0x15c>
  504640:	e1a01003 	mov	r1, r3
  504644:	e28d0030 	add	r0, sp, #48	; 0x30
  504648:	e5933000 	ldr	r3, [r3]
  50464c:	ed9f8a52 	flds	s16, [pc, #328]
  504650:	e1a0e00f 	mov	lr, pc
  504654:	e593f06c 	ldr	pc, [r3, #108]
  504658:	e5943004 	ldr	r3, [r4, #4]
  50465c:	e28d0024 	add	r0, sp, #36	; 0x24
  504660:	e1a01003 	mov	r1, r3
  504664:	e5933000 	ldr	r3, [r3]
  504668:	e1a0e00f 	mov	lr, pc
  50466c:	e593f078 	ldr	pc, [r3, #120]
  504670:	eddd7a09 	flds	s15, [sp, #36]
  504674:	ed9d9a0c 	flds	s18, [sp, #48]
  504678:	eddd9a0d 	flds	s19, [sp, #52]
  50467c:	eddd8a0e 	flds	s17, [sp, #56]
  504680:	ee079ac8 	fnmacs	s18, s15, s16
  504684:	eddd7a0a 	flds	s15, [sp, #40]
  504688:	e28d0018 	add	r0, sp, #24	; 0x18
  50468c:	e5941004 	ldr	r1, [r4, #4]
  504690:	ee479ac8 	fnmacs	s19, s15, s16
  504694:	eddd7a0b 	flds	s15, [sp, #44]
  504698:	ee478ac8 	fnmacs	s17, s15, s16
  50469c:	ebfe7c86 	bl	4a38bc <_ZNK11LevelObject5GetUpEv>
  5046a0:	eddd7a08 	flds	s15, [sp, #32]
  5046a4:	ee478a88 	fmacs	s17, s15, s16
  5046a8:	eddd7a06 	flds	s15, [sp, #24]
  5046ac:	ee079a88 	fmacs	s18, s15, s16
  5046b0:	eddd7a07 	flds	s15, [sp, #28]
  5046b4:	edcd8a17 	fsts	s17, [sp, #92]
  5046b8:	ee479a88 	fmacs	s19, s15, s16
  5046bc:	ed8d9a15 	fsts	s18, [sp, #84]
  5046c0:	edcd9a16 	fsts	s19, [sp, #88]
  5046c4:	e5943004 	ldr	r3, [r4, #4]
  5046c8:	e1a0000d 	mov	r0, sp
  5046cc:	e1a01003 	mov	r1, r3
  5046d0:	e5933000 	ldr	r3, [r3]
  5046d4:	e1a0e00f 	mov	lr, pc
  5046d8:	e593f078 	ldr	pc, [r3, #120]
  5046dc:	eddf6a2f 	flds	s13, [pc, #188]
  5046e0:	eddd5a00 	flds	s11, [sp]
  5046e4:	ed9d6a15 	flds	s12, [sp, #84]
  5046e8:	ee056aa6 	fmacs	s12, s11, s13
  5046ec:	eddd7a16 	flds	s15, [sp, #88]
  5046f0:	ed9d7a17 	flds	s14, [sp, #92]
  5046f4:	eddd5a02 	flds	s11, [sp, #8]
  5046f8:	e28d1054 	add	r1, sp, #84	; 0x54
  5046fc:	e1a00004 	mov	r0, r4
  504700:	ee057aa6 	fmacs	s14, s11, s13
  504704:	ed8d6a03 	fsts	s12, [sp, #12]
  504708:	ed9d6a01 	flds	s12, [sp, #4]
  50470c:	ee467a26 	fmacs	s15, s12, s13
  504710:	ed8d7a05 	fsts	s14, [sp, #20]
  504714:	edcd7a04 	fsts	s15, [sp, #16]
  504718:	ebfff263 	bl	5010ac <_ZN6Camera11setPositionERKN6glitch4core8vector3dIfEE>
  50471c:	e1a00004 	mov	r0, r4
  504720:	e28d100c 	add	r1, sp, #12	; 0xc
  504724:	ebfff267 	bl	5010c8 <_ZN6Camera9setLookAtERKN6glitch4core8vector3dIfEE>
  504728:	e3a03000 	mov	r3, #0	; 0x0
  50472c:	e5c43020 	strb	r3, [r4, #32]
  504730:	e28dd060 	add	sp, sp, #96	; 0x60
  504734:	ecbd8b04 	vldmia	sp!, {d8-d9}
  504738:	e8bd83d0 	pop	{r4, r6, r7, r8, r9, pc}
  50473c:	e593143c 	ldr	r1, [r3, #1084]
  504740:	e28d0048 	add	r0, sp, #72	; 0x48
  504744:	eb065065 	bl	6988e0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  504748:	e5943004 	ldr	r3, [r4, #4]
  50474c:	e28d003c 	add	r0, sp, #60	; 0x3c
  504750:	e1a01003 	mov	r1, r3
  504754:	e5933000 	ldr	r3, [r3]
  504758:	e1a0e00f 	mov	lr, pc
  50475c:	e593f078 	ldr	pc, [r3, #120]
  504760:	eddf6a0d 	flds	s13, [pc, #52]
  504764:	eddd5a0f 	flds	s11, [sp, #60]
  504768:	ed9d6a12 	flds	s12, [sp, #72]
  50476c:	ee056ae6 	fnmacs	s12, s11, s13
  504770:	eddd7a13 	flds	s15, [sp, #76]
  504774:	ed9d7a14 	flds	s14, [sp, #80]
  504778:	eddd5a11 	flds	s11, [sp, #68]
  50477c:	ed8d6a15 	fsts	s12, [sp, #84]
  504780:	ee057ae6 	fnmacs	s14, s11, s13
  504784:	ed9d6a10 	flds	s12, [sp, #64]
  504788:	ee467a66 	fnmacs	s15, s12, s13
  50478c:	ed8d7a17 	fsts	s14, [sp, #92]
  504790:	edcd7a16 	fsts	s15, [sp, #88]
  504794:	eaffffca 	b	5046c4 <_ZN11DebugCamera4initEP11LevelObjecti+0xe4>
  504798:	00000000 	.word	0x00000000
  50479c:	42c80000 	.word	0x42c80000
  5047a0:	43960000 	.word	0x43960000
