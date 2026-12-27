/* _ZN14ScriptCommands16ScriptRewindStopC1EP6Script
 * ScriptCommands::ScriptRewindStop::ScriptRewindStop(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31587
 * Address: 0x0060e134  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 31587
 * Status: analysis listing
 */

0060e134 <_ZN14ScriptCommands16ScriptRewindStopC1EP6Script>:
  60e134:	e59fc028 	ldr	ip, [pc, #40]	; 60e164 <_ZN14ScriptCommands16ScriptRewindStopC1EP6Script+0x30>
  60e138:	e59f2028 	ldr	r2, [pc, #40]	; 60e168 <_ZN14ScriptCommands16ScriptRewindStopC1EP6Script+0x34>
  60e13c:	e08fc00c 	add	ip, pc, ip
  60e140:	e5801004 	str	r1, [r0, #4]
  60e144:	e3a01000 	mov	r1, #0	; 0x0
  60e148:	e580100c 	str	r1, [r0, #12]
  60e14c:	e79c2002 	ldr	r2, [ip, r2]
  60e150:	e2821040 	add	r1, r2, #64	; 0x40
  60e154:	e2822008 	add	r2, r2, #8	; 0x8
  60e158:	e5801008 	str	r1, [r0, #8]
  60e15c:	e5802000 	str	r2, [r0]
  60e160:	e12fff1e 	bx	lr
  60e164:	00877368 	.word	0x00877368
  60e168:	000039c0 	.word	0x000039c0
