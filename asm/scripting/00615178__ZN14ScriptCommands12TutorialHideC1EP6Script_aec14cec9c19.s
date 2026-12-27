/* _ZN14ScriptCommands12TutorialHideC1EP6Script
 * ScriptCommands::TutorialHide::TutorialHide(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12979
 * Address: 0x00615178  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 12979
 * Status: analysis listing
 */

00615178 <_ZN14ScriptCommands12TutorialHideC1EP6Script>:
  615178:	e59fc028 	ldr	ip, [pc, #40]	; 6151a8 <_ZN14ScriptCommands12TutorialHideC1EP6Script+0x30>
  61517c:	e59f2028 	ldr	r2, [pc, #40]	; 6151ac <_ZN14ScriptCommands12TutorialHideC1EP6Script+0x34>
  615180:	e08fc00c 	add	ip, pc, ip
  615184:	e5801004 	str	r1, [r0, #4]
  615188:	e3a01000 	mov	r1, #0	; 0x0
  61518c:	e580100c 	str	r1, [r0, #12]
  615190:	e79c2002 	ldr	r2, [ip, r2]
  615194:	e2821040 	add	r1, r2, #64	; 0x40
  615198:	e2822008 	add	r2, r2, #8	; 0x8
  61519c:	e5801008 	str	r1, [r0, #8]
  6151a0:	e5802000 	str	r2, [r0]
  6151a4:	e12fff1e 	bx	lr
  6151a8:	00870324 	.word	0x00870324
  6151ac:	000006e4 	.word	0x000006e4
