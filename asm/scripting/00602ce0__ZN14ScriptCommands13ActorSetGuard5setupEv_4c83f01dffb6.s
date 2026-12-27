/* _ZN14ScriptCommands13ActorSetGuard5setupEv
 * ScriptCommands::ActorSetGuard::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27169
 * Address: 0x00602ce0  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 27169
 * Status: analysis listing
 */

00602ce0 <_ZN14ScriptCommands13ActorSetGuard5setupEv>:
  602ce0:	e92d4070 	push	{r4, r5, r6, lr}
  602ce4:	e280101c 	add	r1, r0, #28	; 0x1c
  602ce8:	e1a04000 	mov	r4, r0
  602cec:	e5900004 	ldr	r0, [r0, #4]
  602cf0:	ebf9ff61 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  602cf4:	e5941014 	ldr	r1, [r4, #20]
  602cf8:	e5d42018 	ldrb	r2, [r4, #24]
  602cfc:	e1a05000 	mov	r5, r0
  602d00:	ebfdee75 	bl	57e6dc <_ZN9Character8setGuardEfb>
  602d04:	eebf7a00 	fconsts	s14, #240
  602d08:	edd47a04 	flds	s15, [r4, #16]
  602d0c:	eef47a47 	fcmps	s15, s14
  602d10:	eef1fa10 	fmstat
  602d14:	1e173a90 	fmrsne	r3, s15
  602d18:	15853940 	strne	r3, [r5, #2368]
  602d1c:	e8bd8070 	pop	{r4, r5, r6, pc}
