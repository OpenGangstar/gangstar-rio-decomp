/* _ZN9Character12bumpManeuverEv
 * Character::bumpManeuver()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17513
 * Address: 0x0056a66c  Size: 0x84
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 17513
 * Status: analysis listing
 */

0056a66c <_ZN9Character12bumpManeuverEv>:
  56a66c:	e92d4030 	push	{r4, r5, lr}
  56a670:	e5903960 	ldr	r3, [r0, #2400]
  56a674:	e24dd01c 	sub	sp, sp, #28	; 0x1c
  56a678:	e1a04000 	mov	r4, r0
  56a67c:	e1a00003 	mov	r0, r3
  56a680:	e5933000 	ldr	r3, [r3]
  56a684:	e1a0e00f 	mov	lr, pc
  56a688:	e593f140 	ldr	pc, [r3, #320]
  56a68c:	e2503000 	subs	r3, r0, #0	; 0x0
  56a690:	0a000012 	beq	56a6e0 <_ZN9Character12bumpManeuverEv+0x74>
  56a694:	e594276c 	ldr	r2, [r4, #1900]
  56a698:	e1530002 	cmp	r3, r2
  56a69c:	0a00000f 	beq	56a6e0 <_ZN9Character12bumpManeuverEv+0x74>
  56a6a0:	e28d500c 	add	r5, sp, #12	; 0xc
  56a6a4:	e1a01003 	mov	r1, r3
  56a6a8:	e1a00005 	mov	r0, r5
  56a6ac:	e5933000 	ldr	r3, [r3]
  56a6b0:	e1a0e00f 	mov	lr, pc
  56a6b4:	e593f06c 	ldr	pc, [r3, #108]
  56a6b8:	e1a00004 	mov	r0, r4
  56a6bc:	e1a01005 	mov	r1, r5
  56a6c0:	e3a02064 	mov	r2, #100	; 0x64
  56a6c4:	e3a03001 	mov	r3, #1	; 0x1
  56a6c8:	e3a0c000 	mov	ip, #0	; 0x0
  56a6cc:	e58dc004 	str	ip, [sp, #4]
  56a6d0:	e58dc000 	str	ip, [sp]
  56a6d4:	eb001b06 	bl	5712f4 <_ZN9Character14setDestinationERKN6glitch4core8vector3dIfEEibbb>
  56a6d8:	e28dd01c 	add	sp, sp, #28	; 0x1c
  56a6dc:	e8bd8030 	pop	{r4, r5, pc}
  56a6e0:	e1a00004 	mov	r0, r4
  56a6e4:	e3a01007 	mov	r1, #7	; 0x7
  56a6e8:	eb00a3d8 	bl	593650 <_ZN9Character18setDrivingManeuverENS_19eChaseDrivingActionE>
  56a6ec:	eafffff9 	b	56a6d8 <_ZN9Character12bumpManeuverEv+0x6c>
