/* _ZN14ScriptCommands16TrainSetPositionC1EP6Script
 * ScriptCommands::TrainSetPosition::TrainSetPosition(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33869
 * Address: 0x00615074  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 33869
 * Status: analysis listing
 */

00615074 <_ZN14ScriptCommands16TrainSetPositionC1EP6Script>:
  615074:	e59f2044 	ldr	r2, [pc, #68]	; 6150c0 <_ZN14ScriptCommands16TrainSetPositionC1EP6Script+0x4c>
  615078:	e92d0030 	push	{r4, r5}
  61507c:	e59fc040 	ldr	ip, [pc, #64]	; 6150c4 <_ZN14ScriptCommands16TrainSetPositionC1EP6Script+0x50>
  615080:	e59f4040 	ldr	r4, [pc, #64]	; 6150c8 <_ZN14ScriptCommands16TrainSetPositionC1EP6Script+0x54>
  615084:	e08f2002 	add	r2, pc, r2
  615088:	e3a05000 	mov	r5, #0	; 0x0
  61508c:	e5801004 	str	r1, [r0, #4]
  615090:	e792c00c 	ldr	ip, [r2, ip]
  615094:	e7924004 	ldr	r4, [r2, r4]
  615098:	e5805010 	str	r5, [r0, #16]
  61509c:	e28c2040 	add	r2, ip, #64	; 0x40
  6150a0:	e284400c 	add	r4, r4, #12	; 0xc
  6150a4:	e28cc008 	add	ip, ip, #8	; 0x8
  6150a8:	e5804014 	str	r4, [r0, #20]
  6150ac:	e5802008 	str	r2, [r0, #8]
  6150b0:	e580c000 	str	ip, [r0]
  6150b4:	e580500c 	str	r5, [r0, #12]
  6150b8:	e8bd0030 	pop	{r4, r5}
  6150bc:	e12fff1e 	bx	lr
  6150c0:	00870420 	.word	0x00870420
  6150c4:	000023d0 	.word	0x000023d0
  6150c8:	000041b8 	.word	0x000041b8
