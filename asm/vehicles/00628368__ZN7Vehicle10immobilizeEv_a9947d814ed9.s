/* _ZN7Vehicle10immobilizeEv
 * Vehicle::immobilize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20618
 * Address: 0x00628368  Size: 0x60
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 20618
 * Status: analysis listing
 */

00628368 <_ZN7Vehicle10immobilizeEv>:
  628368:	e92d4010 	push	{r4, lr}
  62836c:	e5d036d0 	ldrb	r3, [r0, #1744]
  628370:	e1a04000 	mov	r4, r0
  628374:	e3530000 	cmp	r3, #0	; 0x0
  628378:	18bd8010 	popne	{r4, pc}
  62837c:	ebf5a227 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  628380:	ebfcb95c 	bl	5568f8 <_ZNK13ScriptManager26areBlockingCommandsSkippedEv>
  628384:	e3500000 	cmp	r0, #0	; 0x0
  628388:	0a000004 	beq	6283a0 <_ZN7Vehicle10immobilizeEv+0x38>
  62838c:	e1a00004 	mov	r0, r4
  628390:	e5943000 	ldr	r3, [r4]
  628394:	e1a0e00f 	mov	lr, pc
  628398:	e593f0c4 	ldr	pc, [r3, #196]
  62839c:	e8bd8010 	pop	{r4, pc}
  6283a0:	e5940184 	ldr	r0, [r4, #388]
  6283a4:	e3a01001 	mov	r1, #1	; 0x1
  6283a8:	eb0d052a 	bl	969858 <_ZN6b2Body7SetTypeE10b2BodyType>
  6283ac:	e3a03001 	mov	r3, #1	; 0x1
  6283b0:	e1a00004 	mov	r0, r4
  6283b4:	e5c436d0 	strb	r3, [r4, #1744]
  6283b8:	e5943000 	ldr	r3, [r4]
  6283bc:	e1a0e00f 	mov	lr, pc
  6283c0:	e593f0c4 	ldr	pc, [r3, #196]
  6283c4:	e8bd8010 	pop	{r4, pc}
