/* _ZN14ScriptCommands14ActorDriveWell6revertEv
 * ScriptCommands::ActorDriveWell::revert()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9329
 * Address: 0x005fd934  Size: 0x128
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 9329
 * Status: analysis listing
 */

005fd934 <_ZN14ScriptCommands14ActorDriveWell6revertEv>:
  5fd934:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5fd938:	e5903010 	ldr	r3, [r0, #16]
  5fd93c:	e59f7104 	ldr	r7, [pc, #260]	; 5fda48 <_ZN14ScriptCommands14ActorDriveWell6revertEv+0x114>
  5fd940:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5fd944:	e3530000 	cmp	r3, #0	; 0x0
  5fd948:	e1a05000 	mov	r5, r0
  5fd94c:	e08f7007 	add	r7, pc, r7
  5fd950:	0a00003a 	beq	5fda40 <_ZN14ScriptCommands14ActorDriveWell6revertEv+0x10c>
  5fd954:	e59f30f0 	ldr	r3, [pc, #240]	; 5fda4c <_ZN14ScriptCommands14ActorDriveWell6revertEv+0x118>
  5fd958:	e3a06000 	mov	r6, #0	; 0x0
  5fd95c:	e59fa0ec 	ldr	sl, [pc, #236]	; 5fda50 <_ZN14ScriptCommands14ActorDriveWell6revertEv+0x11c>
  5fd960:	e1a04006 	mov	r4, r6
  5fd964:	e59f90e8 	ldr	r9, [pc, #232]	; 5fda54 <_ZN14ScriptCommands14ActorDriveWell6revertEv+0x120>
  5fd968:	e7978003 	ldr	r8, [r7, r3]
  5fd96c:	e59fb0e4 	ldr	fp, [pc, #228]	; 5fda58 <_ZN14ScriptCommands14ActorDriveWell6revertEv+0x124>
  5fd970:	ea00000b 	b	5fd9a4 <_ZN14ScriptCommands14ActorDriveWell6revertEv+0x70>
  5fd974:	e5953014 	ldr	r3, [r5, #20]
  5fd978:	e3a02000 	mov	r2, #0	; 0x0
  5fd97c:	e797000a 	ldr	r0, [r7, sl]
  5fd980:	e7931106 	ldr	r1, [r3, r6, lsl #2]
  5fd984:	ebfd635d 	bl	556700 <_ZNK13ScriptManager9getScriptEiN6Script5eTypeE>
  5fd988:	e590301c 	ldr	r3, [r0, #28]
  5fd98c:	e3530002 	cmp	r3, #2	; 0x2
  5fd990:	0a00001e 	beq	5fda10 <_ZN14ScriptCommands14ActorDriveWell6revertEv+0xdc>
  5fd994:	e5953010 	ldr	r3, [r5, #16]
  5fd998:	e1a06004 	mov	r6, r4
  5fd99c:	e1530004 	cmp	r3, r4
  5fd9a0:	9a000026 	bls	5fda40 <_ZN14ScriptCommands14ActorDriveWell6revertEv+0x10c>
  5fd9a4:	e5983000 	ldr	r3, [r8]
  5fd9a8:	e2844001 	add	r4, r4, #1	; 0x1
  5fd9ac:	e3130001 	tst	r3, #1	; 0x1
  5fd9b0:	1affffef 	bne	5fd974 <_ZN14ScriptCommands14ActorDriveWell6revertEv+0x40>
  5fd9b4:	e1a00008 	mov	r0, r8
  5fd9b8:	ebf5cd3e 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  5fd9bc:	e3500000 	cmp	r0, #0	; 0x0
  5fd9c0:	0affffeb 	beq	5fd974 <_ZN14ScriptCommands14ActorDriveWell6revertEv+0x40>
  5fd9c4:	e797300a 	ldr	r3, [r7, sl]
  5fd9c8:	e1a00003 	mov	r0, r3
  5fd9cc:	e58d3004 	str	r3, [sp, #4]
  5fd9d0:	ebfd4e02 	bl	5511e0 <_ZN13ScriptManagerC1Ev>
  5fd9d4:	e1a00008 	mov	r0, r8
  5fd9d8:	ebf5cde4 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  5fd9dc:	e59d3004 	ldr	r3, [sp, #4]
  5fd9e0:	e7971009 	ldr	r1, [r7, r9]
  5fd9e4:	e1a00003 	mov	r0, r3
  5fd9e8:	e797200b 	ldr	r2, [r7, fp]
  5fd9ec:	ebf5cc0b 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  5fd9f0:	e5953014 	ldr	r3, [r5, #20]
  5fd9f4:	e3a02000 	mov	r2, #0	; 0x0
  5fd9f8:	e797000a 	ldr	r0, [r7, sl]
  5fd9fc:	e7931106 	ldr	r1, [r3, r6, lsl #2]
  5fda00:	ebfd633e 	bl	556700 <_ZNK13ScriptManager9getScriptEiN6Script5eTypeE>
  5fda04:	e590301c 	ldr	r3, [r0, #28]
  5fda08:	e3530002 	cmp	r3, #2	; 0x2
  5fda0c:	1affffe0 	bne	5fd994 <_ZN14ScriptCommands14ActorDriveWell6revertEv+0x60>
  5fda10:	ebf64c82 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  5fda14:	e5953014 	ldr	r3, [r5, #20]
  5fda18:	e3a02000 	mov	r2, #0	; 0x0
  5fda1c:	e7931106 	ldr	r1, [r3, r6, lsl #2]
  5fda20:	e1a06004 	mov	r6, r4
  5fda24:	ebfd6335 	bl	556700 <_ZNK13ScriptManager9getScriptEiN6Script5eTypeE>
  5fda28:	e3e01000 	mvn	r1, #0	; 0x0
  5fda2c:	e3a02000 	mov	r2, #0	; 0x0
  5fda30:	ebfa15aa 	bl	4830e0 <_ZN6Script6rewindEib>
  5fda34:	e5953010 	ldr	r3, [r5, #16]
  5fda38:	e1530004 	cmp	r3, r4
  5fda3c:	8affffd8 	bhi	5fd9a4 <_ZN14ScriptCommands14ActorDriveWell6revertEv+0x70>
  5fda40:	e28dd00c 	add	sp, sp, #12	; 0xc
  5fda44:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  5fda48:	00887b58 	.word	0x00887b58
  5fda4c:	00001684 	.word	0x00001684
  5fda50:	00000e9c 	.word	0x00000e9c
  5fda54:	00004830 	.word	0x00004830
  5fda58:	00001838 	.word	0x00001838
