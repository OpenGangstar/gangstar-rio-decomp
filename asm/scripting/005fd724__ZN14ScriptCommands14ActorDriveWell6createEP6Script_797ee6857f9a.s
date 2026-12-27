/* _ZN14ScriptCommands14ActorDriveWell6createEP6Script
 * ScriptCommands::ActorDriveWell::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6383
 * Address: 0x005fd724  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 6383
 * Status: analysis listing
 */

005fd724 <_ZN14ScriptCommands14ActorDriveWell6createEP6Script>:
  5fd724:	e59f102c 	ldr	r1, [pc, #44]	; 5fd758 <_ZN14ScriptCommands14ActorDriveWell6createEP6Script+0x34>
  5fd728:	e300247e 	movw	r2, #1150	; 0x47e
  5fd72c:	e92d4070 	push	{r4, r5, r6, lr}
  5fd730:	e3a03001 	mov	r3, #1	; 0x1
  5fd734:	e1a04000 	mov	r4, r0
  5fd738:	e08f1001 	add	r1, pc, r1
  5fd73c:	e3a00018 	mov	r0, #24	; 0x18
  5fd740:	ebf63ad9 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5fd744:	e1a01004 	mov	r1, r4
  5fd748:	e1a05000 	mov	r5, r0
  5fd74c:	eb000046 	bl	5fd86c <_ZN14ScriptCommands14ActorDriveWellC1EP6Script>
  5fd750:	e1a00005 	mov	r0, r5
  5fd754:	e8bd8070 	pop	{r4, r5, r6, pc}
  5fd758:	00755cac 	.word	0x00755cac
