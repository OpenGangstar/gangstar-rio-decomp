/* _ZN14ScriptCommands16ScriptPlayRandomC2EP6Script
 * ScriptCommands::ScriptPlayRandom::ScriptPlayRandom(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15387
 * Address: 0x0060dff4  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 15387
 * Status: analysis listing
 */

0060dff4 <_ZN14ScriptCommands16ScriptPlayRandomC2EP6Script>:
  60dff4:	e59fc028 	ldr	ip, [pc, #40]	; 60e024 <_ZN14ScriptCommands16ScriptPlayRandomC2EP6Script+0x30>
  60dff8:	e59f2028 	ldr	r2, [pc, #40]	; 60e028 <_ZN14ScriptCommands16ScriptPlayRandomC2EP6Script+0x34>
  60dffc:	e08fc00c 	add	ip, pc, ip
  60e000:	e5801004 	str	r1, [r0, #4]
  60e004:	e3a01000 	mov	r1, #0	; 0x0
  60e008:	e5801014 	str	r1, [r0, #20]
  60e00c:	e79c2002 	ldr	r2, [ip, r2]
  60e010:	e2821048 	add	r1, r2, #72	; 0x48
  60e014:	e2822008 	add	r2, r2, #8	; 0x8
  60e018:	e5801008 	str	r1, [r0, #8]
  60e01c:	e5802000 	str	r2, [r0]
  60e020:	e12fff1e 	bx	lr
  60e024:	008774a8 	.word	0x008774a8
  60e028:	000022e4 	.word	0x000022e4
