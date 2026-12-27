/* _ZN14ScriptCommands9ActorDown6createEP6Script
 * ScriptCommands::ActorDown::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8854
 * Address: 0x005ffeac  Size: 0x70
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 8854
 * Status: analysis listing
 */

005ffeac <_ZN14ScriptCommands9ActorDown6createEP6Script>:
  5ffeac:	e59f1058 	ldr	r1, [pc, #88]	; 5fff0c <_ZN14ScriptCommands9ActorDown6createEP6Script+0x60>
  5ffeb0:	e30026e9 	movw	r2, #1769	; 0x6e9
  5ffeb4:	e92d4070 	push	{r4, r5, r6, lr}
  5ffeb8:	e08f1001 	add	r1, pc, r1
  5ffebc:	e1a05000 	mov	r5, r0
  5ffec0:	e3a03001 	mov	r3, #1	; 0x1
  5ffec4:	e3a00014 	mov	r0, #20	; 0x14
  5ffec8:	e59f4040 	ldr	r4, [pc, #64]	; 5fff10 <_ZN14ScriptCommands9ActorDown6createEP6Script+0x64>
  5ffecc:	ebf630f6 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5ffed0:	e59f103c 	ldr	r1, [pc, #60]	; 5fff14 <_ZN14ScriptCommands9ActorDown6createEP6Script+0x68>
  5ffed4:	e59f203c 	ldr	r2, [pc, #60]	; 5fff18 <_ZN14ScriptCommands9ActorDown6createEP6Script+0x6c>
  5ffed8:	e08f4004 	add	r4, pc, r4
  5ffedc:	e3a0c000 	mov	ip, #0	; 0x0
  5ffee0:	e7941001 	ldr	r1, [r4, r1]
  5ffee4:	e7942002 	ldr	r2, [r4, r2]
  5ffee8:	e281100c 	add	r1, r1, #12	; 0xc
  5ffeec:	e5805004 	str	r5, [r0, #4]
  5ffef0:	e5801010 	str	r1, [r0, #16]
  5ffef4:	e2821040 	add	r1, r2, #64	; 0x40
  5ffef8:	e580c00c 	str	ip, [r0, #12]
  5ffefc:	e2822008 	add	r2, r2, #8	; 0x8
  5fff00:	e5801008 	str	r1, [r0, #8]
  5fff04:	e5802000 	str	r2, [r0]
  5fff08:	e8bd8070 	pop	{r4, r5, r6, pc}
  5fff0c:	0075352c 	.word	0x0075352c
  5fff10:	008855cc 	.word	0x008855cc
  5fff14:	000041b8 	.word	0x000041b8
  5fff18:	000016e0 	.word	0x000016e0
