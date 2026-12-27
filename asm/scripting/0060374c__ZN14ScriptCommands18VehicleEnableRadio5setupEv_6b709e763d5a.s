/* _ZN14ScriptCommands18VehicleEnableRadio5setupEv
 * ScriptCommands::VehicleEnableRadio::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8442
 * Address: 0x0060374c  Size: 0x94
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 8442
 * Status: analysis listing
 */

0060374c <_ZN14ScriptCommands18VehicleEnableRadio5setupEv>:
  60374c:	e59f3084 	ldr	r3, [pc, #132]	; 6037d8 <_ZN14ScriptCommands18VehicleEnableRadio5setupEv+0x8c>
  603750:	e92d4070 	push	{r4, r5, r6, lr}
  603754:	e79f4003 	ldr	r4, [pc, r3]
  603758:	e1a05000 	mov	r5, r0
  60375c:	e5943000 	ldr	r3, [r4]
  603760:	e1a00003 	mov	r0, r3
  603764:	e5933000 	ldr	r3, [r3]
  603768:	e1a0e00f 	mov	lr, pc
  60376c:	e593f140 	ldr	pc, [r3, #320]
  603770:	e3500000 	cmp	r0, #0	; 0x0
  603774:	08bd8070 	popeq	{r4, r5, r6, pc}
  603778:	ebf61cde 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  60377c:	e59030a4 	ldr	r3, [r0, #164]
  603780:	e59330c0 	ldr	r3, [r3, #192]
  603784:	e3130001 	tst	r3, #1	; 0x1
  603788:	18bd8070 	popne	{r4, r5, r6, pc}
  60378c:	e5d53010 	ldrb	r3, [r5, #16]
  603790:	e3530000 	cmp	r3, #0	; 0x0
  603794:	1a000002 	bne	6037a4 <_ZN14ScriptCommands18VehicleEnableRadio5setupEv+0x58>
  603798:	ebf63564 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  60379c:	e8bd4070 	pop	{r4, r5, r6, lr}
  6037a0:	eafcffc0 	b	5436a8 <_ZN12SoundManager9stopRadioEv>
  6037a4:	ebf63561 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  6037a8:	e3e01000 	mvn	r1, #0	; 0x0
  6037ac:	ebfcff82 	bl	5435bc <_ZN12SoundManager9playRadioEi>
  6037b0:	e5943000 	ldr	r3, [r4]
  6037b4:	e1a00003 	mov	r0, r3
  6037b8:	e5933000 	ldr	r3, [r3]
  6037bc:	e1a0e00f 	mov	lr, pc
  6037c0:	e593f140 	ldr	pc, [r3, #320]
  6037c4:	e59f3010 	ldr	r3, [pc, #16]	; 6037dc <_ZN14ScriptCommands18VehicleEnableRadio5setupEv+0x90>
  6037c8:	e3a02001 	mov	r2, #1	; 0x1
  6037cc:	e79f3003 	ldr	r3, [pc, r3]
  6037d0:	e5c32000 	strb	r2, [r3]
  6037d4:	e8bd8070 	pop	{r4, r5, r6, pc}
  6037d8:	00885498 	.word	0x00885498
  6037dc:	00882290 	.word	0x00882290
