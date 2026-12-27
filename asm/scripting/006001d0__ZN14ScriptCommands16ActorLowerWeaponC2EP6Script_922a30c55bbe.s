/* _ZN14ScriptCommands16ActorLowerWeaponC2EP6Script
 * ScriptCommands::ActorLowerWeapon::ActorLowerWeapon(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19655
 * Address: 0x006001d0  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 19655
 * Status: analysis listing
 */

006001d0 <_ZN14ScriptCommands16ActorLowerWeaponC2EP6Script>:
  6001d0:	e59f2040 	ldr	r2, [pc, #64]	; 600218 <_ZN14ScriptCommands16ActorLowerWeaponC2EP6Script+0x48>
  6001d4:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  6001d8:	e59fc03c 	ldr	ip, [pc, #60]	; 60021c <_ZN14ScriptCommands16ActorLowerWeaponC2EP6Script+0x4c>
  6001dc:	e59f403c 	ldr	r4, [pc, #60]	; 600220 <_ZN14ScriptCommands16ActorLowerWeaponC2EP6Script+0x50>
  6001e0:	e08f2002 	add	r2, pc, r2
  6001e4:	e5801004 	str	r1, [r0, #4]
  6001e8:	e792c00c 	ldr	ip, [r2, ip]
  6001ec:	e7924004 	ldr	r4, [r2, r4]
  6001f0:	e3a02000 	mov	r2, #0	; 0x0
  6001f4:	e580200c 	str	r2, [r0, #12]
  6001f8:	e28c2040 	add	r2, ip, #64	; 0x40
  6001fc:	e284400c 	add	r4, r4, #12	; 0xc
  600200:	e28cc008 	add	ip, ip, #8	; 0x8
  600204:	e5804010 	str	r4, [r0, #16]
  600208:	e5802008 	str	r2, [r0, #8]
  60020c:	e580c000 	str	ip, [r0]
  600210:	e8bd0010 	pop	{r4}
  600214:	e12fff1e 	bx	lr
  600218:	008852c4 	.word	0x008852c4
  60021c:	00003094 	.word	0x00003094
  600220:	000041b8 	.word	0x000041b8
