/* _ZN14ScriptCommands12MissionStart6createEP6Script
 * ScriptCommands::MissionStart::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27629
 * Address: 0x00606d70  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 27629
 * Status: analysis listing
 */

00606d70 <_ZN14ScriptCommands12MissionStart6createEP6Script>:
  606d70:	e59f102c 	ldr	r1, [pc, #44]	; 606da4 <_ZN14ScriptCommands12MissionStart6createEP6Script+0x34>
  606d74:	e3002f2c 	movw	r2, #3884	; 0xf2c
  606d78:	e92d4070 	push	{r4, r5, r6, lr}
  606d7c:	e3a03001 	mov	r3, #1	; 0x1
  606d80:	e1a04000 	mov	r4, r0
  606d84:	e08f1001 	add	r1, pc, r1
  606d88:	e3a00018 	mov	r0, #24	; 0x18
  606d8c:	ebf61546 	bl	38c2ac <_Z11CustomAllocjPKcii>
  606d90:	e1a01004 	mov	r1, r4
  606d94:	e1a05000 	mov	r5, r0
  606d98:	eb000019 	bl	606e04 <_ZN14ScriptCommands12MissionStartC1EP6Script>
  606d9c:	e1a00005 	mov	r0, r5
  606da0:	e8bd8070 	pop	{r4, r5, r6, pc}
  606da4:	0074c660 	.word	0x0074c660
