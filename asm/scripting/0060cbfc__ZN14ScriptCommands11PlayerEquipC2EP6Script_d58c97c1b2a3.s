/* _ZN14ScriptCommands11PlayerEquipC2EP6Script
 * ScriptCommands::PlayerEquip::PlayerEquip(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32786
 * Address: 0x0060cbfc  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 32786
 * Status: analysis listing
 */

0060cbfc <_ZN14ScriptCommands11PlayerEquipC2EP6Script>:
  60cbfc:	e59fc034 	ldr	ip, [pc, #52]	; 60cc38 <_ZN14ScriptCommands11PlayerEquipC2EP6Script+0x3c>
  60cc00:	e59f2034 	ldr	r2, [pc, #52]	; 60cc3c <_ZN14ScriptCommands11PlayerEquipC2EP6Script+0x40>
  60cc04:	e08fc00c 	add	ip, pc, ip
  60cc08:	e5801004 	str	r1, [r0, #4]
  60cc0c:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  60cc10:	e79c2002 	ldr	r2, [ip, r2]
  60cc14:	e3a04000 	mov	r4, #0	; 0x0
  60cc18:	e5804010 	str	r4, [r0, #16]
  60cc1c:	e2821040 	add	r1, r2, #64	; 0x40
  60cc20:	e580400c 	str	r4, [r0, #12]
  60cc24:	e2822008 	add	r2, r2, #8	; 0x8
  60cc28:	e5801008 	str	r1, [r0, #8]
  60cc2c:	e5802000 	str	r2, [r0]
  60cc30:	e8bd0010 	pop	{r4}
  60cc34:	e12fff1e 	bx	lr
  60cc38:	008788a0 	.word	0x008788a0
  60cc3c:	00002e64 	.word	0x00002e64
