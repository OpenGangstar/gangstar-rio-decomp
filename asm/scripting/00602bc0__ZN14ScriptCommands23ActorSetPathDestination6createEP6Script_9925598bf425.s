/* _ZN14ScriptCommands23ActorSetPathDestination6createEP6Script
 * ScriptCommands::ActorSetPathDestination::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21692
 * Address: 0x00602bc0  Size: 0x60
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 21692
 * Status: analysis listing
 */

00602bc0 <_ZN14ScriptCommands23ActorSetPathDestination6createEP6Script>:
  602bc0:	e59f104c 	ldr	r1, [pc, #76]	; 602c14 <_ZN14ScriptCommands23ActorSetPathDestination6createEP6Script+0x54>
  602bc4:	e30029e3 	movw	r2, #2531	; 0x9e3
  602bc8:	e92d4070 	push	{r4, r5, r6, lr}
  602bcc:	e08f1001 	add	r1, pc, r1
  602bd0:	e1a05000 	mov	r5, r0
  602bd4:	e3a03001 	mov	r3, #1	; 0x1
  602bd8:	e3a00014 	mov	r0, #20	; 0x14
  602bdc:	e59f4034 	ldr	r4, [pc, #52]	; 602c18 <_ZN14ScriptCommands23ActorSetPathDestination6createEP6Script+0x58>
  602be0:	ebf625b1 	bl	38c2ac <_Z11CustomAllocjPKcii>
  602be4:	e59f2030 	ldr	r2, [pc, #48]	; 602c1c <_ZN14ScriptCommands23ActorSetPathDestination6createEP6Script+0x5c>
  602be8:	e08f4004 	add	r4, pc, r4
  602bec:	e3a01000 	mov	r1, #0	; 0x0
  602bf0:	e7942002 	ldr	r2, [r4, r2]
  602bf4:	e5c01010 	strb	r1, [r0, #16]
  602bf8:	e580100c 	str	r1, [r0, #12]
  602bfc:	e2821040 	add	r1, r2, #64	; 0x40
  602c00:	e5805004 	str	r5, [r0, #4]
  602c04:	e2822008 	add	r2, r2, #8	; 0x8
  602c08:	e5801008 	str	r1, [r0, #8]
  602c0c:	e5802000 	str	r2, [r0]
  602c10:	e8bd8070 	pop	{r4, r5, r6, pc}
  602c14:	00750818 	.word	0x00750818
  602c18:	008828bc 	.word	0x008828bc
  602c1c:	00003ed0 	.word	0x00003ed0
