/* _ZN14ScriptCommands14MissionStoreID6createEP6Script
 * ScriptCommands::MissionStoreID::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32322
 * Address: 0x006075d8  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 32322
 * Status: analysis listing
 */

006075d8 <_ZN14ScriptCommands14MissionStoreID6createEP6Script>:
  6075d8:	e59f102c 	ldr	r1, [pc, #44]	; 60760c <_ZN14ScriptCommands14MissionStoreID6createEP6Script+0x34>
  6075dc:	e3002fd3 	movw	r2, #4051	; 0xfd3
  6075e0:	e92d4070 	push	{r4, r5, r6, lr}
  6075e4:	e3a03001 	mov	r3, #1	; 0x1
  6075e8:	e1a04000 	mov	r4, r0
  6075ec:	e08f1001 	add	r1, pc, r1
  6075f0:	e3a00014 	mov	r0, #20	; 0x14
  6075f4:	ebf6132c 	bl	38c2ac <_Z11CustomAllocjPKcii>
  6075f8:	e1a01004 	mov	r1, r4
  6075fc:	e1a05000 	mov	r5, r0
  607600:	eb000017 	bl	607664 <_ZN14ScriptCommands14MissionStoreIDC1EP6Script>
  607604:	e1a00005 	mov	r0, r5
  607608:	e8bd8070 	pop	{r4, r5, r6, pc}
  60760c:	0074bdf8 	.word	0x0074bdf8
