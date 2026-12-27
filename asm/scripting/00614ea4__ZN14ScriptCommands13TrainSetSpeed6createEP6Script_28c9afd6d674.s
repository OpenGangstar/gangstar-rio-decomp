/* _ZN14ScriptCommands13TrainSetSpeed6createEP6Script
 * ScriptCommands::TrainSetSpeed::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2090
 * Address: 0x00614ea4  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 2090
 * Status: analysis listing
 */

00614ea4 <_ZN14ScriptCommands13TrainSetSpeed6createEP6Script>:
  614ea4:	e59f102c 	ldr	r1, [pc, #44]	; 614ed8 <_ZN14ScriptCommands13TrainSetSpeed6createEP6Script+0x34>
  614ea8:	e3a02d7e 	mov	r2, #8064	; 0x1f80
  614eac:	e92d4070 	push	{r4, r5, r6, lr}
  614eb0:	e3a03001 	mov	r3, #1	; 0x1
  614eb4:	e1a04000 	mov	r4, r0
  614eb8:	e08f1001 	add	r1, pc, r1
  614ebc:	e3a00018 	mov	r0, #24	; 0x18
  614ec0:	ebf5dcf9 	bl	38c2ac <_Z11CustomAllocjPKcii>
  614ec4:	e1a01004 	mov	r1, r4
  614ec8:	e1a05000 	mov	r5, r0
  614ecc:	eb00001c 	bl	614f44 <_ZN14ScriptCommands13TrainSetSpeedC1EP6Script>
  614ed0:	e1a00005 	mov	r0, r5
  614ed4:	e8bd8070 	pop	{r4, r5, r6, pc}
  614ed8:	0073e52c 	.word	0x0073e52c
