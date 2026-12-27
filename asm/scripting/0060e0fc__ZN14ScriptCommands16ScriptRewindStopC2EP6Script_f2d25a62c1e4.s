/* _ZN14ScriptCommands16ScriptRewindStopC2EP6Script
 * ScriptCommands::ScriptRewindStop::ScriptRewindStop(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2449
 * Address: 0x0060e0fc  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 2449
 * Status: analysis listing
 */

0060e0fc <_ZN14ScriptCommands16ScriptRewindStopC2EP6Script>:
  60e0fc:	e59fc028 	ldr	ip, [pc, #40]	; 60e12c <_ZN14ScriptCommands16ScriptRewindStopC2EP6Script+0x30>
  60e100:	e59f2028 	ldr	r2, [pc, #40]	; 60e130 <_ZN14ScriptCommands16ScriptRewindStopC2EP6Script+0x34>
  60e104:	e08fc00c 	add	ip, pc, ip
  60e108:	e5801004 	str	r1, [r0, #4]
  60e10c:	e3a01000 	mov	r1, #0	; 0x0
  60e110:	e580100c 	str	r1, [r0, #12]
  60e114:	e79c2002 	ldr	r2, [ip, r2]
  60e118:	e2821040 	add	r1, r2, #64	; 0x40
  60e11c:	e2822008 	add	r2, r2, #8	; 0x8
  60e120:	e5801008 	str	r1, [r0, #8]
  60e124:	e5802000 	str	r2, [r0]
  60e128:	e12fff1e 	bx	lr
  60e12c:	008773a0 	.word	0x008773a0
  60e130:	000039c0 	.word	0x000039c0
