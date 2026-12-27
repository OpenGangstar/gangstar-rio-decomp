/* _ZN9GS3DStuff7onEventEPK6IEventPK12EventManager
 * GS3DStuff::onEvent(IEvent const*, EventManager const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12325
 * Address: 0x003ab018  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GS3DStuff; source candidate from embedded path
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Alias symbol indices: 12325
 * Status: analysis listing
 */

003ab018 <_ZN9GS3DStuff7onEventEPK6IEventPK12EventManager>:
  3ab018:	e92d4010 	push	{r4, lr}
  3ab01c:	e1a00001 	mov	r0, r1
  3ab020:	e5913000 	ldr	r3, [r1]
  3ab024:	e1a04001 	mov	r4, r1
  3ab028:	e1a0e00f 	mov	lr, pc
  3ab02c:	e593f008 	ldr	pc, [r3, #8]
  3ab030:	e1a01000 	mov	r1, r0
  3ab034:	e59f002c 	ldr	r0, [pc, #44]	; 3ab068 <_ZN9GS3DStuff7onEventEPK6IEventPK12EventManager+0x50>
  3ab038:	e08f0000 	add	r0, pc, r0
  3ab03c:	eb1567b1 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  3ab040:	e1a00004 	mov	r0, r4
  3ab044:	e5943000 	ldr	r3, [r4]
  3ab048:	e1a0e00f 	mov	lr, pc
  3ab04c:	e593f008 	ldr	pc, [r3, #8]
  3ab050:	e3500004 	cmp	r0, #4	; 0x4
  3ab054:	18bd8010 	popne	{r4, pc}
  3ab058:	e59f000c 	ldr	r0, [pc, #12]	; 3ab06c <_ZN9GS3DStuff7onEventEPK6IEventPK12EventManager+0x54>
  3ab05c:	e08f0000 	add	r0, pc, r0
  3ab060:	e8bd4010 	pop	{r4, lr}
  3ab064:	ea1567a7 	b	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  3ab068:	0098264c 	.word	0x0098264c
  3ab06c:	00981c48 	.word	0x00981c48
