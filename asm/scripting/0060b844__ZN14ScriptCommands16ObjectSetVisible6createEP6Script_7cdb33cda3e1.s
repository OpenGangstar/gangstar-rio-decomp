/* _ZN14ScriptCommands16ObjectSetVisible6createEP6Script
 * ScriptCommands::ObjectSetVisible::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11657
 * Address: 0x0060b844  Size: 0x74
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 11657
 * Status: analysis listing
 */

0060b844 <_ZN14ScriptCommands16ObjectSetVisible6createEP6Script>:
  60b844:	e59f105c 	ldr	r1, [pc, #92]	; 60b8a8 <_ZN14ScriptCommands16ObjectSetVisible6createEP6Script+0x64>
  60b848:	e3012423 	movw	r2, #5155	; 0x1423
  60b84c:	e92d4070 	push	{r4, r5, r6, lr}
  60b850:	e08f1001 	add	r1, pc, r1
  60b854:	e1a05000 	mov	r5, r0
  60b858:	e3a03001 	mov	r3, #1	; 0x1
  60b85c:	e3a00018 	mov	r0, #24	; 0x18
  60b860:	e59f4044 	ldr	r4, [pc, #68]	; 60b8ac <_ZN14ScriptCommands16ObjectSetVisible6createEP6Script+0x68>
  60b864:	ebf60290 	bl	38c2ac <_Z11CustomAllocjPKcii>
  60b868:	e59f1040 	ldr	r1, [pc, #64]	; 60b8b0 <_ZN14ScriptCommands16ObjectSetVisible6createEP6Script+0x6c>
  60b86c:	e59f2040 	ldr	r2, [pc, #64]	; 60b8b4 <_ZN14ScriptCommands16ObjectSetVisible6createEP6Script+0x70>
  60b870:	e08f4004 	add	r4, pc, r4
  60b874:	e3a0c000 	mov	ip, #0	; 0x0
  60b878:	e7941001 	ldr	r1, [r4, r1]
  60b87c:	e7942002 	ldr	r2, [r4, r2]
  60b880:	e281100c 	add	r1, r1, #12	; 0xc
  60b884:	e5805004 	str	r5, [r0, #4]
  60b888:	e5801010 	str	r1, [r0, #16]
  60b88c:	e2821040 	add	r1, r2, #64	; 0x40
  60b890:	e5c0c014 	strb	ip, [r0, #20]
  60b894:	e2822008 	add	r2, r2, #8	; 0x8
  60b898:	e5801008 	str	r1, [r0, #8]
  60b89c:	e5802000 	str	r2, [r0]
  60b8a0:	e580c00c 	str	ip, [r0, #12]
  60b8a4:	e8bd8070 	pop	{r4, r5, r6, pc}
  60b8a8:	00747b94 	.word	0x00747b94
  60b8ac:	00879c34 	.word	0x00879c34
  60b8b0:	000041b8 	.word	0x000041b8
  60b8b4:	00002138 	.word	0x00002138
