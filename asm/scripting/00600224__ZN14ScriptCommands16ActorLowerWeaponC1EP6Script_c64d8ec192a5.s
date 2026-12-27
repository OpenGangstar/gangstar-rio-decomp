/* _ZN14ScriptCommands16ActorLowerWeaponC1EP6Script
 * ScriptCommands::ActorLowerWeapon::ActorLowerWeapon(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13806
 * Address: 0x00600224  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 13806
 * Status: analysis listing
 */

00600224 <_ZN14ScriptCommands16ActorLowerWeaponC1EP6Script>:
  600224:	e59f2040 	ldr	r2, [pc, #64]	; 60026c <_ZN14ScriptCommands16ActorLowerWeaponC1EP6Script+0x48>
  600228:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  60022c:	e59fc03c 	ldr	ip, [pc, #60]	; 600270 <_ZN14ScriptCommands16ActorLowerWeaponC1EP6Script+0x4c>
  600230:	e59f403c 	ldr	r4, [pc, #60]	; 600274 <_ZN14ScriptCommands16ActorLowerWeaponC1EP6Script+0x50>
  600234:	e08f2002 	add	r2, pc, r2
  600238:	e5801004 	str	r1, [r0, #4]
  60023c:	e792c00c 	ldr	ip, [r2, ip]
  600240:	e7924004 	ldr	r4, [r2, r4]
  600244:	e3a02000 	mov	r2, #0	; 0x0
  600248:	e580200c 	str	r2, [r0, #12]
  60024c:	e28c2040 	add	r2, ip, #64	; 0x40
  600250:	e284400c 	add	r4, r4, #12	; 0xc
  600254:	e28cc008 	add	ip, ip, #8	; 0x8
  600258:	e5804010 	str	r4, [r0, #16]
  60025c:	e5802008 	str	r2, [r0, #8]
  600260:	e580c000 	str	ip, [r0]
  600264:	e8bd0010 	pop	{r4}
  600268:	e12fff1e 	bx	lr
  60026c:	00885270 	.word	0x00885270
  600270:	00003094 	.word	0x00003094
  600274:	000041b8 	.word	0x000041b8
