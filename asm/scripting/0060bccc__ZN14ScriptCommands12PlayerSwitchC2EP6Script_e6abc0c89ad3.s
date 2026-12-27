/* _ZN14ScriptCommands12PlayerSwitchC2EP6Script
 * ScriptCommands::PlayerSwitch::PlayerSwitch(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 543
 * Address: 0x0060bccc  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 543
 * Status: analysis listing
 */

0060bccc <_ZN14ScriptCommands12PlayerSwitchC2EP6Script>:
  60bccc:	e59f2040 	ldr	r2, [pc, #64]	; 60bd14 <_ZN14ScriptCommands12PlayerSwitchC2EP6Script+0x48>
  60bcd0:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  60bcd4:	e59fc03c 	ldr	ip, [pc, #60]	; 60bd18 <_ZN14ScriptCommands12PlayerSwitchC2EP6Script+0x4c>
  60bcd8:	e59f403c 	ldr	r4, [pc, #60]	; 60bd1c <_ZN14ScriptCommands12PlayerSwitchC2EP6Script+0x50>
  60bcdc:	e08f2002 	add	r2, pc, r2
  60bce0:	e5801004 	str	r1, [r0, #4]
  60bce4:	e792c00c 	ldr	ip, [r2, ip]
  60bce8:	e7924004 	ldr	r4, [r2, r4]
  60bcec:	e3a02000 	mov	r2, #0	; 0x0
  60bcf0:	e580200c 	str	r2, [r0, #12]
  60bcf4:	e28c2040 	add	r2, ip, #64	; 0x40
  60bcf8:	e284400c 	add	r4, r4, #12	; 0xc
  60bcfc:	e28cc008 	add	ip, ip, #8	; 0x8
  60bd00:	e5804010 	str	r4, [r0, #16]
  60bd04:	e5802008 	str	r2, [r0, #8]
  60bd08:	e580c000 	str	ip, [r0]
  60bd0c:	e8bd0010 	pop	{r4}
  60bd10:	e12fff1e 	bx	lr
  60bd14:	008797c8 	.word	0x008797c8
  60bd18:	000036ac 	.word	0x000036ac
  60bd1c:	000041b8 	.word	0x000041b8
