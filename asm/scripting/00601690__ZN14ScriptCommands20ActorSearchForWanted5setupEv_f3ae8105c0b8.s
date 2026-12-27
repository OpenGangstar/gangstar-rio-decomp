/* _ZN14ScriptCommands20ActorSearchForWanted5setupEv
 * ScriptCommands::ActorSearchForWanted::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25523
 * Address: 0x00601690  Size: 0x64
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 25523
 * Status: analysis listing
 */

00601690 <_ZN14ScriptCommands20ActorSearchForWanted5setupEv>:
  601690:	e92d4030 	push	{r4, r5, lr}
  601694:	e2801010 	add	r1, r0, #16	; 0x10
  601698:	e24dd01c 	sub	sp, sp, #28	; 0x1c
  60169c:	e5900004 	ldr	r0, [r0, #4]
  6016a0:	ebfa04f5 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  6016a4:	e5903960 	ldr	r3, [r0, #2400]
  6016a8:	e1a04000 	mov	r4, r0
  6016ac:	e3530000 	cmp	r3, #0	; 0x0
  6016b0:	0a00000d 	beq	6016ec <_ZN14ScriptCommands20ActorSearchForWanted5setupEv+0x5c>
  6016b4:	e28d500c 	add	r5, sp, #12	; 0xc
  6016b8:	e1a01003 	mov	r1, r3
  6016bc:	e1a00005 	mov	r0, r5
  6016c0:	e5933000 	ldr	r3, [r3]
  6016c4:	e1a0e00f 	mov	lr, pc
  6016c8:	e593f06c 	ldr	pc, [r3, #108]
  6016cc:	e1a00004 	mov	r0, r4
  6016d0:	e1a01005 	mov	r1, r5
  6016d4:	e3a02064 	mov	r2, #100	; 0x64
  6016d8:	e3a03001 	mov	r3, #1	; 0x1
  6016dc:	e3a0c000 	mov	ip, #0	; 0x0
  6016e0:	e58dc004 	str	ip, [sp, #4]
  6016e4:	e58dc000 	str	ip, [sp]
  6016e8:	ebfdbf01 	bl	5712f4 <_ZN9Character14setDestinationERKN6glitch4core8vector3dIfEEibbb>
  6016ec:	e28dd01c 	add	sp, sp, #28	; 0x1c
  6016f0:	e8bd8030 	pop	{r4, r5, pc}
