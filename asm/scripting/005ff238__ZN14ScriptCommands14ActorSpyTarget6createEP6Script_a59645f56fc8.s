/* _ZN14ScriptCommands14ActorSpyTarget6createEP6Script
 * ScriptCommands::ActorSpyTarget::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23033
 * Address: 0x005ff238  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 23033
 * Status: analysis listing
 */

005ff238 <_ZN14ScriptCommands14ActorSpyTarget6createEP6Script>:
  5ff238:	e59f102c 	ldr	r1, [pc, #44]	; 5ff26c <_ZN14ScriptCommands14ActorSpyTarget6createEP6Script+0x34>
  5ff23c:	e3002637 	movw	r2, #1591	; 0x637
  5ff240:	e92d4070 	push	{r4, r5, r6, lr}
  5ff244:	e3a03001 	mov	r3, #1	; 0x1
  5ff248:	e1a04000 	mov	r4, r0
  5ff24c:	e08f1001 	add	r1, pc, r1
  5ff250:	e3a0001c 	mov	r0, #28	; 0x1c
  5ff254:	ebf63414 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5ff258:	e1a01004 	mov	r1, r4
  5ff25c:	e1a05000 	mov	r5, r0
  5ff260:	eb00001d 	bl	5ff2dc <_ZN14ScriptCommands14ActorSpyTargetC1EP6Script>
  5ff264:	e1a00005 	mov	r0, r5
  5ff268:	e8bd8070 	pop	{r4, r5, r6, pc}
  5ff26c:	00754198 	.word	0x00754198
