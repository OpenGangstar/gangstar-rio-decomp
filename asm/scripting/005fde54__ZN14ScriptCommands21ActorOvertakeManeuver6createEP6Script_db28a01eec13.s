/* _ZN14ScriptCommands21ActorOvertakeManeuver6createEP6Script
 * ScriptCommands::ActorOvertakeManeuver::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25175
 * Address: 0x005fde54  Size: 0x70
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 25175
 * Status: analysis listing
 */

005fde54 <_ZN14ScriptCommands21ActorOvertakeManeuver6createEP6Script>:
  5fde54:	e59f1058 	ldr	r1, [pc, #88]	; 5fdeb4 <_ZN14ScriptCommands21ActorOvertakeManeuver6createEP6Script+0x60>
  5fde58:	e30024cd 	movw	r2, #1229	; 0x4cd
  5fde5c:	e92d4070 	push	{r4, r5, r6, lr}
  5fde60:	e08f1001 	add	r1, pc, r1
  5fde64:	e1a05000 	mov	r5, r0
  5fde68:	e3a03001 	mov	r3, #1	; 0x1
  5fde6c:	e3a00014 	mov	r0, #20	; 0x14
  5fde70:	e59f4040 	ldr	r4, [pc, #64]	; 5fdeb8 <_ZN14ScriptCommands21ActorOvertakeManeuver6createEP6Script+0x64>
  5fde74:	ebf6390c 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5fde78:	e59f103c 	ldr	r1, [pc, #60]	; 5fdebc <_ZN14ScriptCommands21ActorOvertakeManeuver6createEP6Script+0x68>
  5fde7c:	e59f203c 	ldr	r2, [pc, #60]	; 5fdec0 <_ZN14ScriptCommands21ActorOvertakeManeuver6createEP6Script+0x6c>
  5fde80:	e08f4004 	add	r4, pc, r4
  5fde84:	e3a0c000 	mov	ip, #0	; 0x0
  5fde88:	e7941001 	ldr	r1, [r4, r1]
  5fde8c:	e7942002 	ldr	r2, [r4, r2]
  5fde90:	e281100c 	add	r1, r1, #12	; 0xc
  5fde94:	e5805004 	str	r5, [r0, #4]
  5fde98:	e5801010 	str	r1, [r0, #16]
  5fde9c:	e2821040 	add	r1, r2, #64	; 0x40
  5fdea0:	e580c00c 	str	ip, [r0, #12]
  5fdea4:	e2822008 	add	r2, r2, #8	; 0x8
  5fdea8:	e5801008 	str	r1, [r0, #8]
  5fdeac:	e5802000 	str	r2, [r0]
  5fdeb0:	e8bd8070 	pop	{r4, r5, r6, pc}
  5fdeb4:	00755584 	.word	0x00755584
  5fdeb8:	00887624 	.word	0x00887624
  5fdebc:	000041b8 	.word	0x000041b8
  5fdec0:	00003724 	.word	0x00003724
