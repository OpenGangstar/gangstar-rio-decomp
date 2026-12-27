/* _ZN7Vehicle13DoorsAndSeats11getInstanceEv
 * Vehicle::DoorsAndSeats::getInstance()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24716
 * Address: 0x00619638  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 24716
 * Status: analysis listing
 */

00619638 <_ZN7Vehicle13DoorsAndSeats11getInstanceEv>:
  619638:	e59f3044 	ldr	r3, [pc, #68]	; 619684 <_ZN7Vehicle13DoorsAndSeats11getInstanceEv+0x4c>
  61963c:	e92d4070 	push	{r4, r5, r6, lr}
  619640:	e79f4003 	ldr	r4, [pc, r3]
  619644:	e5945000 	ldr	r5, [r4]
  619648:	e3550000 	cmp	r5, #0	; 0x0
  61964c:	0a000001 	beq	619658 <_ZN7Vehicle13DoorsAndSeats11getInstanceEv+0x20>
  619650:	e1a00005 	mov	r0, r5
  619654:	e8bd8070 	pop	{r4, r5, r6, pc}
  619658:	e59f1028 	ldr	r1, [pc, #40]	; 619688 <_ZN7Vehicle13DoorsAndSeats11getInstanceEv+0x50>
  61965c:	e300213d 	movw	r2, #317	; 0x13d
  619660:	e3a03001 	mov	r3, #1	; 0x1
  619664:	e3a00008 	mov	r0, #8	; 0x8
  619668:	e08f1001 	add	r1, pc, r1
  61966c:	ebf5cb0e 	bl	38c2ac <_Z11CustomAllocjPKcii>
  619670:	e1a05000 	mov	r5, r0
  619674:	ebfffe1a 	bl	618ee4 <_ZN7Vehicle13DoorsAndSeatsC1Ev>
  619678:	e5845000 	str	r5, [r4]
  61967c:	e1a00005 	mov	r0, r5
  619680:	e8bd8070 	pop	{r4, r5, r6, pc}
  619684:	0086e658 	.word	0x0086e658
  619688:	0073bbe0 	.word	0x0073bbe0
