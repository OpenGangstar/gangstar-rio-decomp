/* _ZN14ScriptCommands18VehicleEnableRadio6revertEv
 * ScriptCommands::VehicleEnableRadio::revert()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9526
 * Address: 0x006037e0  Size: 0x94
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 9526
 * Status: analysis listing
 */

006037e0 <_ZN14ScriptCommands18VehicleEnableRadio6revertEv>:
  6037e0:	e59f3084 	ldr	r3, [pc, #132]	; 60386c <_ZN14ScriptCommands18VehicleEnableRadio6revertEv+0x8c>
  6037e4:	e92d4070 	push	{r4, r5, r6, lr}
  6037e8:	e79f4003 	ldr	r4, [pc, r3]
  6037ec:	e1a05000 	mov	r5, r0
  6037f0:	e5943000 	ldr	r3, [r4]
  6037f4:	e1a00003 	mov	r0, r3
  6037f8:	e5933000 	ldr	r3, [r3]
  6037fc:	e1a0e00f 	mov	lr, pc
  603800:	e593f140 	ldr	pc, [r3, #320]
  603804:	e3500000 	cmp	r0, #0	; 0x0
  603808:	08bd8070 	popeq	{r4, r5, r6, pc}
  60380c:	ebf61cb9 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  603810:	e59030a4 	ldr	r3, [r0, #164]
  603814:	e59330c0 	ldr	r3, [r3, #192]
  603818:	e3130001 	tst	r3, #1	; 0x1
  60381c:	18bd8070 	popne	{r4, r5, r6, pc}
  603820:	e5d53010 	ldrb	r3, [r5, #16]
  603824:	e3530000 	cmp	r3, #0	; 0x0
  603828:	1a00000c 	bne	603860 <_ZN14ScriptCommands18VehicleEnableRadio6revertEv+0x80>
  60382c:	ebf6353f 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  603830:	e3e01000 	mvn	r1, #0	; 0x0
  603834:	ebfcff60 	bl	5435bc <_ZN12SoundManager9playRadioEi>
  603838:	e5943000 	ldr	r3, [r4]
  60383c:	e1a00003 	mov	r0, r3
  603840:	e5933000 	ldr	r3, [r3]
  603844:	e1a0e00f 	mov	lr, pc
  603848:	e593f140 	ldr	pc, [r3, #320]
  60384c:	e59f301c 	ldr	r3, [pc, #28]	; 603870 <_ZN14ScriptCommands18VehicleEnableRadio6revertEv+0x90>
  603850:	e3a02001 	mov	r2, #1	; 0x1
  603854:	e79f3003 	ldr	r3, [pc, r3]
  603858:	e5c32000 	strb	r2, [r3]
  60385c:	e8bd8070 	pop	{r4, r5, r6, pc}
  603860:	ebf63532 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  603864:	e8bd4070 	pop	{r4, r5, r6, lr}
  603868:	eafcff8e 	b	5436a8 <_ZN12SoundManager9stopRadioEv>
  60386c:	00885404 	.word	0x00885404
  603870:	00882208 	.word	0x00882208
