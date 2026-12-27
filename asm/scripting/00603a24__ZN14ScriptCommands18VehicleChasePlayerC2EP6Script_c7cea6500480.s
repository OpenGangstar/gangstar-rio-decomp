/* _ZN14ScriptCommands18VehicleChasePlayerC2EP6Script
 * ScriptCommands::VehicleChasePlayer::VehicleChasePlayer(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28051
 * Address: 0x00603a24  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 28051
 * Status: analysis listing
 */

00603a24 <_ZN14ScriptCommands18VehicleChasePlayerC2EP6Script>:
  603a24:	e59f2044 	ldr	r2, [pc, #68]	; 603a70 <_ZN14ScriptCommands18VehicleChasePlayerC2EP6Script+0x4c>
  603a28:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  603a2c:	e59fc040 	ldr	ip, [pc, #64]	; 603a74 <_ZN14ScriptCommands18VehicleChasePlayerC2EP6Script+0x50>
  603a30:	e59f4040 	ldr	r4, [pc, #64]	; 603a78 <_ZN14ScriptCommands18VehicleChasePlayerC2EP6Script+0x54>
  603a34:	e08f2002 	add	r2, pc, r2
  603a38:	e5801004 	str	r1, [r0, #4]
  603a3c:	e792c00c 	ldr	ip, [r2, ip]
  603a40:	e7924004 	ldr	r4, [r2, r4]
  603a44:	e3a02000 	mov	r2, #0	; 0x0
  603a48:	e580200c 	str	r2, [r0, #12]
  603a4c:	e28c2040 	add	r2, ip, #64	; 0x40
  603a50:	e284400c 	add	r4, r4, #12	; 0xc
  603a54:	e28cc008 	add	ip, ip, #8	; 0x8
  603a58:	e5804014 	str	r4, [r0, #20]
  603a5c:	e5802008 	str	r2, [r0, #8]
  603a60:	e580c000 	str	ip, [r0]
  603a64:	e5804010 	str	r4, [r0, #16]
  603a68:	e8bd0010 	pop	{r4}
  603a6c:	e12fff1e 	bx	lr
  603a70:	00881a70 	.word	0x00881a70
  603a74:	00004908 	.word	0x00004908
  603a78:	000041b8 	.word	0x000041b8
