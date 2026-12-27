/* _ZN14ScriptCommands16ScriptPlayRandomC1EP6Script
 * ScriptCommands::ScriptPlayRandom::ScriptPlayRandom(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12314
 * Address: 0x0060e02c  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 12314
 * Status: analysis listing
 */

0060e02c <_ZN14ScriptCommands16ScriptPlayRandomC1EP6Script>:
  60e02c:	e59fc028 	ldr	ip, [pc, #40]	; 60e05c <_ZN14ScriptCommands16ScriptPlayRandomC1EP6Script+0x30>
  60e030:	e59f2028 	ldr	r2, [pc, #40]	; 60e060 <_ZN14ScriptCommands16ScriptPlayRandomC1EP6Script+0x34>
  60e034:	e08fc00c 	add	ip, pc, ip
  60e038:	e5801004 	str	r1, [r0, #4]
  60e03c:	e3a01000 	mov	r1, #0	; 0x0
  60e040:	e5801014 	str	r1, [r0, #20]
  60e044:	e79c2002 	ldr	r2, [ip, r2]
  60e048:	e2821048 	add	r1, r2, #72	; 0x48
  60e04c:	e2822008 	add	r2, r2, #8	; 0x8
  60e050:	e5801008 	str	r1, [r0, #8]
  60e054:	e5802000 	str	r2, [r0]
  60e058:	e12fff1e 	bx	lr
  60e05c:	00877470 	.word	0x00877470
  60e060:	000022e4 	.word	0x000022e4
