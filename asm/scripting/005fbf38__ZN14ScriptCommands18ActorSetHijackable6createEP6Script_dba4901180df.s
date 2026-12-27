/* _ZN14ScriptCommands18ActorSetHijackable6createEP6Script
 * ScriptCommands::ActorSetHijackable::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1814
 * Address: 0x005fbf38  Size: 0x74
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 1814
 * Status: analysis listing
 */

005fbf38 <_ZN14ScriptCommands18ActorSetHijackable6createEP6Script>:
  5fbf38:	e59f105c 	ldr	r1, [pc, #92]	; 5fbf9c <_ZN14ScriptCommands18ActorSetHijackable6createEP6Script+0x64>
  5fbf3c:	e3a02fa7 	mov	r2, #668	; 0x29c
  5fbf40:	e92d4070 	push	{r4, r5, r6, lr}
  5fbf44:	e08f1001 	add	r1, pc, r1
  5fbf48:	e1a05000 	mov	r5, r0
  5fbf4c:	e3a03001 	mov	r3, #1	; 0x1
  5fbf50:	e3a00018 	mov	r0, #24	; 0x18
  5fbf54:	e59f4044 	ldr	r4, [pc, #68]	; 5fbfa0 <_ZN14ScriptCommands18ActorSetHijackable6createEP6Script+0x68>
  5fbf58:	ebf640d3 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5fbf5c:	e59f1040 	ldr	r1, [pc, #64]	; 5fbfa4 <_ZN14ScriptCommands18ActorSetHijackable6createEP6Script+0x6c>
  5fbf60:	e59f2040 	ldr	r2, [pc, #64]	; 5fbfa8 <_ZN14ScriptCommands18ActorSetHijackable6createEP6Script+0x70>
  5fbf64:	e08f4004 	add	r4, pc, r4
  5fbf68:	e3a0c000 	mov	ip, #0	; 0x0
  5fbf6c:	e7941001 	ldr	r1, [r4, r1]
  5fbf70:	e7942002 	ldr	r2, [r4, r2]
  5fbf74:	e281100c 	add	r1, r1, #12	; 0xc
  5fbf78:	e5805004 	str	r5, [r0, #4]
  5fbf7c:	e5801014 	str	r1, [r0, #20]
  5fbf80:	e2821040 	add	r1, r2, #64	; 0x40
  5fbf84:	e5c0c010 	strb	ip, [r0, #16]
  5fbf88:	e2822008 	add	r2, r2, #8	; 0x8
  5fbf8c:	e5801008 	str	r1, [r0, #8]
  5fbf90:	e5802000 	str	r2, [r0]
  5fbf94:	e580c00c 	str	ip, [r0, #12]
  5fbf98:	e8bd8070 	pop	{r4, r5, r6, pc}
  5fbf9c:	007574a0 	.word	0x007574a0
  5fbfa0:	00889540 	.word	0x00889540
  5fbfa4:	000041b8 	.word	0x000041b8
  5fbfa8:	000025e0 	.word	0x000025e0
