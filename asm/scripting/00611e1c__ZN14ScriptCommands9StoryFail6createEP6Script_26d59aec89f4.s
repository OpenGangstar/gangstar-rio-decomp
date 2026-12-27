/* _ZN14ScriptCommands9StoryFail6createEP6Script
 * ScriptCommands::StoryFail::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2243
 * Address: 0x00611e1c  Size: 0x60
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 2243
 * Status: analysis listing
 */

00611e1c <_ZN14ScriptCommands9StoryFail6createEP6Script>:
  611e1c:	e59f104c 	ldr	r1, [pc, #76]	; 611e70 <_ZN14ScriptCommands9StoryFail6createEP6Script+0x54>
  611e20:	e3a02d6f 	mov	r2, #7104	; 0x1bc0
  611e24:	e92d4070 	push	{r4, r5, r6, lr}
  611e28:	e08f1001 	add	r1, pc, r1
  611e2c:	e1a05000 	mov	r5, r0
  611e30:	e3a03001 	mov	r3, #1	; 0x1
  611e34:	e3a00014 	mov	r0, #20	; 0x14
  611e38:	e59f4034 	ldr	r4, [pc, #52]	; 611e74 <_ZN14ScriptCommands9StoryFail6createEP6Script+0x58>
  611e3c:	ebf5e91a 	bl	38c2ac <_Z11CustomAllocjPKcii>
  611e40:	e59f2030 	ldr	r2, [pc, #48]	; 611e78 <_ZN14ScriptCommands9StoryFail6createEP6Script+0x5c>
  611e44:	e08f4004 	add	r4, pc, r4
  611e48:	e3a01000 	mov	r1, #0	; 0x0
  611e4c:	e7942002 	ldr	r2, [r4, r2]
  611e50:	e5801010 	str	r1, [r0, #16]
  611e54:	e580100c 	str	r1, [r0, #12]
  611e58:	e2821040 	add	r1, r2, #64	; 0x40
  611e5c:	e5805004 	str	r5, [r0, #4]
  611e60:	e2822008 	add	r2, r2, #8	; 0x8
  611e64:	e5801008 	str	r1, [r0, #8]
  611e68:	e5802000 	str	r2, [r0]
  611e6c:	e8bd8070 	pop	{r4, r5, r6, pc}
  611e70:	007415bc 	.word	0x007415bc
  611e74:	00873660 	.word	0x00873660
  611e78:	00002e18 	.word	0x00002e18
