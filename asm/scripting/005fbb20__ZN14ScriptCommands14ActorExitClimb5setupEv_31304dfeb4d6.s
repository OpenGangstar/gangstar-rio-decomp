/* _ZN14ScriptCommands14ActorExitClimb5setupEv
 * ScriptCommands::ActorExitClimb::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13382
 * Address: 0x005fbb20  Size: 0x190
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 13382
 * Status: analysis listing
 */

005fbb20 <_ZN14ScriptCommands14ActorExitClimb5setupEv>:
  5fbb20:	e92d4070 	push	{r4, r5, r6, lr}
  5fbb24:	ed2d8b04 	vstmdb	sp!, {d8-d9}
  5fbb28:	e2801010 	add	r1, r0, #16	; 0x10
  5fbb2c:	ed9f8a5d 	flds	s16, [pc, #372]
  5fbb30:	e24dd030 	sub	sp, sp, #48	; 0x30
  5fbb34:	e5900004 	ldr	r0, [r0, #4]
  5fbb38:	ebfa1bcf 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  5fbb3c:	e3a05000 	mov	r5, #0	; 0x0
  5fbb40:	e1a04000 	mov	r4, r0
  5fbb44:	ebfdcff2 	bl	56fb14 <_ZN9Character15resetCollisionsEv>
  5fbb48:	e1a01005 	mov	r1, r5
  5fbb4c:	e1a00004 	mov	r0, r4
  5fbb50:	ebfe1391 	bl	58099c <_ZN9Character11setClimbingEb>
  5fbb54:	e5943000 	ldr	r3, [r4]
  5fbb58:	e1a00004 	mov	r0, r4
  5fbb5c:	e1a0e00f 	mov	lr, pc
  5fbb60:	e593f070 	ldr	pc, [r3, #112]
  5fbb64:	e5943430 	ldr	r3, [r4, #1072]
  5fbb68:	e1a06000 	mov	r6, r0
  5fbb6c:	e1a00003 	mov	r0, r3
  5fbb70:	e5933000 	ldr	r3, [r3]
  5fbb74:	e1a0e00f 	mov	lr, pc
  5fbb78:	e593f0a4 	ldr	pc, [r3, #164]
  5fbb7c:	edd64a01 	flds	s9, [r6, #4]
  5fbb80:	edd67a00 	flds	s15, [r6]
  5fbb84:	ed965a02 	flds	s10, [r6, #8]
  5fbb88:	ed964a03 	flds	s8, [r6, #12]
  5fbb8c:	e5943000 	ldr	r3, [r4]
  5fbb90:	e1a01004 	mov	r1, r4
  5fbb94:	e2842e66 	add	r2, r4, #1632	; 0x660
  5fbb98:	e2822004 	add	r2, r2, #4	; 0x4
  5fbb9c:	edd29a00 	flds	s19, [r2]
  5fbba0:	e593607c 	ldr	r6, [r3, #124]
  5fbba4:	edd08a00 	flds	s17, [r0]
  5fbba8:	ed907a02 	flds	s14, [r0, #8]
  5fbbac:	ee645aa8 	fmuls	s11, s9, s17
  5fbbb0:	ed909a01 	flds	s18, [r0, #4]
  5fbbb4:	e28d0024 	add	r0, sp, #36	; 0x24
  5fbbb8:	ee276a87 	fmuls	s12, s15, s14
  5fbbbc:	ee656a09 	fmuls	s13, s10, s18
  5fbbc0:	ee156a28 	fmscs	s12, s10, s17
  5fbbc4:	ee575a89 	fmscs	s11, s15, s18
  5fbbc8:	ee546a87 	fmscs	s13, s9, s14
  5fbbcc:	ee677aa5 	fmuls	s15, s15, s11
  5fbbd0:	ee257a06 	fmuls	s14, s10, s12
  5fbbd4:	ee557a26 	fmscs	s15, s10, s13
  5fbbd8:	ee147aa5 	fmscs	s14, s9, s11
  5fbbdc:	ee745a04 	fadds	s11, s8, s8
  5fbbe0:	ee069a25 	fmacs	s18, s12, s11
  5fbbe4:	ee468aa5 	fmacs	s17, s13, s11
  5fbbe8:	ee377a07 	fadds	s14, s14, s14
  5fbbec:	ee777aa7 	fadds	s15, s15, s15
  5fbbf0:	ee778a28 	fadds	s17, s14, s17
  5fbbf4:	ee379a89 	fadds	s18, s15, s18
  5fbbf8:	e1a0e00f 	mov	lr, pc
  5fbbfc:	e593f06c 	ldr	pc, [r3, #108]
  5fbc00:	eddd7a09 	flds	s15, [sp, #36]
  5fbc04:	e1a00004 	mov	r0, r4
  5fbc08:	e28d1018 	add	r1, sp, #24	; 0x18
  5fbc0c:	ee788aa7 	fadds	s17, s17, s15
  5fbc10:	eddd7a0a 	flds	s15, [sp, #40]
  5fbc14:	ee399a27 	fadds	s18, s18, s15
  5fbc18:	eddd7a0b 	flds	s15, [sp, #44]
  5fbc1c:	edcd8a06 	fsts	s17, [sp, #24]
  5fbc20:	ee799aa7 	fadds	s19, s19, s15
  5fbc24:	ed8d9a07 	fsts	s18, [sp, #28]
  5fbc28:	edcd9a08 	fsts	s19, [sp, #32]
  5fbc2c:	e12fff36 	blx	r6
  5fbc30:	e5943430 	ldr	r3, [r4, #1072]
  5fbc34:	e2842e66 	add	r2, r4, #1632	; 0x660
  5fbc38:	e28d100c 	add	r1, sp, #12	; 0xc
  5fbc3c:	e1a00003 	mov	r0, r3
  5fbc40:	edd27a00 	flds	s15, [r2]
  5fbc44:	e5933000 	ldr	r3, [r3]
  5fbc48:	e59330a8 	ldr	r3, [r3, #168]
  5fbc4c:	edcd7a05 	fsts	s15, [sp, #20]
  5fbc50:	ed8d8a03 	fsts	s16, [sp, #12]
  5fbc54:	ed8d8a04 	fsts	s16, [sp, #16]
  5fbc58:	e12fff33 	blx	r3
  5fbc5c:	e59fc048 	ldr	ip, [pc, #72]	; 5fbcac <_ZN14ScriptCommands14ActorExitClimb5setupEv+0x18c>
  5fbc60:	e3a03001 	mov	r3, #1	; 0x1
  5fbc64:	e1a00004 	mov	r0, r4
  5fbc68:	e5c43521 	strb	r3, [r4, #1313]
  5fbc6c:	e3a0104f 	mov	r1, #79	; 0x4f
  5fbc70:	e5c43520 	strb	r3, [r4, #1312]
  5fbc74:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  5fbc78:	e3a03f7d 	mov	r3, #500	; 0x1f4
  5fbc7c:	e79fc00c 	ldr	ip, [pc, ip]
  5fbc80:	e58d5004 	str	r5, [sp, #4]
  5fbc84:	e58dc000 	str	ip, [sp]
  5fbc88:	ebfded7c 	bl	577280 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb>
  5fbc8c:	ee183a10 	fmrs	r3, s16
  5fbc90:	e5c4565c 	strb	r5, [r4, #1628]
  5fbc94:	e5843664 	str	r3, [r4, #1636]
  5fbc98:	e5843660 	str	r3, [r4, #1632]
  5fbc9c:	e28dd030 	add	sp, sp, #48	; 0x30
  5fbca0:	ecbd8b04 	vldmia	sp!, {d8-d9}
  5fbca4:	e8bd8070 	pop	{r4, r5, r6, pc}
  5fbca8:	00000000 	.word	0x00000000
  5fbcac:	0088bb68 	.word	0x0088bb68
