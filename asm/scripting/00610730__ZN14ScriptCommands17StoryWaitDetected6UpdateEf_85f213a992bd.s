/* _ZN14ScriptCommands17StoryWaitDetected6UpdateEf
 * ScriptCommands::StoryWaitDetected::Update(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26701
 * Address: 0x00610730  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 26701
 * Status: analysis listing
 */

00610730 <_ZN14ScriptCommands17StoryWaitDetected6UpdateEf>:
  610730:	e59f3028 	ldr	r3, [pc, #40]	; 610760 <_ZN14ScriptCommands17StoryWaitDetected6UpdateEf+0x30>
  610734:	e79f3003 	ldr	r3, [pc, r3]
  610738:	e5932000 	ldr	r2, [r3]
  61073c:	e5d20b6f 	ldrb	r0, [r2, #2927]
  610740:	e3500000 	cmp	r0, #0	; 0x0
  610744:	012fff1e 	bxeq	lr
  610748:	e3a01000 	mov	r1, #0	; 0x0
  61074c:	e5c21b6e 	strb	r1, [r2, #2926]
  610750:	e5933000 	ldr	r3, [r3]
  610754:	e3a00001 	mov	r0, #1	; 0x1
  610758:	e5c31b6f 	strb	r1, [r3, #2927]
  61075c:	e12fff1e 	bx	lr
  610760:	008784b8 	.word	0x008784b8
