/* _ZN14ScriptCommands12ActorStunned6createEP6Script
 * ScriptCommands::ActorStunned::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27528
 * Address: 0x005fff30  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 27528
 * Status: analysis listing
 */

005fff30 <_ZN14ScriptCommands12ActorStunned6createEP6Script>:
  5fff30:	e59f102c 	ldr	r1, [pc, #44]	; 5fff64 <_ZN14ScriptCommands12ActorStunned6createEP6Script+0x34>
  5fff34:	e3a02e6f 	mov	r2, #1776	; 0x6f0
  5fff38:	e92d4070 	push	{r4, r5, r6, lr}
  5fff3c:	e3a03001 	mov	r3, #1	; 0x1
  5fff40:	e1a04000 	mov	r4, r0
  5fff44:	e08f1001 	add	r1, pc, r1
  5fff48:	e3a00014 	mov	r0, #20	; 0x14
  5fff4c:	ebf630d6 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5fff50:	e1a01004 	mov	r1, r4
  5fff54:	e1a05000 	mov	r5, r0
  5fff58:	eb00001b 	bl	5fffcc <_ZN14ScriptCommands12ActorStunnedC1EP6Script>
  5fff5c:	e1a00005 	mov	r0, r5
  5fff60:	e8bd8070 	pop	{r4, r5, r6, pc}
  5fff64:	007534a0 	.word	0x007534a0
