/* _ZN14ScriptCommands21GhettoBlasterLockTune5setupEv
 * ScriptCommands::GhettoBlasterLockTune::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30932
 * Address: 0x00614b94  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 30932
 * Status: analysis listing
 */

00614b94 <_ZN14ScriptCommands21GhettoBlasterLockTune5setupEv>:
  614b94:	e92d4010 	push	{r4, lr}
  614b98:	e2801014 	add	r1, r0, #20	; 0x14
  614b9c:	e1a04000 	mov	r4, r0
  614ba0:	e5900004 	ldr	r0, [r0, #4]
  614ba4:	ebf9b7b4 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  614ba8:	e300310a 	movw	r3, #266	; 0x10a
  614bac:	e5902050 	ldr	r2, [r0, #80]
  614bb0:	e1520003 	cmp	r2, r3
  614bb4:	18bd8010 	popne	{r4, pc}
  614bb8:	e5941010 	ldr	r1, [r4, #16]
  614bbc:	e8bd4010 	pop	{r4, lr}
  614bc0:	eafb8e8d 	b	4f85fc <_ZN13GhettoBlaster8lockTuneEPKc>
