/* _ZN8SaveGame12MiniSaveLoadEv
 * SaveGame::MiniSaveLoad()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32575
 * Address: 0x0045c8f8  Size: 0xcc
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:SaveGame
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 32575
 * Status: analysis listing
 */

0045c8f8 <_ZN8SaveGame12MiniSaveLoadEv>:
  45c8f8:	e59f30bc 	ldr	r3, [pc, #188]	; 45c9bc <_ZN8SaveGame12MiniSaveLoadEv+0xc4>
  45c8fc:	e92d4070 	push	{r4, r5, r6, lr}
  45c900:	e79f4003 	ldr	r4, [pc, r3]
  45c904:	e5d4002c 	ldrb	r0, [r4, #44]
  45c908:	e3500000 	cmp	r0, #0	; 0x0
  45c90c:	08bd8070 	popeq	{r4, r5, r6, pc}
  45c910:	ebfcd0c2 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  45c914:	e3e02000 	mvn	r2, #0	; 0x0
  45c918:	e1a03002 	mov	r3, r2
  45c91c:	e3a01000 	mov	r1, #0	; 0x0
  45c920:	eb03e99a 	bl	556f90 <_ZN13ScriptManager20freezeRunningScriptsEPK6ScriptN6Player8eContextEi>
  45c924:	e59f3094 	ldr	r3, [pc, #148]	; 45c9c0 <_ZN8SaveGame12MiniSaveLoadEv+0xc8>
  45c928:	e3a01001 	mov	r1, #1	; 0x1
  45c92c:	e79f5003 	ldr	r5, [pc, r3]
  45c930:	e5950000 	ldr	r0, [r5]
  45c934:	eb045bbd 	bl	573830 <_ZN9Character15reparentToWorldEb>
  45c938:	e5953000 	ldr	r3, [r5]
  45c93c:	e1a01004 	mov	r1, r4
  45c940:	e1a00003 	mov	r0, r3
  45c944:	e5933000 	ldr	r3, [r3]
  45c948:	e1a0e00f 	mov	lr, pc
  45c94c:	e593f07c 	ldr	pc, [r3, #124]
  45c950:	e5953000 	ldr	r3, [r5]
  45c954:	e284100c 	add	r1, r4, #12	; 0xc
  45c958:	e1a00003 	mov	r0, r3
  45c95c:	e5933000 	ldr	r3, [r3]
  45c960:	e1a0e00f 	mov	lr, pc
  45c964:	e593f084 	ldr	pc, [r3, #132]
  45c968:	e5943024 	ldr	r3, [r4, #36]
  45c96c:	e5941028 	ldr	r1, [r4, #40]
  45c970:	e3e02000 	mvn	r2, #0	; 0x0
  45c974:	e5831014 	str	r1, [r3, #20]
  45c978:	e5943024 	ldr	r3, [r4, #36]
  45c97c:	e5832028 	str	r2, [r3, #40]
  45c980:	e58320a8 	str	r2, [r3, #168]
  45c984:	e5941028 	ldr	r1, [r4, #40]
  45c988:	e5940024 	ldr	r0, [r4, #36]
  45c98c:	eb05bbb5 	bl	5cb868 <_ZN7Mission11startSilentEi>
  45c990:	e594301c 	ldr	r3, [r4, #28]
  45c994:	e5942020 	ldr	r2, [r4, #32]
  45c998:	e5832008 	str	r2, [r3, #8]
  45c99c:	e594501c 	ldr	r5, [r4, #28]
  45c9a0:	e1a00005 	mov	r0, r5
  45c9a4:	eb009b38 	bl	48368c <_ZN6Script3runEv>
  45c9a8:	e1a00005 	mov	r0, r5
  45c9ac:	e3a01000 	mov	r1, #0	; 0x0
  45c9b0:	eb009a1f 	bl	483234 <_ZN6Script6updateEi>
  45c9b4:	e5d4002c 	ldrb	r0, [r4, #44]
  45c9b8:	e8bd8070 	pop	{r4, r5, r6, pc}
  45c9bc:	00a2b660 	.word	0x00a2b660
  45c9c0:	00a2c2c0 	.word	0x00a2c2c0
