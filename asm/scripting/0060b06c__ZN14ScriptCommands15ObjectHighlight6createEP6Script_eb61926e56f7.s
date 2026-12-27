/* _ZN14ScriptCommands15ObjectHighlight6createEP6Script
 * ScriptCommands::ObjectHighlight::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21908
 * Address: 0x0060b06c  Size: 0x74
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 21908
 * Status: analysis listing
 */

0060b06c <_ZN14ScriptCommands15ObjectHighlight6createEP6Script>:
  60b06c:	e59f105c 	ldr	r1, [pc, #92]	; 60b0d0 <_ZN14ScriptCommands15ObjectHighlight6createEP6Script+0x64>
  60b070:	e3a02d4e 	mov	r2, #4992	; 0x1380
  60b074:	e92d4070 	push	{r4, r5, r6, lr}
  60b078:	e08f1001 	add	r1, pc, r1
  60b07c:	e1a05000 	mov	r5, r0
  60b080:	e3a03001 	mov	r3, #1	; 0x1
  60b084:	e3a00018 	mov	r0, #24	; 0x18
  60b088:	e59f4044 	ldr	r4, [pc, #68]	; 60b0d4 <_ZN14ScriptCommands15ObjectHighlight6createEP6Script+0x68>
  60b08c:	ebf60486 	bl	38c2ac <_Z11CustomAllocjPKcii>
  60b090:	e59f1040 	ldr	r1, [pc, #64]	; 60b0d8 <_ZN14ScriptCommands15ObjectHighlight6createEP6Script+0x6c>
  60b094:	e59f2040 	ldr	r2, [pc, #64]	; 60b0dc <_ZN14ScriptCommands15ObjectHighlight6createEP6Script+0x70>
  60b098:	e08f4004 	add	r4, pc, r4
  60b09c:	e3a0c000 	mov	ip, #0	; 0x0
  60b0a0:	e7941001 	ldr	r1, [r4, r1]
  60b0a4:	e7942002 	ldr	r2, [r4, r2]
  60b0a8:	e281100c 	add	r1, r1, #12	; 0xc
  60b0ac:	e5805004 	str	r5, [r0, #4]
  60b0b0:	e5801014 	str	r1, [r0, #20]
  60b0b4:	e2821040 	add	r1, r2, #64	; 0x40
  60b0b8:	e580c010 	str	ip, [r0, #16]
  60b0bc:	e2822008 	add	r2, r2, #8	; 0x8
  60b0c0:	e5801008 	str	r1, [r0, #8]
  60b0c4:	e5802000 	str	r2, [r0]
  60b0c8:	e580c00c 	str	ip, [r0, #12]
  60b0cc:	e8bd8070 	pop	{r4, r5, r6, pc}
  60b0d0:	0074836c 	.word	0x0074836c
  60b0d4:	0087a40c 	.word	0x0087a40c
  60b0d8:	000041b8 	.word	0x000041b8
  60b0dc:	000019a4 	.word	0x000019a4
