/* _ZN14ScriptCommands16ObjectGiveHealth6createEP6Script
 * ScriptCommands::ObjectGiveHealth::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12464
 * Address: 0x0060af4c  Size: 0x78
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 12464
 * Status: analysis listing
 */

0060af4c <_ZN14ScriptCommands16ObjectGiveHealth6createEP6Script>:
  60af4c:	e59f1060 	ldr	r1, [pc, #96]	; 60afb4 <_ZN14ScriptCommands16ObjectGiveHealth6createEP6Script+0x68>
  60af50:	e301236b 	movw	r2, #4971	; 0x136b
  60af54:	e92d4070 	push	{r4, r5, r6, lr}
  60af58:	e08f1001 	add	r1, pc, r1
  60af5c:	e1a05000 	mov	r5, r0
  60af60:	e3a03001 	mov	r3, #1	; 0x1
  60af64:	e3a0001c 	mov	r0, #28	; 0x1c
  60af68:	e59f4048 	ldr	r4, [pc, #72]	; 60afb8 <_ZN14ScriptCommands16ObjectGiveHealth6createEP6Script+0x6c>
  60af6c:	ebf604ce 	bl	38c2ac <_Z11CustomAllocjPKcii>
  60af70:	e59fc044 	ldr	ip, [pc, #68]	; 60afbc <_ZN14ScriptCommands16ObjectGiveHealth6createEP6Script+0x70>
  60af74:	e59f2044 	ldr	r2, [pc, #68]	; 60afc0 <_ZN14ScriptCommands16ObjectGiveHealth6createEP6Script+0x74>
  60af78:	e08f4004 	add	r4, pc, r4
  60af7c:	e3a01000 	mov	r1, #0	; 0x0
  60af80:	e794c00c 	ldr	ip, [r4, ip]
  60af84:	e7942002 	ldr	r2, [r4, r2]
  60af88:	e28cc00c 	add	ip, ip, #12	; 0xc
  60af8c:	e5805004 	str	r5, [r0, #4]
  60af90:	e580c018 	str	ip, [r0, #24]
  60af94:	e282c040 	add	ip, r2, #64	; 0x40
  60af98:	e5801014 	str	r1, [r0, #20]
  60af9c:	e2822008 	add	r2, r2, #8	; 0x8
  60afa0:	e580c008 	str	ip, [r0, #8]
  60afa4:	e5802000 	str	r2, [r0]
  60afa8:	e580100c 	str	r1, [r0, #12]
  60afac:	e5c01010 	strb	r1, [r0, #16]
  60afb0:	e8bd8070 	pop	{r4, r5, r6, pc}
  60afb4:	0074848c 	.word	0x0074848c
  60afb8:	0087a52c 	.word	0x0087a52c
  60afbc:	000041b8 	.word	0x000041b8
  60afc0:	00002738 	.word	0x00002738
