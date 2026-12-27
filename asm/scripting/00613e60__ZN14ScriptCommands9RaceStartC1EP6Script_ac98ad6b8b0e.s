/* _ZN14ScriptCommands9RaceStartC1EP6Script
 * ScriptCommands::RaceStart::RaceStart(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23425
 * Address: 0x00613e60  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 23425
 * Status: analysis listing
 */

00613e60 <_ZN14ScriptCommands9RaceStartC1EP6Script>:
  613e60:	e59f2040 	ldr	r2, [pc, #64]	; 613ea8 <_ZN14ScriptCommands9RaceStartC1EP6Script+0x48>
  613e64:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  613e68:	e59fc03c 	ldr	ip, [pc, #60]	; 613eac <_ZN14ScriptCommands9RaceStartC1EP6Script+0x4c>
  613e6c:	e59f403c 	ldr	r4, [pc, #60]	; 613eb0 <_ZN14ScriptCommands9RaceStartC1EP6Script+0x50>
  613e70:	e08f2002 	add	r2, pc, r2
  613e74:	e5801004 	str	r1, [r0, #4]
  613e78:	e792c00c 	ldr	ip, [r2, ip]
  613e7c:	e7924004 	ldr	r4, [r2, r4]
  613e80:	e3a02000 	mov	r2, #0	; 0x0
  613e84:	e580200c 	str	r2, [r0, #12]
  613e88:	e28c2040 	add	r2, ip, #64	; 0x40
  613e8c:	e284400c 	add	r4, r4, #12	; 0xc
  613e90:	e28cc008 	add	ip, ip, #8	; 0x8
  613e94:	e5804010 	str	r4, [r0, #16]
  613e98:	e5802008 	str	r2, [r0, #8]
  613e9c:	e580c000 	str	ip, [r0]
  613ea0:	e8bd0010 	pop	{r4}
  613ea4:	e12fff1e 	bx	lr
  613ea8:	00871634 	.word	0x00871634
  613eac:	00002cd4 	.word	0x00002cd4
  613eb0:	000041b8 	.word	0x000041b8
