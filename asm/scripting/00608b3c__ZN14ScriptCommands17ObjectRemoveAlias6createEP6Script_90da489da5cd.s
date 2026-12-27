/* _ZN14ScriptCommands17ObjectRemoveAlias6createEP6Script
 * ScriptCommands::ObjectRemoveAlias::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30989
 * Address: 0x00608b3c  Size: 0x70
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 30989
 * Status: analysis listing
 */

00608b3c <_ZN14ScriptCommands17ObjectRemoveAlias6createEP6Script>:
  608b3c:	e59f1058 	ldr	r1, [pc, #88]	; 608b9c <_ZN14ScriptCommands17ObjectRemoveAlias6createEP6Script+0x60>
  608b40:	e3012144 	movw	r2, #4420	; 0x1144
  608b44:	e92d4070 	push	{r4, r5, r6, lr}
  608b48:	e08f1001 	add	r1, pc, r1
  608b4c:	e1a05000 	mov	r5, r0
  608b50:	e3a03001 	mov	r3, #1	; 0x1
  608b54:	e3a00014 	mov	r0, #20	; 0x14
  608b58:	e59f4040 	ldr	r4, [pc, #64]	; 608ba0 <_ZN14ScriptCommands17ObjectRemoveAlias6createEP6Script+0x64>
  608b5c:	ebf60dd2 	bl	38c2ac <_Z11CustomAllocjPKcii>
  608b60:	e59f103c 	ldr	r1, [pc, #60]	; 608ba4 <_ZN14ScriptCommands17ObjectRemoveAlias6createEP6Script+0x68>
  608b64:	e59f203c 	ldr	r2, [pc, #60]	; 608ba8 <_ZN14ScriptCommands17ObjectRemoveAlias6createEP6Script+0x6c>
  608b68:	e08f4004 	add	r4, pc, r4
  608b6c:	e3a0c000 	mov	ip, #0	; 0x0
  608b70:	e7941001 	ldr	r1, [r4, r1]
  608b74:	e7942002 	ldr	r2, [r4, r2]
  608b78:	e281100c 	add	r1, r1, #12	; 0xc
  608b7c:	e5805004 	str	r5, [r0, #4]
  608b80:	e5801010 	str	r1, [r0, #16]
  608b84:	e2821040 	add	r1, r2, #64	; 0x40
  608b88:	e580c00c 	str	ip, [r0, #12]
  608b8c:	e2822008 	add	r2, r2, #8	; 0x8
  608b90:	e5801008 	str	r1, [r0, #8]
  608b94:	e5802000 	str	r2, [r0]
  608b98:	e8bd8070 	pop	{r4, r5, r6, pc}
  608b9c:	0074a89c 	.word	0x0074a89c
  608ba0:	0087c93c 	.word	0x0087c93c
  608ba4:	000041b8 	.word	0x000041b8
  608ba8:	00004054 	.word	0x00004054
