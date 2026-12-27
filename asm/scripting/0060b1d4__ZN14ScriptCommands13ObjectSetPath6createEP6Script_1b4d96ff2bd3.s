/* _ZN14ScriptCommands13ObjectSetPath6createEP6Script
 * ScriptCommands::ObjectSetPath::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23269
 * Address: 0x0060b1d4  Size: 0x78
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 23269
 * Status: analysis listing
 */

0060b1d4 <_ZN14ScriptCommands13ObjectSetPath6createEP6Script>:
  60b1d4:	e59f1060 	ldr	r1, [pc, #96]	; 60b23c <_ZN14ScriptCommands13ObjectSetPath6createEP6Script+0x68>
  60b1d8:	e301239f 	movw	r2, #5023	; 0x139f
  60b1dc:	e92d4070 	push	{r4, r5, r6, lr}
  60b1e0:	e08f1001 	add	r1, pc, r1
  60b1e4:	e1a05000 	mov	r5, r0
  60b1e8:	e3a03001 	mov	r3, #1	; 0x1
  60b1ec:	e3a0001c 	mov	r0, #28	; 0x1c
  60b1f0:	e59f4048 	ldr	r4, [pc, #72]	; 60b240 <_ZN14ScriptCommands13ObjectSetPath6createEP6Script+0x6c>
  60b1f4:	ebf6042c 	bl	38c2ac <_Z11CustomAllocjPKcii>
  60b1f8:	e59f1044 	ldr	r1, [pc, #68]	; 60b244 <_ZN14ScriptCommands13ObjectSetPath6createEP6Script+0x70>
  60b1fc:	e59f2044 	ldr	r2, [pc, #68]	; 60b248 <_ZN14ScriptCommands13ObjectSetPath6createEP6Script+0x74>
  60b200:	e08f4004 	add	r4, pc, r4
  60b204:	e3a0c000 	mov	ip, #0	; 0x0
  60b208:	e7941001 	ldr	r1, [r4, r1]
  60b20c:	e7942002 	ldr	r2, [r4, r2]
  60b210:	e281100c 	add	r1, r1, #12	; 0xc
  60b214:	e2824040 	add	r4, r2, #64	; 0x40
  60b218:	e2822008 	add	r2, r2, #8	; 0x8
  60b21c:	e5805004 	str	r5, [r0, #4]
  60b220:	e5c0c010 	strb	ip, [r0, #16]
  60b224:	e5801018 	str	r1, [r0, #24]
  60b228:	e5804008 	str	r4, [r0, #8]
  60b22c:	e5802000 	str	r2, [r0]
  60b230:	e580c00c 	str	ip, [r0, #12]
  60b234:	e5801014 	str	r1, [r0, #20]
  60b238:	e8bd8070 	pop	{r4, r5, r6, pc}
  60b23c:	00748204 	.word	0x00748204
  60b240:	0087a2a4 	.word	0x0087a2a4
  60b244:	000041b8 	.word	0x000041b8
  60b248:	00002d54 	.word	0x00002d54
