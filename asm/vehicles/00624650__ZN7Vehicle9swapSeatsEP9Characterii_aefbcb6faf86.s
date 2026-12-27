/* _ZN7Vehicle9swapSeatsEP9Characterii
 * Vehicle::swapSeats(Character*, int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26090
 * Address: 0x00624650  Size: 0x178
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 26090
 * Status: analysis listing
 */

00624650 <_ZN7Vehicle9swapSeatsEP9Characterii>:
  624650:	e92d4f70 	push	{r4, r5, r6, r8, r9, sl, fp, lr}
  624654:	e2514000 	subs	r4, r1, #0	; 0x0
  624658:	e1a05000 	mov	r5, r0
  62465c:	e1a06003 	mov	r6, r3
  624660:	08bd8f70 	popeq	{r4, r5, r6, r8, r9, sl, fp, pc}
  624664:	e3520000 	cmp	r2, #0	; 0x0
  624668:	0a000039 	beq	624754 <_ZN7Vehicle9swapSeatsEP9Characterii+0x104>
  62466c:	e5846708 	str	r6, [r4, #1800]
  624670:	e1a00004 	mov	r0, r4
  624674:	ebfd7553 	bl	581bc8 <_ZN9Character9setInSeatEv>
  624678:	e3560000 	cmp	r6, #0	; 0x0
  62467c:	0a000016 	beq	6246dc <_ZN7Vehicle9swapSeatsEP9Characterii+0x8c>
  624680:	e1a00004 	mov	r0, r4
  624684:	ebfd199e 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  624688:	e3500000 	cmp	r0, #0	; 0x0
  62468c:	1a000009 	bne	6246b8 <_ZN7Vehicle9swapSeatsEP9Characterii+0x68>
  624690:	e5943000 	ldr	r3, [r4]
  624694:	e1a00004 	mov	r0, r4
  624698:	e1a0e00f 	mov	lr, pc
  62469c:	e593f164 	ldr	pc, [r3, #356]
  6246a0:	e3a02001 	mov	r2, #1	; 0x1
  6246a4:	e1a03002 	mov	r3, r2
  6246a8:	e1a01000 	mov	r1, r0
  6246ac:	e1a00004 	mov	r0, r4
  6246b0:	e8bd4f70 	pop	{r4, r5, r6, r8, r9, sl, fp, lr}
  6246b4:	eafd513b 	b	578ba8 <_ZN9Character11equipWeaponEP6Weaponbb>
  6246b8:	e5943000 	ldr	r3, [r4]
  6246bc:	e1a00004 	mov	r0, r4
  6246c0:	e1a0e00f 	mov	lr, pc
  6246c4:	e593f164 	ldr	pc, [r3, #356]
  6246c8:	ebf89593 	bl	449d1c <_ZNK6Weapon13getWeaponTypeEv>
  6246cc:	e1a01000 	mov	r1, r0
  6246d0:	e1a00004 	mov	r0, r4
  6246d4:	e8bd4f70 	pop	{r4, r5, r6, r8, r9, sl, fp, lr}
  6246d8:	eafa3f21 	b	4b4364 <_ZN6Player13setNextWeaponEi>
  6246dc:	e1a00004 	mov	r0, r4
  6246e0:	ebfd1987 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  6246e4:	e3500000 	cmp	r0, #0	; 0x0
  6246e8:	0affffe4 	beq	624680 <_ZN7Vehicle9swapSeatsEP9Characterii+0x30>
  6246ec:	e5952518 	ldr	r2, [r5, #1304]
  6246f0:	e1a00005 	mov	r0, r5
  6246f4:	e5953000 	ldr	r3, [r5]
  6246f8:	e3c22202 	bic	r2, r2, #536870912	; 0x20000000
  6246fc:	e5852518 	str	r2, [r5, #1304]
  624700:	e1a0e00f 	mov	lr, pc
  624704:	e593f1c0 	ldr	pc, [r3, #448]
  624708:	e1a02006 	mov	r2, r6
  62470c:	e1a01000 	mov	r1, r0
  624710:	e1a00005 	mov	r0, r5
  624714:	eb0022c0 	bl	62d21c <_ZN7Vehicle14setTargetSpeedEfb>
  624718:	e1a00005 	mov	r0, r5
  62471c:	e5953000 	ldr	r3, [r5]
  624720:	e1a0e00f 	mov	lr, pc
  624724:	e593f118 	ldr	pc, [r3, #280]
  624728:	e59f3090 	ldr	r3, [pc, #144]	; 6247c0 <_ZN7Vehicle9swapSeatsEP9Characterii+0x170>
  62472c:	e79f3003 	ldr	r3, [pc, r3]
  624730:	e5c36000 	strb	r6, [r3]
  624734:	ebfb739a 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  624738:	e1a01005 	mov	r1, r5
  62473c:	e590301c 	ldr	r3, [r0, #28]
  624740:	e1a00003 	mov	r0, r3
  624744:	e5933000 	ldr	r3, [r3]
  624748:	e1a0e00f 	mov	lr, pc
  62474c:	e593f03c 	ldr	pc, [r3, #60]
  624750:	eaffffca 	b	624680 <_ZN7Vehicle9swapSeatsEP9Characterii+0x30>
  624754:	e30038b8 	movw	r3, #2232	; 0x8b8
  624758:	e3e0a502 	mvn	sl, #8388608	; 0x800000
  62475c:	e3e0b000 	mvn	fp, #0	; 0x0
  624760:	e1a00004 	mov	r0, r4
  624764:	e18480d3 	ldrd	r8, [r4, r3]
  624768:	e008800a 	and	r8, r8, sl
  62476c:	e009900b 	and	r9, r9, fp
  624770:	e18480f3 	strd	r8, [r4, r3]
  624774:	ebfd1962 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  624778:	e3500000 	cmp	r0, #0	; 0x0
  62477c:	0affffba 	beq	62466c <_ZN7Vehicle9swapSeatsEP9Characterii+0x1c>
  624780:	e1a00005 	mov	r0, r5
  624784:	e5953000 	ldr	r3, [r5]
  624788:	e1a0e00f 	mov	lr, pc
  62478c:	e593f11c 	ldr	pc, [r3, #284]
  624790:	e59f302c 	ldr	r3, [pc, #44]	; 6247c4 <_ZN7Vehicle9swapSeatsEP9Characterii+0x174>
  624794:	e3a02001 	mov	r2, #1	; 0x1
  624798:	e79f3003 	ldr	r3, [pc, r3]
  62479c:	e5c32000 	strb	r2, [r3]
  6247a0:	ebfb737f 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  6247a4:	e1a01004 	mov	r1, r4
  6247a8:	e590301c 	ldr	r3, [r0, #28]
  6247ac:	e1a00003 	mov	r0, r3
  6247b0:	e5933000 	ldr	r3, [r3]
  6247b4:	e1a0e00f 	mov	lr, pc
  6247b8:	e593f03c 	ldr	pc, [r3, #60]
  6247bc:	eaffffaa 	b	62466c <_ZN7Vehicle9swapSeatsEP9Characterii+0x1c>
  6247c0:	0086506c 	.word	0x0086506c
  6247c4:	00865000 	.word	0x00865000
