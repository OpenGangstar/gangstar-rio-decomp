/* _ZN14ScriptCommands10ActorShoot5setupEv
 * ScriptCommands::ActorShoot::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13531
 * Address: 0x00600658  Size: 0x60
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 13531
 * Status: analysis listing
 */

00600658 <_ZN14ScriptCommands10ActorShoot5setupEv>:
  600658:	e92d4010 	push	{r4, lr}
  60065c:	e2801010 	add	r1, r0, #16	; 0x10
  600660:	e5900004 	ldr	r0, [r0, #4]
  600664:	ebfa0904 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  600668:	e5903000 	ldr	r3, [r0]
  60066c:	e1a04000 	mov	r4, r0
  600670:	e1a0e00f 	mov	lr, pc
  600674:	e593f164 	ldr	pc, [r3, #356]
  600678:	ebf92626 	bl	449f18 <_ZNK6Weapon9isGrenadeEv>
  60067c:	e3500000 	cmp	r0, #0	; 0x0
  600680:	1a000009 	bne	6006ac <_ZN14ScriptCommands10ActorShoot5setupEv+0x54>
  600684:	e5943000 	ldr	r3, [r4]
  600688:	e1a00004 	mov	r0, r4
  60068c:	e1a0e00f 	mov	lr, pc
  600690:	e593f164 	ldr	pc, [r3, #356]
  600694:	e1a01000 	mov	r1, r0
  600698:	e1a00004 	mov	r0, r4
  60069c:	ebfde57a 	bl	579c8c <_ZN9Character5shootEP6Weapon>
  6006a0:	e1a00004 	mov	r0, r4
  6006a4:	e8bd4010 	pop	{r4, lr}
  6006a8:	eafe4ad7 	b	59320c <_ZN9Character14setAimingTimerEv>
  6006ac:	e1a00004 	mov	r0, r4
  6006b0:	ebfde51f 	bl	579b34 <_ZN9Character10useGrenadeEv>
  6006b4:	eafffff9 	b	6006a0 <_ZN14ScriptCommands10ActorShoot5setupEv+0x48>
