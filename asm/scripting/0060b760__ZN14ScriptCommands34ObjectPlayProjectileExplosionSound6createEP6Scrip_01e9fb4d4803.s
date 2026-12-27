/* _ZN14ScriptCommands34ObjectPlayProjectileExplosionSound6createEP6Script
 * ScriptCommands::ObjectPlayProjectileExplosionSound::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3848
 * Address: 0x0060b760  Size: 0x70
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 3848
 * Status: analysis listing
 */

0060b760 <_ZN14ScriptCommands34ObjectPlayProjectileExplosionSound6createEP6Script>:
  60b760:	e59f1058 	ldr	r1, [pc, #88]	; 60b7c0 <_ZN14ScriptCommands34ObjectPlayProjectileExplosionSound6createEP6Script+0x60>
  60b764:	e301240b 	movw	r2, #5131	; 0x140b
  60b768:	e92d4070 	push	{r4, r5, r6, lr}
  60b76c:	e08f1001 	add	r1, pc, r1
  60b770:	e1a05000 	mov	r5, r0
  60b774:	e3a03001 	mov	r3, #1	; 0x1
  60b778:	e3a00014 	mov	r0, #20	; 0x14
  60b77c:	e59f4040 	ldr	r4, [pc, #64]	; 60b7c4 <_ZN14ScriptCommands34ObjectPlayProjectileExplosionSound6createEP6Script+0x64>
  60b780:	ebf602c9 	bl	38c2ac <_Z11CustomAllocjPKcii>
  60b784:	e59f103c 	ldr	r1, [pc, #60]	; 60b7c8 <_ZN14ScriptCommands34ObjectPlayProjectileExplosionSound6createEP6Script+0x68>
  60b788:	e59f203c 	ldr	r2, [pc, #60]	; 60b7cc <_ZN14ScriptCommands34ObjectPlayProjectileExplosionSound6createEP6Script+0x6c>
  60b78c:	e08f4004 	add	r4, pc, r4
  60b790:	e3a0c000 	mov	ip, #0	; 0x0
  60b794:	e7941001 	ldr	r1, [r4, r1]
  60b798:	e7942002 	ldr	r2, [r4, r2]
  60b79c:	e281100c 	add	r1, r1, #12	; 0xc
  60b7a0:	e5805004 	str	r5, [r0, #4]
  60b7a4:	e5801010 	str	r1, [r0, #16]
  60b7a8:	e2821040 	add	r1, r2, #64	; 0x40
  60b7ac:	e580c00c 	str	ip, [r0, #12]
  60b7b0:	e2822008 	add	r2, r2, #8	; 0x8
  60b7b4:	e5801008 	str	r1, [r0, #8]
  60b7b8:	e5802000 	str	r2, [r0]
  60b7bc:	e8bd8070 	pop	{r4, r5, r6, pc}
  60b7c0:	00747c78 	.word	0x00747c78
  60b7c4:	00879d18 	.word	0x00879d18
  60b7c8:	000041b8 	.word	0x000041b8
  60b7cc:	00003400 	.word	0x00003400
