/* _ZN14ScriptCommands16ActorRaiseWeaponC2EP6Script
 * ScriptCommands::ActorRaiseWeapon::ActorRaiseWeapon(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13417
 * Address: 0x006000c8  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 13417
 * Status: analysis listing
 */

006000c8 <_ZN14ScriptCommands16ActorRaiseWeaponC2EP6Script>:
  6000c8:	e59f2040 	ldr	r2, [pc, #64]	; 600110 <_ZN14ScriptCommands16ActorRaiseWeaponC2EP6Script+0x48>
  6000cc:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  6000d0:	e59fc03c 	ldr	ip, [pc, #60]	; 600114 <_ZN14ScriptCommands16ActorRaiseWeaponC2EP6Script+0x4c>
  6000d4:	e59f403c 	ldr	r4, [pc, #60]	; 600118 <_ZN14ScriptCommands16ActorRaiseWeaponC2EP6Script+0x50>
  6000d8:	e08f2002 	add	r2, pc, r2
  6000dc:	e5801004 	str	r1, [r0, #4]
  6000e0:	e792c00c 	ldr	ip, [r2, ip]
  6000e4:	e7924004 	ldr	r4, [r2, r4]
  6000e8:	e3a02000 	mov	r2, #0	; 0x0
  6000ec:	e580200c 	str	r2, [r0, #12]
  6000f0:	e28c2040 	add	r2, ip, #64	; 0x40
  6000f4:	e284400c 	add	r4, r4, #12	; 0xc
  6000f8:	e28cc008 	add	ip, ip, #8	; 0x8
  6000fc:	e5804010 	str	r4, [r0, #16]
  600100:	e5802008 	str	r2, [r0, #8]
  600104:	e580c000 	str	ip, [r0]
  600108:	e8bd0010 	pop	{r4}
  60010c:	e12fff1e 	bx	lr
  600110:	008853cc 	.word	0x008853cc
  600114:	000007e8 	.word	0x000007e8
  600118:	000041b8 	.word	0x000041b8
