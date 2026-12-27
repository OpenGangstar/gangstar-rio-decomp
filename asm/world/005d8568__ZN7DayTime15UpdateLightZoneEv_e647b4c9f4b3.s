/* _ZN7DayTime15UpdateLightZoneEv
 * DayTime::UpdateLightZone()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21879
 * Address: 0x005d8568  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:DayTime; source candidate from embedded path
 * Source file candidate: DayTime.cpp
 * Section: .text
 * Alias symbol indices: 21879
 * Status: analysis listing
 */

005d8568 <_ZN7DayTime15UpdateLightZoneEv>:
  5d8568:	e92d4010 	push	{r4, lr}
  5d856c:	e1a04000 	mov	r4, r0
  5d8570:	ebfac2ec 	bl	489128 <_ZN10EnvZoneMgr3GetEv>
  5d8574:	e59f3018 	ldr	r3, [pc, #24]	; 5d8594 <_ZN7DayTime15UpdateLightZoneEv+0x2c>
  5d8578:	e79f3003 	ldr	r3, [pc, r3]
  5d857c:	e5933000 	ldr	r3, [r3]
  5d8580:	e5d3110d 	ldrb	r1, [r3, #269]
  5d8584:	e5900004 	ldr	r0, [r0, #4]
  5d8588:	ebfac2dc 	bl	489100 <_ZNK7EnvZone12getLightZoneEb>
  5d858c:	e5840174 	str	r0, [r4, #372]
  5d8590:	e8bd8010 	pop	{r4, pc}
  5d8594:	008ae924 	.word	0x008ae924
