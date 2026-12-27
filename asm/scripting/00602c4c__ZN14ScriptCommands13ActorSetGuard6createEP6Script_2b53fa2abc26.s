/* _ZN14ScriptCommands13ActorSetGuard6createEP6Script
 * ScriptCommands::ActorSetGuard::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28410
 * Address: 0x00602c4c  Size: 0x84
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 28410
 * Status: analysis listing
 */

00602c4c <_ZN14ScriptCommands13ActorSetGuard6createEP6Script>:
  602c4c:	e59f106c 	ldr	r1, [pc, #108]	; 602cc0 <_ZN14ScriptCommands13ActorSetGuard6createEP6Script+0x74>
  602c50:	e30029f4 	movw	r2, #2548	; 0x9f4
  602c54:	e92d4070 	push	{r4, r5, r6, lr}
  602c58:	e08f1001 	add	r1, pc, r1
  602c5c:	e1a05000 	mov	r5, r0
  602c60:	e3a03001 	mov	r3, #1	; 0x1
  602c64:	e3a00020 	mov	r0, #32	; 0x20
  602c68:	e59f4054 	ldr	r4, [pc, #84]	; 602cc4 <_ZN14ScriptCommands13ActorSetGuard6createEP6Script+0x78>
  602c6c:	ebf6258e 	bl	38c2ac <_Z11CustomAllocjPKcii>
  602c70:	e59f1050 	ldr	r1, [pc, #80]	; 602cc8 <_ZN14ScriptCommands13ActorSetGuard6createEP6Script+0x7c>
  602c74:	e59f2050 	ldr	r2, [pc, #80]	; 602ccc <_ZN14ScriptCommands13ActorSetGuard6createEP6Script+0x80>
  602c78:	e08f4004 	add	r4, pc, r4
  602c7c:	e3a0c000 	mov	ip, #0	; 0x0
  602c80:	eddf7a0d 	flds	s15, [pc, #52]
  602c84:	e7941001 	ldr	r1, [r4, r1]
  602c88:	e7942002 	ldr	r2, [r4, r2]
  602c8c:	e281100c 	add	r1, r1, #12	; 0xc
  602c90:	e5805004 	str	r5, [r0, #4]
  602c94:	edc07a05 	fsts	s15, [r0, #20]
  602c98:	e580101c 	str	r1, [r0, #28]
  602c9c:	edc07a04 	fsts	s15, [r0, #16]
  602ca0:	e2821040 	add	r1, r2, #64	; 0x40
  602ca4:	e5c0c018 	strb	ip, [r0, #24]
  602ca8:	e2822008 	add	r2, r2, #8	; 0x8
  602cac:	e5801008 	str	r1, [r0, #8]
  602cb0:	e5802000 	str	r2, [r0]
  602cb4:	e580c00c 	str	ip, [r0, #12]
  602cb8:	e8bd8070 	pop	{r4, r5, r6, pc}
  602cbc:	00000000 	.word	0x00000000
  602cc0:	0075078c 	.word	0x0075078c
  602cc4:	0088282c 	.word	0x0088282c
  602cc8:	000041b8 	.word	0x000041b8
  602ccc:	00003208 	.word	0x00003208
