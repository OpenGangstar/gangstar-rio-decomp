/* _ZN14ScriptCommands16ActorRaiseWeaponC1EP6Script
 * ScriptCommands::ActorRaiseWeapon::ActorRaiseWeapon(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32089
 * Address: 0x0060011c  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 32089
 * Status: analysis listing
 */

0060011c <_ZN14ScriptCommands16ActorRaiseWeaponC1EP6Script>:
  60011c:	e59f2040 	ldr	r2, [pc, #64]	; 600164 <_ZN14ScriptCommands16ActorRaiseWeaponC1EP6Script+0x48>
  600120:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  600124:	e59fc03c 	ldr	ip, [pc, #60]	; 600168 <_ZN14ScriptCommands16ActorRaiseWeaponC1EP6Script+0x4c>
  600128:	e59f403c 	ldr	r4, [pc, #60]	; 60016c <_ZN14ScriptCommands16ActorRaiseWeaponC1EP6Script+0x50>
  60012c:	e08f2002 	add	r2, pc, r2
  600130:	e5801004 	str	r1, [r0, #4]
  600134:	e792c00c 	ldr	ip, [r2, ip]
  600138:	e7924004 	ldr	r4, [r2, r4]
  60013c:	e3a02000 	mov	r2, #0	; 0x0
  600140:	e580200c 	str	r2, [r0, #12]
  600144:	e28c2040 	add	r2, ip, #64	; 0x40
  600148:	e284400c 	add	r4, r4, #12	; 0xc
  60014c:	e28cc008 	add	ip, ip, #8	; 0x8
  600150:	e5804010 	str	r4, [r0, #16]
  600154:	e5802008 	str	r2, [r0, #8]
  600158:	e580c000 	str	ip, [r0]
  60015c:	e8bd0010 	pop	{r4}
  600160:	e12fff1e 	bx	lr
  600164:	00885378 	.word	0x00885378
  600168:	000007e8 	.word	0x000007e8
  60016c:	000041b8 	.word	0x000041b8
