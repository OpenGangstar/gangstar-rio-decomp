/* _ZN14ScriptCommands17StoryWaitDetected6revertEv
 * ScriptCommands::StoryWaitDetected::revert()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18960
 * Address: 0x00610764  Size: 0x24
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 18960
 * Status: analysis listing
 */

00610764 <_ZN14ScriptCommands17StoryWaitDetected6revertEv>:
  610764:	e59f2018 	ldr	r2, [pc, #24]	; 610784 <_ZN14ScriptCommands17StoryWaitDetected6revertEv+0x20>
  610768:	e3a03000 	mov	r3, #0	; 0x0
  61076c:	e79f2002 	ldr	r2, [pc, r2]
  610770:	e5921000 	ldr	r1, [r2]
  610774:	e5c13b6e 	strb	r3, [r1, #2926]
  610778:	e5922000 	ldr	r2, [r2]
  61077c:	e5c23b6f 	strb	r3, [r2, #2927]
  610780:	e12fff1e 	bx	lr
  610784:	00878480 	.word	0x00878480
