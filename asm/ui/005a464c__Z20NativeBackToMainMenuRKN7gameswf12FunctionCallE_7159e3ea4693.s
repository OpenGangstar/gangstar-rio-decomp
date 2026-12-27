/* _Z20NativeBackToMainMenuRKN7gameswf12FunctionCallE
 * NativeBackToMainMenu(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9193
 * Address: 0x005a464c  Size: 0x74
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 9193
 * Status: analysis listing
 */

005a464c <_Z20NativeBackToMainMenuRKN7gameswf12FunctionCallE>:
  5a464c:	e59f3068 	ldr	r3, [pc, #104]	; 5a46bc <_Z20NativeBackToMainMenuRKN7gameswf12FunctionCallE+0x70>
  5a4650:	e92d4030 	push	{r4, r5, lr}
  5a4654:	e79f3003 	ldr	r3, [pc, r3]
  5a4658:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5a465c:	e3a05001 	mov	r5, #1	; 0x1
  5a4660:	e5930000 	ldr	r0, [r3]
  5a4664:	e1a0400d 	mov	r4, sp
  5a4668:	ebf7b401 	bl	391674 <_ZN11Application27cleanAllReleasedGamePadBtnsEv>
  5a466c:	e1a0000d 	mov	r0, sp
  5a4670:	ebfacba2 	bl	457500 <_ZN8SaveGameC1Ev>
  5a4674:	ebfadf54 	bl	45c3cc <_ZN8SaveGame18GetDefaultFilenameEv>
  5a4678:	e1a01000 	mov	r1, r0
  5a467c:	e1a0000d 	mov	r0, sp
  5a4680:	ebfacbf8 	bl	457668 <_ZN8SaveGame13SampleAndSaveEPKc>
  5a4684:	ebfc708b 	bl	4c08b8 <_ZN8SpawnMgr3GetEv>
  5a4688:	e30e3121 	movw	r3, #57633	; 0xe121
  5a468c:	e7c05003 	strb	r5, [r0, r3]
  5a4690:	ebfc7088 	bl	4c08b8 <_ZN8SpawnMgr3GetEv>
  5a4694:	e1a01005 	mov	r1, r5
  5a4698:	ebfc7795 	bl	4c24f4 <_ZN8SpawnMgr12EnableSpawnsEb>
  5a469c:	ebf7b0da 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5a46a0:	e3a02000 	mov	r2, #0	; 0x0
  5a46a4:	e1a03000 	mov	r3, r0
  5a46a8:	e1a0000d 	mov	r0, sp
  5a46ac:	e5c320f8 	strb	r2, [r3, #248]
  5a46b0:	ebfacbad 	bl	45756c <_ZN8SaveGameD1Ev>
  5a46b4:	e28dd00c 	add	sp, sp, #12	; 0xc
  5a46b8:	e8bd8030 	pop	{r4, r5, pc}
  5a46bc:	008e5630 	.word	0x008e5630
