/* _ZN14ScriptCommands16ActorSetInTurret6createEP6Script
 * ScriptCommands::ActorSetInTurret::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25235
 * Address: 0x00602f08  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 25235
 * Status: analysis listing
 */

00602f08 <_ZN14ScriptCommands16ActorSetInTurret6createEP6Script>:
  602f08:	e59f102c 	ldr	r1, [pc, #44]	; 602f3c <_ZN14ScriptCommands16ActorSetInTurret6createEP6Script+0x34>
  602f0c:	e3002a2c 	movw	r2, #2604	; 0xa2c
  602f10:	e92d4070 	push	{r4, r5, r6, lr}
  602f14:	e3a03001 	mov	r3, #1	; 0x1
  602f18:	e1a04000 	mov	r4, r0
  602f1c:	e08f1001 	add	r1, pc, r1
  602f20:	e3a00018 	mov	r0, #24	; 0x18
  602f24:	ebf624e0 	bl	38c2ac <_Z11CustomAllocjPKcii>
  602f28:	e1a01004 	mov	r1, r4
  602f2c:	e1a05000 	mov	r5, r0
  602f30:	eb00001c 	bl	602fa8 <_ZN14ScriptCommands16ActorSetInTurretC1EP6Script>
  602f34:	e1a00005 	mov	r0, r5
  602f38:	e8bd8070 	pop	{r4, r5, r6, pc}
  602f3c:	007504c8 	.word	0x007504c8
