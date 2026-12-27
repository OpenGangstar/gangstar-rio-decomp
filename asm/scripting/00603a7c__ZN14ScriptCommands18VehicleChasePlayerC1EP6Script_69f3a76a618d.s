/* _ZN14ScriptCommands18VehicleChasePlayerC1EP6Script
 * ScriptCommands::VehicleChasePlayer::VehicleChasePlayer(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2772
 * Address: 0x00603a7c  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 2772
 * Status: analysis listing
 */

00603a7c <_ZN14ScriptCommands18VehicleChasePlayerC1EP6Script>:
  603a7c:	e59f2044 	ldr	r2, [pc, #68]	; 603ac8 <_ZN14ScriptCommands18VehicleChasePlayerC1EP6Script+0x4c>
  603a80:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  603a84:	e59fc040 	ldr	ip, [pc, #64]	; 603acc <_ZN14ScriptCommands18VehicleChasePlayerC1EP6Script+0x50>
  603a88:	e59f4040 	ldr	r4, [pc, #64]	; 603ad0 <_ZN14ScriptCommands18VehicleChasePlayerC1EP6Script+0x54>
  603a8c:	e08f2002 	add	r2, pc, r2
  603a90:	e5801004 	str	r1, [r0, #4]
  603a94:	e792c00c 	ldr	ip, [r2, ip]
  603a98:	e7924004 	ldr	r4, [r2, r4]
  603a9c:	e3a02000 	mov	r2, #0	; 0x0
  603aa0:	e580200c 	str	r2, [r0, #12]
  603aa4:	e28c2040 	add	r2, ip, #64	; 0x40
  603aa8:	e284400c 	add	r4, r4, #12	; 0xc
  603aac:	e28cc008 	add	ip, ip, #8	; 0x8
  603ab0:	e5804014 	str	r4, [r0, #20]
  603ab4:	e5802008 	str	r2, [r0, #8]
  603ab8:	e580c000 	str	ip, [r0]
  603abc:	e5804010 	str	r4, [r0, #16]
  603ac0:	e8bd0010 	pop	{r4}
  603ac4:	e12fff1e 	bx	lr
  603ac8:	00881a18 	.word	0x00881a18
  603acc:	00004908 	.word	0x00004908
  603ad0:	000041b8 	.word	0x000041b8
