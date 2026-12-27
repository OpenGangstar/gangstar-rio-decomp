/* _ZN14ScriptCommands13ItemRemoveAllC1EP6Script
 * ScriptCommands::ItemRemoveAll::ItemRemoveAll(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27996
 * Address: 0x00606b7c  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 27996
 * Status: analysis listing
 */

00606b7c <_ZN14ScriptCommands13ItemRemoveAllC1EP6Script>:
  606b7c:	e59fc028 	ldr	ip, [pc, #40]	; 606bac <_ZN14ScriptCommands13ItemRemoveAllC1EP6Script+0x30>
  606b80:	e59f2028 	ldr	r2, [pc, #40]	; 606bb0 <_ZN14ScriptCommands13ItemRemoveAllC1EP6Script+0x34>
  606b84:	e08fc00c 	add	ip, pc, ip
  606b88:	e5801004 	str	r1, [r0, #4]
  606b8c:	e3a01000 	mov	r1, #0	; 0x0
  606b90:	e580100c 	str	r1, [r0, #12]
  606b94:	e79c2002 	ldr	r2, [ip, r2]
  606b98:	e2821040 	add	r1, r2, #64	; 0x40
  606b9c:	e2822008 	add	r2, r2, #8	; 0x8
  606ba0:	e5801008 	str	r1, [r0, #8]
  606ba4:	e5802000 	str	r2, [r0]
  606ba8:	e12fff1e 	bx	lr
  606bac:	0087e920 	.word	0x0087e920
  606bb0:	00000de8 	.word	0x00000de8
