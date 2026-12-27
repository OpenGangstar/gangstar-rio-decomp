/* _ZN14ScriptCommands34SystemPreventSpawnInFrontOfVehicle5setupEv
 * ScriptCommands::SystemPreventSpawnInFrontOfVehicle::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13199
 * Address: 0x00612ed8  Size: 0x4c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 13199
 * Status: analysis listing
 */

00612ed8 <_ZN14ScriptCommands34SystemPreventSpawnInFrontOfVehicle5setupEv>:
  612ed8:	e92d4010 	push	{r4, lr}
  612edc:	e1a04000 	mov	r4, r0
  612ee0:	e2801014 	add	r1, r0, #20	; 0x14
  612ee4:	e5900004 	ldr	r0, [r0, #4]
  612ee8:	ebf9bee3 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  612eec:	e5d41010 	ldrb	r1, [r4, #16]
  612ef0:	e3510000 	cmp	r1, #0	; 0x0
  612ef4:	1a000003 	bne	612f08 <_ZN14ScriptCommands34SystemPreventSpawnInFrontOfVehicle5setupEv+0x30>
  612ef8:	e59f301c 	ldr	r3, [pc, #28]	; 612f1c <_ZN14ScriptCommands34SystemPreventSpawnInFrontOfVehicle5setupEv+0x44>
  612efc:	e79f0003 	ldr	r0, [pc, r3]
  612f00:	e8bd4010 	pop	{r4, lr}
  612f04:	eafab64f 	b	4c0848 <_ZN8SpawnMgr16SetChasedVehicleEP7Vehicle>
  612f08:	e59f3010 	ldr	r3, [pc, #16]	; 612f20 <_ZN14ScriptCommands34SystemPreventSpawnInFrontOfVehicle5setupEv+0x48>
  612f0c:	e1a01000 	mov	r1, r0
  612f10:	e79f0003 	ldr	r0, [pc, r3]
  612f14:	e8bd4010 	pop	{r4, lr}
  612f18:	eafab64a 	b	4c0848 <_ZN8SpawnMgr16SetChasedVehicleEP7Vehicle>
  612f1c:	00874f9c 	.word	0x00874f9c
  612f20:	00874f88 	.word	0x00874f88
