/* _ZN14ScriptCommands10ActorShoot6createEP6Script
 * ScriptCommands::ActorShoot::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20142
 * Address: 0x00600568  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 20142
 * Status: analysis listing
 */

00600568 <_ZN14ScriptCommands10ActorShoot6createEP6Script>:
  600568:	e59f102c 	ldr	r1, [pc, #44]	; 60059c <_ZN14ScriptCommands10ActorShoot6createEP6Script+0x34>
  60056c:	e300274c 	movw	r2, #1868	; 0x74c
  600570:	e92d4070 	push	{r4, r5, r6, lr}
  600574:	e3a03001 	mov	r3, #1	; 0x1
  600578:	e1a04000 	mov	r4, r0
  60057c:	e08f1001 	add	r1, pc, r1
  600580:	e3a00014 	mov	r0, #20	; 0x14
  600584:	ebf62f48 	bl	38c2ac <_Z11CustomAllocjPKcii>
  600588:	e1a01004 	mov	r1, r4
  60058c:	e1a05000 	mov	r5, r0
  600590:	eb00001b 	bl	600604 <_ZN14ScriptCommands10ActorShootC1EP6Script>
  600594:	e1a00005 	mov	r0, r5
  600598:	e8bd8070 	pop	{r4, r5, r6, pc}
  60059c:	00752e68 	.word	0x00752e68
