/* _ZN14GSFailSkipMenu4dtorEPK12StateMachine
 * GSFailSkipMenu::dtor(StateMachine const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34502
 * Address: 0x003bfd84  Size: 0xc4
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSFailSkipMenu
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 34502
 * Status: analysis listing
 */

003bfd84 <_ZN14GSFailSkipMenu4dtorEPK12StateMachine>:
  3bfd84:	e59f30ac 	ldr	r3, [pc, #172]	; 3bfe38 <_ZN14GSFailSkipMenu4dtorEPK12StateMachine+0xb4>
  3bfd88:	e92d4030 	push	{r4, r5, lr}
  3bfd8c:	e79f3003 	ldr	r3, [pc, r3]
  3bfd90:	e24dd02c 	sub	sp, sp, #44	; 0x2c
  3bfd94:	e3a04000 	mov	r4, #0	; 0x0
  3bfd98:	e5c34000 	strb	r4, [r3]
  3bfd9c:	ebff439f 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  3bfda0:	eb065571 	bl	55536c <_ZN13ScriptManager6resumeEv>
  3bfda4:	ebff2b53 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  3bfda8:	eb018b05 	bl	4229c4 <_ZN11CHudManager4showEv>
  3bfdac:	e59f3088 	ldr	r3, [pc, #136]	; 3bfe3c <_ZN14GSFailSkipMenu4dtorEPK12StateMachine+0xb8>
  3bfdb0:	e79f3003 	ldr	r3, [pc, r3]
  3bfdb4:	e5d33000 	ldrb	r3, [r3]
  3bfdb8:	e1530004 	cmp	r3, r4
  3bfdbc:	0a00001b 	beq	3bfe30 <_ZN14GSFailSkipMenu4dtorEPK12StateMachine+0xac>
  3bfdc0:	ebff4311 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3bfdc4:	e3a03004 	mov	r3, #4	; 0x4
  3bfdc8:	e58030e4 	str	r3, [r0, #228]
  3bfdcc:	ebff43d7 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  3bfdd0:	eb06053f 	bl	5412d4 <_ZN12SoundManager14pauseAllSoundsEv>
  3bfdd4:	ebff2b47 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  3bfdd8:	eb019268 	bl	424780 <_ZN11CHudManager16deactivateScreenEv>
  3bfddc:	ebff2b45 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  3bfde0:	eb018c1e 	bl	422e60 <_ZN11CHudManager4lockEv>
  3bfde4:	ebff43d1 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  3bfde8:	e59f2050 	ldr	r2, [pc, #80]	; 3bfe40 <_ZN14GSFailSkipMenu4dtorEPK12StateMachine+0xbc>
  3bfdec:	e1a03004 	mov	r3, r4
  3bfdf0:	e08f2002 	add	r2, pc, r2
  3bfdf4:	e1a01000 	mov	r1, r0
  3bfdf8:	e1a0000d 	mov	r0, sp
  3bfdfc:	eb0168e7 	bl	41a1a0 <_ZSt22__uninitialized_move_aIPN6glitch5scene15SLodSegmentInfoES3_NS0_4core10SAllocatorIS2_LNS0_6memory13E_MEMORY_HINTE0EEEET0_T_SA_S9_RT1_+0x1988>
  3bfe00:	e1a0000d 	mov	r0, sp
  3bfe04:	eb15627b 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  3bfe08:	ebff4384 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  3bfe0c:	e59f1030 	ldr	r1, [pc, #48]	; 3bfe44 <_ZN14GSFailSkipMenu4dtorEPK12StateMachine+0xc0>
  3bfe10:	e1a02004 	mov	r2, r4
  3bfe14:	e08f1001 	add	r1, pc, r1
  3bfe18:	eb065a45 	bl	556734 <_ZNK13ScriptManager17getScriptFromNameEPKcN6Script5eTypeE>
  3bfe1c:	e1a05000 	mov	r5, r0
  3bfe20:	eb030e19 	bl	48368c <_ZN6Script3runEv>
  3bfe24:	e1a00005 	mov	r0, r5
  3bfe28:	e1a01004 	mov	r1, r4
  3bfe2c:	eb030d00 	bl	483234 <_ZN6Script6updateEi>
  3bfe30:	e28dd02c 	add	sp, sp, #44	; 0x2c
  3bfe34:	e8bd8030 	pop	{r4, r5, pc}
  3bfe38:	00aca248 	.word	0x00aca248
  3bfe3c:	00ac8024 	.word	0x00ac8024
  3bfe40:	0096d7c4 	.word	0x0096d7c4
  3bfe44:	0096a8dc 	.word	0x0096a8dc
