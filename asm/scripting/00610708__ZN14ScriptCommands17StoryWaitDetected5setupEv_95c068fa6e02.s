/* _ZN14ScriptCommands17StoryWaitDetected5setupEv
 * ScriptCommands::StoryWaitDetected::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10446
 * Address: 0x00610708  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 10446
 * Status: analysis listing
 */

00610708 <_ZN14ScriptCommands17StoryWaitDetected5setupEv>:
  610708:	e59f301c 	ldr	r3, [pc, #28]	; 61072c <_ZN14ScriptCommands17StoryWaitDetected5setupEv+0x24>
  61070c:	e3a01001 	mov	r1, #1	; 0x1
  610710:	e79f3003 	ldr	r3, [pc, r3]
  610714:	e5932000 	ldr	r2, [r3]
  610718:	e5c21b6e 	strb	r1, [r2, #2926]
  61071c:	e3a02000 	mov	r2, #0	; 0x0
  610720:	e5933000 	ldr	r3, [r3]
  610724:	e5c32b6f 	strb	r2, [r3, #2927]
  610728:	e12fff1e 	bx	lr
  61072c:	008784dc 	.word	0x008784dc
