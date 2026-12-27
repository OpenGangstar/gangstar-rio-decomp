/* _ZN7Vehicle8playHornEv
 * Vehicle::playHorn()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24023
 * Address: 0x0062a79c  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 24023
 * Status: analysis listing
 */

0062a79c <_ZN7Vehicle8playHornEv>:
  62a79c:	e92d4010 	push	{r4, lr}
  62a7a0:	e59037d0 	ldr	r3, [r0, #2000]
  62a7a4:	e1a04000 	mov	r4, r0
  62a7a8:	e3a01000 	mov	r1, #0	; 0x0
  62a7ac:	e3530000 	cmp	r3, #0	; 0x0
  62a7b0:	d3a03000 	movle	r3, #0	; 0x0
  62a7b4:	c59037dc 	ldrgt	r3, [r0, #2012]
  62a7b8:	c5933000 	ldrgt	r3, [r3]
  62a7bc:	e1a00003 	mov	r0, r3
  62a7c0:	e5933000 	ldr	r3, [r3]
  62a7c4:	e1a0e00f 	mov	lr, pc
  62a7c8:	e593f0d8 	ldr	pc, [r3, #216]
  62a7cc:	e3a03001 	mov	r3, #1	; 0x1
  62a7d0:	e5c43110 	strb	r3, [r4, #272]
  62a7d4:	e8bd8010 	pop	{r4, pc}
