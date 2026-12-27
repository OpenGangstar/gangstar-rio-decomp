/* _ZN8SaveGame12MiniSaveSaveEP6ScriptP7Mission
 * SaveGame::MiniSaveSave(Script*, Mission*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34523
 * Address: 0x0045c844  Size: 0xb4
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:SaveGame
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 34523
 * Status: analysis listing
 */

0045c844 <_ZN8SaveGame12MiniSaveSaveEP6ScriptP7Mission>:
  45c844:	e59f30a4 	ldr	r3, [pc, #164]	; 45c8f0 <_ZN8SaveGame12MiniSaveSaveEP6ScriptP7Mission+0xac>
  45c848:	e92d4070 	push	{r4, r5, r6, lr}
  45c84c:	e79f6003 	ldr	r6, [pc, r3]
  45c850:	e24dd010 	sub	sp, sp, #16	; 0x10
  45c854:	e1a04001 	mov	r4, r1
  45c858:	e5963000 	ldr	r3, [r6]
  45c85c:	e28d0004 	add	r0, sp, #4	; 0x4
  45c860:	e1a05002 	mov	r5, r2
  45c864:	e1a01003 	mov	r1, r3
  45c868:	e5933000 	ldr	r3, [r3]
  45c86c:	e1a0e00f 	mov	lr, pc
  45c870:	e593f06c 	ldr	pc, [r3, #108]
  45c874:	e5963000 	ldr	r3, [r6]
  45c878:	e59f2074 	ldr	r2, [pc, #116]	; 45c8f4 <_ZN8SaveGame12MiniSaveSaveEP6ScriptP7Mission+0xb0>
  45c87c:	eddd7a01 	flds	s15, [sp, #4]
  45c880:	e1a00003 	mov	r0, r3
  45c884:	e79f6002 	ldr	r6, [pc, r2]
  45c888:	edc67a00 	fsts	s15, [r6]
  45c88c:	eddd7a02 	flds	s15, [sp, #8]
  45c890:	edc67a01 	fsts	s15, [r6, #4]
  45c894:	eddd7a03 	flds	s15, [sp, #12]
  45c898:	edc67a02 	fsts	s15, [r6, #8]
  45c89c:	e5933000 	ldr	r3, [r3]
  45c8a0:	e1a0e00f 	mov	lr, pc
  45c8a4:	e593f070 	ldr	pc, [r3, #112]
  45c8a8:	e3a02001 	mov	r2, #1	; 0x1
  45c8ac:	edd07a00 	flds	s15, [r0]
  45c8b0:	edc67a03 	fsts	s15, [r6, #12]
  45c8b4:	edd07a01 	flds	s15, [r0, #4]
  45c8b8:	edc67a04 	fsts	s15, [r6, #16]
  45c8bc:	edd07a02 	flds	s15, [r0, #8]
  45c8c0:	edc67a05 	fsts	s15, [r6, #20]
  45c8c4:	edd07a03 	flds	s15, [r0, #12]
  45c8c8:	e586401c 	str	r4, [r6, #28]
  45c8cc:	edc67a06 	fsts	s15, [r6, #24]
  45c8d0:	e5943008 	ldr	r3, [r4, #8]
  45c8d4:	e5865024 	str	r5, [r6, #36]
  45c8d8:	e5863020 	str	r3, [r6, #32]
  45c8dc:	e5953014 	ldr	r3, [r5, #20]
  45c8e0:	e5c6202c 	strb	r2, [r6, #44]
  45c8e4:	e5863028 	str	r3, [r6, #40]
  45c8e8:	e28dd010 	add	sp, sp, #16	; 0x10
  45c8ec:	e8bd8070 	pop	{r4, r5, r6, pc}
  45c8f0:	00a2c3a0 	.word	0x00a2c3a0
  45c8f4:	00a2b6dc 	.word	0x00a2b6dc
