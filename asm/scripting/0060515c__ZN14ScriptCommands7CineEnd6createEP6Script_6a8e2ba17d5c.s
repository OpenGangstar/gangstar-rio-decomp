/* _ZN14ScriptCommands7CineEnd6createEP6Script
 * ScriptCommands::CineEnd::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18352
 * Address: 0x0060515c  Size: 0x60
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 18352
 * Status: analysis listing
 */

0060515c <_ZN14ScriptCommands7CineEnd6createEP6Script>:
  60515c:	e59f104c 	ldr	r1, [pc, #76]	; 6051b0 <_ZN14ScriptCommands7CineEnd6createEP6Script+0x54>
  605160:	e3002cc3 	movw	r2, #3267	; 0xcc3
  605164:	e92d4070 	push	{r4, r5, r6, lr}
  605168:	e08f1001 	add	r1, pc, r1
  60516c:	e1a05000 	mov	r5, r0
  605170:	e3a03001 	mov	r3, #1	; 0x1
  605174:	e3a00014 	mov	r0, #20	; 0x14
  605178:	e59f4034 	ldr	r4, [pc, #52]	; 6051b4 <_ZN14ScriptCommands7CineEnd6createEP6Script+0x58>
  60517c:	ebf61c4a 	bl	38c2ac <_Z11CustomAllocjPKcii>
  605180:	e59f2030 	ldr	r2, [pc, #48]	; 6051b8 <_ZN14ScriptCommands7CineEnd6createEP6Script+0x5c>
  605184:	e08f4004 	add	r4, pc, r4
  605188:	e3a01000 	mov	r1, #0	; 0x0
  60518c:	e7942002 	ldr	r2, [r4, r2]
  605190:	e5801010 	str	r1, [r0, #16]
  605194:	e580100c 	str	r1, [r0, #12]
  605198:	e2821040 	add	r1, r2, #64	; 0x40
  60519c:	e5805004 	str	r5, [r0, #4]
  6051a0:	e2822008 	add	r2, r2, #8	; 0x8
  6051a4:	e5801008 	str	r1, [r0, #8]
  6051a8:	e5802000 	str	r2, [r0]
  6051ac:	e8bd8070 	pop	{r4, r5, r6, pc}
  6051b0:	0074e27c 	.word	0x0074e27c
  6051b4:	00880320 	.word	0x00880320
  6051b8:	000035c4 	.word	0x000035c4
