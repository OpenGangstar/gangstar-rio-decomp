/* _ZN14ScriptCommands9RaceStartC2EP6Script
 * ScriptCommands::RaceStart::RaceStart(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24811
 * Address: 0x00613e0c  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 24811
 * Status: analysis listing
 */

00613e0c <_ZN14ScriptCommands9RaceStartC2EP6Script>:
  613e0c:	e59f2040 	ldr	r2, [pc, #64]	; 613e54 <_ZN14ScriptCommands9RaceStartC2EP6Script+0x48>
  613e10:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  613e14:	e59fc03c 	ldr	ip, [pc, #60]	; 613e58 <_ZN14ScriptCommands9RaceStartC2EP6Script+0x4c>
  613e18:	e59f403c 	ldr	r4, [pc, #60]	; 613e5c <_ZN14ScriptCommands9RaceStartC2EP6Script+0x50>
  613e1c:	e08f2002 	add	r2, pc, r2
  613e20:	e5801004 	str	r1, [r0, #4]
  613e24:	e792c00c 	ldr	ip, [r2, ip]
  613e28:	e7924004 	ldr	r4, [r2, r4]
  613e2c:	e3a02000 	mov	r2, #0	; 0x0
  613e30:	e580200c 	str	r2, [r0, #12]
  613e34:	e28c2040 	add	r2, ip, #64	; 0x40
  613e38:	e284400c 	add	r4, r4, #12	; 0xc
  613e3c:	e28cc008 	add	ip, ip, #8	; 0x8
  613e40:	e5804010 	str	r4, [r0, #16]
  613e44:	e5802008 	str	r2, [r0, #8]
  613e48:	e580c000 	str	ip, [r0]
  613e4c:	e8bd0010 	pop	{r4}
  613e50:	e12fff1e 	bx	lr
  613e54:	00871688 	.word	0x00871688
  613e58:	00002cd4 	.word	0x00002cd4
  613e5c:	000041b8 	.word	0x000041b8
