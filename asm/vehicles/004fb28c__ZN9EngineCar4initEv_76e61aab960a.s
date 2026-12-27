/* _ZN9EngineCar4initEv
 * EngineCar::init()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1490
 * Address: 0x004fb28c  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:EngineCar
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 1490
 * Status: analysis listing
 */

004fb28c <_ZN9EngineCar4initEv>:
  4fb28c:	e92d4010 	push	{r4, lr}
  4fb290:	e1a04000 	mov	r4, r0
  4fb294:	ebfffc16 	bl	4fa2f4 <_ZN8TrainCar4initEv>
  4fb298:	e5943158 	ldr	r3, [r4, #344]
  4fb29c:	e3530000 	cmp	r3, #0	; 0x0
  4fb2a0:	08bd8010 	popeq	{r4, pc}
  4fb2a4:	e3a03001 	mov	r3, #1	; 0x1
  4fb2a8:	e1a00004 	mov	r0, r4
  4fb2ac:	e5c4315c 	strb	r3, [r4, #348]
  4fb2b0:	e3003bb8 	movw	r3, #3000	; 0xbb8
  4fb2b4:	e5843160 	str	r3, [r4, #352]
  4fb2b8:	e8bd4010 	pop	{r4, lr}
  4fb2bc:	ea00024a 	b	4fbbec <_ZN9EngineCar13resetPositionEv>
