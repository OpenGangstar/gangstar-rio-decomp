/* _ZN7Mission15clearConditionsEv
 * Mission::clearConditions()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33059
 * Address: 0x005cc540  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:Mission; source candidate from embedded path
 * Source file candidate: Mission.cpp
 * Section: .text
 * Alias symbol indices: 33059
 * Status: analysis listing
 */

005cc540 <_ZN7Mission15clearConditionsEv>:
  5cc540:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  5cc544:	e59030a4 	ldr	r3, [r0, #164]
  5cc548:	e1a06000 	mov	r6, r0
  5cc54c:	e3530000 	cmp	r3, #0	; 0x0
  5cc550:	da00000d 	ble	5cc58c <_ZN7Mission15clearConditionsEv+0x4c>
  5cc554:	e3a04000 	mov	r4, #0	; 0x0
  5cc558:	e2805084 	add	r5, r0, #132	; 0x84
  5cc55c:	e1a07004 	mov	r7, r4
  5cc560:	e4953004 	ldr	r3, [r5], #4
  5cc564:	e2844001 	add	r4, r4, #1	; 0x1
  5cc568:	e2530000 	subs	r0, r3, #0	; 0x0
  5cc56c:	0a000002 	beq	5cc57c <_ZN7Mission15clearConditionsEv+0x3c>
  5cc570:	e5933000 	ldr	r3, [r3]
  5cc574:	e1a0e00f 	mov	lr, pc
  5cc578:	e593f004 	ldr	pc, [r3, #4]
  5cc57c:	e5057004 	str	r7, [r5, #-4]
  5cc580:	e59630a4 	ldr	r3, [r6, #164]
  5cc584:	e1530004 	cmp	r3, r4
  5cc588:	cafffff4 	bgt	5cc560 <_ZN7Mission15clearConditionsEv+0x20>
  5cc58c:	e3a03000 	mov	r3, #0	; 0x0
  5cc590:	e58630a4 	str	r3, [r6, #164]
  5cc594:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
