/* _ZN14ScriptCommands24PlayerRecordFakePosition5setupEv
 * ScriptCommands::PlayerRecordFakePosition::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21397
 * Address: 0x0060d3f0  Size: 0x5c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 21397
 * Status: analysis listing
 */

0060d3f0 <_ZN14ScriptCommands24PlayerRecordFakePosition5setupEv>:
  60d3f0:	e92d4010 	push	{r4, lr}
  60d3f4:	e24dd010 	sub	sp, sp, #16	; 0x10
  60d3f8:	ebf60d83 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  60d3fc:	e59f3044 	ldr	r3, [pc, #68]	; 60d448 <_ZN14ScriptCommands24PlayerRecordFakePosition5setupEv+0x58>
  60d400:	e79f3003 	ldr	r3, [pc, r3]
  60d404:	e5933000 	ldr	r3, [r3]
  60d408:	e1a01003 	mov	r1, r3
  60d40c:	e5933000 	ldr	r3, [r3]
  60d410:	e1a04000 	mov	r4, r0
  60d414:	e28d0004 	add	r0, sp, #4	; 0x4
  60d418:	e1a0e00f 	mov	lr, pc
  60d41c:	e593f06c 	ldr	pc, [r3, #108]
  60d420:	e3a03001 	mov	r3, #1	; 0x1
  60d424:	e5c430cd 	strb	r3, [r4, #205]
  60d428:	eddd7a01 	flds	s15, [sp, #4]
  60d42c:	edc47a34 	fsts	s15, [r4, #208]
  60d430:	eddd7a02 	flds	s15, [sp, #8]
  60d434:	edc47a35 	fsts	s15, [r4, #212]
  60d438:	eddd7a03 	flds	s15, [sp, #12]
  60d43c:	edc47a36 	fsts	s15, [r4, #216]
  60d440:	e28dd010 	add	sp, sp, #16	; 0x10
  60d444:	e8bd8010 	pop	{r4, pc}
  60d448:	0087b7ec 	.word	0x0087b7ec
