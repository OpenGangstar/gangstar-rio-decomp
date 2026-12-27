/* _ZN14ScriptCommands34SystemPreventSpawnInFrontOfVehicle6createEP6Script
 * ScriptCommands::SystemPreventSpawnInFrontOfVehicle::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17969
 * Address: 0x00612de0  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 17969
 * Status: analysis listing
 */

00612de0 <_ZN14ScriptCommands34SystemPreventSpawnInFrontOfVehicle6createEP6Script>:
  612de0:	e59f102c 	ldr	r1, [pc, #44]	; 612e14 <_ZN14ScriptCommands34SystemPreventSpawnInFrontOfVehicle6createEP6Script+0x34>
  612de4:	e3012cbb 	movw	r2, #7355	; 0x1cbb
  612de8:	e92d4070 	push	{r4, r5, r6, lr}
  612dec:	e3a03001 	mov	r3, #1	; 0x1
  612df0:	e1a04000 	mov	r4, r0
  612df4:	e08f1001 	add	r1, pc, r1
  612df8:	e3a00018 	mov	r0, #24	; 0x18
  612dfc:	ebf5e52a 	bl	38c2ac <_Z11CustomAllocjPKcii>
  612e00:	e1a01004 	mov	r1, r4
  612e04:	e1a05000 	mov	r5, r0
  612e08:	eb00001c 	bl	612e80 <_ZN14ScriptCommands34SystemPreventSpawnInFrontOfVehicleC1EP6Script>
  612e0c:	e1a00005 	mov	r0, r5
  612e10:	e8bd8070 	pop	{r4, r5, r6, pc}
  612e14:	007405f0 	.word	0x007405f0
