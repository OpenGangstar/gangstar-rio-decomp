/* _ZN14ScriptCommands20WaitForPlayerLanding6updateEi
 * ScriptCommands::WaitForPlayerLanding::update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33677
 * Address: 0x00611658  Size: 0x8c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 33677
 * Status: analysis listing
 */

00611658 <_ZN14ScriptCommands20WaitForPlayerLanding6updateEi>:
  611658:	e59f3080 	ldr	r3, [pc, #128]	; 6116e0 <_ZN14ScriptCommands20WaitForPlayerLanding6updateEi+0x88>
  61165c:	e92d4010 	push	{r4, lr}
  611660:	e79f4003 	ldr	r4, [pc, r3]
  611664:	e5943000 	ldr	r3, [r4]
  611668:	e1a00003 	mov	r0, r3
  61166c:	e5933000 	ldr	r3, [r3]
  611670:	e1a0e00f 	mov	lr, pc
  611674:	e593f140 	ldr	pc, [r3, #320]
  611678:	e3500000 	cmp	r0, #0	; 0x0
  61167c:	0a00000e 	beq	6116bc <_ZN14ScriptCommands20WaitForPlayerLanding6updateEi+0x64>
  611680:	e5943000 	ldr	r3, [r4]
  611684:	e1a00003 	mov	r0, r3
  611688:	e5933000 	ldr	r3, [r3]
  61168c:	e1a0e00f 	mov	lr, pc
  611690:	e593f140 	ldr	pc, [r3, #320]
  611694:	e3500000 	cmp	r0, #0	; 0x0
  611698:	08bd8010 	popeq	{r4, pc}
  61169c:	e5943000 	ldr	r3, [r4]
  6116a0:	e1a00003 	mov	r0, r3
  6116a4:	e5933000 	ldr	r3, [r3]
  6116a8:	e1a0e00f 	mov	lr, pc
  6116ac:	e593f140 	ldr	pc, [r3, #320]
  6116b0:	eb005eae 	bl	629170 <_ZNK7Vehicle10isAirborneEv>
  6116b4:	e3500000 	cmp	r0, #0	; 0x0
  6116b8:	1a000001 	bne	6116c4 <_ZN14ScriptCommands20WaitForPlayerLanding6updateEi+0x6c>
  6116bc:	e3a00001 	mov	r0, #1	; 0x1
  6116c0:	e8bd8010 	pop	{r4, pc}
  6116c4:	e5943000 	ldr	r3, [r4]
  6116c8:	e1a00003 	mov	r0, r3
  6116cc:	e5933000 	ldr	r3, [r3]
  6116d0:	e1a0e00f 	mov	lr, pc
  6116d4:	e593f140 	ldr	pc, [r3, #320]
  6116d8:	e5d00795 	ldrb	r0, [r0, #1941]
  6116dc:	e8bd8010 	pop	{r4, pc}
  6116e0:	0087758c 	.word	0x0087758c
