/* _ZN14ScriptCommands13ItemRemoveAllC2EP6Script
 * ScriptCommands::ItemRemoveAll::ItemRemoveAll(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21148
 * Address: 0x00606b44  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 21148
 * Status: analysis listing
 */

00606b44 <_ZN14ScriptCommands13ItemRemoveAllC2EP6Script>:
  606b44:	e59fc028 	ldr	ip, [pc, #40]	; 606b74 <_ZN14ScriptCommands13ItemRemoveAllC2EP6Script+0x30>
  606b48:	e59f2028 	ldr	r2, [pc, #40]	; 606b78 <_ZN14ScriptCommands13ItemRemoveAllC2EP6Script+0x34>
  606b4c:	e08fc00c 	add	ip, pc, ip
  606b50:	e5801004 	str	r1, [r0, #4]
  606b54:	e3a01000 	mov	r1, #0	; 0x0
  606b58:	e580100c 	str	r1, [r0, #12]
  606b5c:	e79c2002 	ldr	r2, [ip, r2]
  606b60:	e2821040 	add	r1, r2, #64	; 0x40
  606b64:	e2822008 	add	r2, r2, #8	; 0x8
  606b68:	e5801008 	str	r1, [r0, #8]
  606b6c:	e5802000 	str	r2, [r0]
  606b70:	e12fff1e 	bx	lr
  606b74:	0087e958 	.word	0x0087e958
  606b78:	00000de8 	.word	0x00000de8
