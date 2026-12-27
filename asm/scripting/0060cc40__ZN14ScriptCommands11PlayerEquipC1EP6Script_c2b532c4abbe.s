/* _ZN14ScriptCommands11PlayerEquipC1EP6Script
 * ScriptCommands::PlayerEquip::PlayerEquip(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22263
 * Address: 0x0060cc40  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 22263
 * Status: analysis listing
 */

0060cc40 <_ZN14ScriptCommands11PlayerEquipC1EP6Script>:
  60cc40:	e59fc034 	ldr	ip, [pc, #52]	; 60cc7c <_ZN14ScriptCommands11PlayerEquipC1EP6Script+0x3c>
  60cc44:	e59f2034 	ldr	r2, [pc, #52]	; 60cc80 <_ZN14ScriptCommands11PlayerEquipC1EP6Script+0x40>
  60cc48:	e08fc00c 	add	ip, pc, ip
  60cc4c:	e5801004 	str	r1, [r0, #4]
  60cc50:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  60cc54:	e79c2002 	ldr	r2, [ip, r2]
  60cc58:	e3a04000 	mov	r4, #0	; 0x0
  60cc5c:	e5804010 	str	r4, [r0, #16]
  60cc60:	e2821040 	add	r1, r2, #64	; 0x40
  60cc64:	e580400c 	str	r4, [r0, #12]
  60cc68:	e2822008 	add	r2, r2, #8	; 0x8
  60cc6c:	e5801008 	str	r1, [r0, #8]
  60cc70:	e5802000 	str	r2, [r0]
  60cc74:	e8bd0010 	pop	{r4}
  60cc78:	e12fff1e 	bx	lr
  60cc7c:	0087885c 	.word	0x0087885c
  60cc80:	00002e64 	.word	0x00002e64
