/* _ZN14ScriptCommands17ActorSetThrowable6createEP6Script
 * ScriptCommands::ActorSetThrowable::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10365
 * Address: 0x005fc000  Size: 0x74
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 10365
 * Status: analysis listing
 */

005fc000 <_ZN14ScriptCommands17ActorSetThrowable6createEP6Script>:
  5fc000:	e59f105c 	ldr	r1, [pc, #92]	; 5fc064 <_ZN14ScriptCommands17ActorSetThrowable6createEP6Script+0x64>
  5fc004:	e30022ae 	movw	r2, #686	; 0x2ae
  5fc008:	e92d4070 	push	{r4, r5, r6, lr}
  5fc00c:	e08f1001 	add	r1, pc, r1
  5fc010:	e1a05000 	mov	r5, r0
  5fc014:	e3a03001 	mov	r3, #1	; 0x1
  5fc018:	e3a00018 	mov	r0, #24	; 0x18
  5fc01c:	e59f4044 	ldr	r4, [pc, #68]	; 5fc068 <_ZN14ScriptCommands17ActorSetThrowable6createEP6Script+0x68>
  5fc020:	ebf640a1 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5fc024:	e59f1040 	ldr	r1, [pc, #64]	; 5fc06c <_ZN14ScriptCommands17ActorSetThrowable6createEP6Script+0x6c>
  5fc028:	e59f2040 	ldr	r2, [pc, #64]	; 5fc070 <_ZN14ScriptCommands17ActorSetThrowable6createEP6Script+0x70>
  5fc02c:	e08f4004 	add	r4, pc, r4
  5fc030:	e3a0c000 	mov	ip, #0	; 0x0
  5fc034:	e7941001 	ldr	r1, [r4, r1]
  5fc038:	e7942002 	ldr	r2, [r4, r2]
  5fc03c:	e281100c 	add	r1, r1, #12	; 0xc
  5fc040:	e5805004 	str	r5, [r0, #4]
  5fc044:	e5801010 	str	r1, [r0, #16]
  5fc048:	e2821040 	add	r1, r2, #64	; 0x40
  5fc04c:	e5c0c014 	strb	ip, [r0, #20]
  5fc050:	e2822008 	add	r2, r2, #8	; 0x8
  5fc054:	e5801008 	str	r1, [r0, #8]
  5fc058:	e5802000 	str	r2, [r0]
  5fc05c:	e580c00c 	str	ip, [r0, #12]
  5fc060:	e8bd8070 	pop	{r4, r5, r6, pc}
  5fc064:	007573d8 	.word	0x007573d8
  5fc068:	00889478 	.word	0x00889478
  5fc06c:	000041b8 	.word	0x000041b8
  5fc070:	000049d4 	.word	0x000049d4
