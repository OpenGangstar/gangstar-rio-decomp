/* _ZN12StoryManager8gameLoadEb
 * StoryManager::gameLoad(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12252
 * Address: 0x004619b8  Size: 0xb8
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:StoryManager; source candidate from embedded path
 * Source file candidate: StoryManager.cpp
 * Section: .text
 * Alias symbol indices: 12252
 * Status: analysis listing
 */

004619b8 <_ZN12StoryManager8gameLoadEb>:
  4619b8:	e59f30a8 	ldr	r3, [pc, #168]	; 461a68 <_ZN12StoryManager8gameLoadEb+0xb0>
  4619bc:	e92d4030 	push	{r4, r5, lr}
  4619c0:	e79f3003 	ldr	r3, [pc, r3]
  4619c4:	e24dd00c 	sub	sp, sp, #12	; 0xc
  4619c8:	e1a05001 	mov	r5, r1
  4619cc:	e5930000 	ldr	r0, [r3]
  4619d0:	e1a0400d 	mov	r4, sp
  4619d4:	ebfcbf26 	bl	391674 <_ZN11Application27cleanAllReleasedGamePadBtnsEv>
  4619d8:	e1a0000d 	mov	r0, sp
  4619dc:	ebffd6c7 	bl	457500 <_ZN8SaveGameC1Ev>
  4619e0:	e3550000 	cmp	r5, #0	; 0x0
  4619e4:	0a00000b 	beq	461a18 <_ZN12StoryManager8gameLoadEb+0x60>
  4619e8:	ebfffd2b 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  4619ec:	e3a01000 	mov	r1, #0	; 0x0
  4619f0:	e3e02000 	mvn	r2, #0	; 0x0
  4619f4:	e1a05001 	mov	r5, r1
  4619f8:	ebfffd50 	bl	460f40 <_ZN12StoryManager9gameResetEbi>
  4619fc:	ebfcbc87 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  461a00:	eb03cd82 	bl	555010 <_ZN13ScriptManager27unlockAlwaysUnlockedScriptsEv>
  461a04:	e1a0000d 	mov	r0, sp
  461a08:	ebffd6d7 	bl	45756c <_ZN8SaveGameD1Ev>
  461a0c:	e1a00005 	mov	r0, r5
  461a10:	e28dd00c 	add	sp, sp, #12	; 0xc
  461a14:	e8bd8030 	pop	{r4, r5, pc}
  461a18:	ebffea6b 	bl	45c3cc <_ZN8SaveGame18GetDefaultFilenameEv>
  461a1c:	e1a01000 	mov	r1, r0
  461a20:	e1a0000d 	mov	r0, sp
  461a24:	ebffe160 	bl	459fac <_ZN8SaveGame12LoadAndApplyEPKc>
  461a28:	e3500000 	cmp	r0, #0	; 0x0
  461a2c:	0affffed 	beq	4619e8 <_ZN12StoryManager8gameLoadEb+0x30>
  461a30:	ebffea69 	bl	45c3dc <_ZN8SaveGame25GetDefaultScriptsFilenameEv>
  461a34:	e1a01000 	mov	r1, r0
  461a38:	e1a0000d 	mov	r0, sp
  461a3c:	ebffe973 	bl	45c010 <_ZN8SaveGame19LoadAndApplyScriptsEPKc>
  461a40:	e3500000 	cmp	r0, #0	; 0x0
  461a44:	0affffe7 	beq	4619e8 <_ZN12StoryManager8gameLoadEb+0x30>
  461a48:	ebfcbc74 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  461a4c:	eb03cd6f 	bl	555010 <_ZN13ScriptManager27unlockAlwaysUnlockedScriptsEv>
  461a50:	e59f2014 	ldr	r2, [pc, #20]	; 461a6c <_ZN12StoryManager8gameLoadEb+0xb4>
  461a54:	e3a03001 	mov	r3, #1	; 0x1
  461a58:	e79f2002 	ldr	r2, [pc, r2]
  461a5c:	e1a05003 	mov	r5, r3
  461a60:	e5c23000 	strb	r3, [r2]
  461a64:	eaffffe6 	b	461a04 <_ZN12StoryManager8gameLoadEb+0x4c>
  461a68:	00a282c4 	.word	0x00a282c4
  461a6c:	00a24e1c 	.word	0x00a24e1c
