/* _ZN14ScriptCommands26StoryWaitCheckpointVehicle5setupEv
 * ScriptCommands::StoryWaitCheckpointVehicle::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32461
 * Address: 0x00610898  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 32461
 * Status: analysis listing
 */

00610898 <_ZN14ScriptCommands26StoryWaitCheckpointVehicle5setupEv>:
  610898:	e92d4070 	push	{r4, r5, r6, lr}
  61089c:	e5905004 	ldr	r5, [r0, #4]
  6108a0:	e1a04000 	mov	r4, r0
  6108a4:	e2801010 	add	r1, r0, #16	; 0x10
  6108a8:	e1a00005 	mov	r0, r5
  6108ac:	ebf9c872 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  6108b0:	e59f3018 	ldr	r3, [pc, #24]	; 6108d0 <_ZN14ScriptCommands26StoryWaitCheckpointVehicle5setupEv+0x38>
  6108b4:	e3a02000 	mov	r2, #0	; 0x0
  6108b8:	e5850018 	str	r0, [r5, #24]
  6108bc:	e79f0003 	ldr	r0, [pc, r3]
  6108c0:	e5943004 	ldr	r3, [r4, #4]
  6108c4:	e5931018 	ldr	r1, [r3, #24]
  6108c8:	e8bd4070 	pop	{r4, r5, r6, lr}
  6108cc:	eaff39d8 	b	5df034 <_ZN17GameObjectManager7disableEP11LevelObjectb>
  6108d0:	008781e8 	.word	0x008781e8
