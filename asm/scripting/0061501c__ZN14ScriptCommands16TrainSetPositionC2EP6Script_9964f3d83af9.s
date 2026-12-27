/* _ZN14ScriptCommands16TrainSetPositionC2EP6Script
 * ScriptCommands::TrainSetPosition::TrainSetPosition(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19092
 * Address: 0x0061501c  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 19092
 * Status: analysis listing
 */

0061501c <_ZN14ScriptCommands16TrainSetPositionC2EP6Script>:
  61501c:	e59f2044 	ldr	r2, [pc, #68]	; 615068 <_ZN14ScriptCommands16TrainSetPositionC2EP6Script+0x4c>
  615020:	e92d0030 	push	{r4, r5}
  615024:	e59fc040 	ldr	ip, [pc, #64]	; 61506c <_ZN14ScriptCommands16TrainSetPositionC2EP6Script+0x50>
  615028:	e59f4040 	ldr	r4, [pc, #64]	; 615070 <_ZN14ScriptCommands16TrainSetPositionC2EP6Script+0x54>
  61502c:	e08f2002 	add	r2, pc, r2
  615030:	e3a05000 	mov	r5, #0	; 0x0
  615034:	e5801004 	str	r1, [r0, #4]
  615038:	e792c00c 	ldr	ip, [r2, ip]
  61503c:	e7924004 	ldr	r4, [r2, r4]
  615040:	e5805010 	str	r5, [r0, #16]
  615044:	e28c2040 	add	r2, ip, #64	; 0x40
  615048:	e284400c 	add	r4, r4, #12	; 0xc
  61504c:	e28cc008 	add	ip, ip, #8	; 0x8
  615050:	e5804014 	str	r4, [r0, #20]
  615054:	e5802008 	str	r2, [r0, #8]
  615058:	e580c000 	str	ip, [r0]
  61505c:	e580500c 	str	r5, [r0, #12]
  615060:	e8bd0030 	pop	{r4, r5}
  615064:	e12fff1e 	bx	lr
  615068:	00870478 	.word	0x00870478
  61506c:	000023d0 	.word	0x000023d0
  615070:	000041b8 	.word	0x000041b8
