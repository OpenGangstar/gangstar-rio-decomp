/* _ZN14ScriptCommands23ActorSetDetectionRadius6createEP6Script
 * ScriptCommands::ActorSetDetectionRadius::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35883
 * Address: 0x00602d20  Size: 0x7c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 35883
 * Status: analysis listing
 */

00602d20 <_ZN14ScriptCommands23ActorSetDetectionRadius6createEP6Script>:
  602d20:	e59f1064 	ldr	r1, [pc, #100]	; 602d8c <_ZN14ScriptCommands23ActorSetDetectionRadius6createEP6Script+0x6c>
  602d24:	e3002a02 	movw	r2, #2562	; 0xa02
  602d28:	e92d4070 	push	{r4, r5, r6, lr}
  602d2c:	e08f1001 	add	r1, pc, r1
  602d30:	e1a05000 	mov	r5, r0
  602d34:	e3a03001 	mov	r3, #1	; 0x1
  602d38:	e3a00018 	mov	r0, #24	; 0x18
  602d3c:	e59f404c 	ldr	r4, [pc, #76]	; 602d90 <_ZN14ScriptCommands23ActorSetDetectionRadius6createEP6Script+0x70>
  602d40:	ebf62559 	bl	38c2ac <_Z11CustomAllocjPKcii>
  602d44:	e59f1048 	ldr	r1, [pc, #72]	; 602d94 <_ZN14ScriptCommands23ActorSetDetectionRadius6createEP6Script+0x74>
  602d48:	e59f2048 	ldr	r2, [pc, #72]	; 602d98 <_ZN14ScriptCommands23ActorSetDetectionRadius6createEP6Script+0x78>
  602d4c:	e08f4004 	add	r4, pc, r4
  602d50:	eddf7a0c 	flds	s15, [pc, #48]
  602d54:	e3a0c000 	mov	ip, #0	; 0x0
  602d58:	e7941001 	ldr	r1, [r4, r1]
  602d5c:	e7942002 	ldr	r2, [r4, r2]
  602d60:	e281100c 	add	r1, r1, #12	; 0xc
  602d64:	e5805004 	str	r5, [r0, #4]
  602d68:	edc07a04 	fsts	s15, [r0, #16]
  602d6c:	e5801014 	str	r1, [r0, #20]
  602d70:	e2821040 	add	r1, r2, #64	; 0x40
  602d74:	e580c00c 	str	ip, [r0, #12]
  602d78:	e2822008 	add	r2, r2, #8	; 0x8
  602d7c:	e5801008 	str	r1, [r0, #8]
  602d80:	e5802000 	str	r2, [r0]
  602d84:	e8bd8070 	pop	{r4, r5, r6, pc}
  602d88:	00000000 	.word	0x00000000
  602d8c:	007506b8 	.word	0x007506b8
  602d90:	00882758 	.word	0x00882758
  602d94:	000041b8 	.word	0x000041b8
  602d98:	00004a88 	.word	0x00004a88
