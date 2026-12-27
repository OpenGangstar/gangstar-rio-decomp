/* _ZN9Character8canClimbEf
 * Character::canClimb(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5526
 * Address: 0x0058080c  Size: 0x13c
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 5526
 * Status: analysis listing
 */

0058080c <_ZN9Character8canClimbEf>:
  58080c:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  580810:	ee071a90 	fmsr	s15, r1
  580814:	e5d0397e 	ldrb	r3, [r0, #2430]
  580818:	e1a04000 	mov	r4, r0
  58081c:	e3530000 	cmp	r3, #0	; 0x0
  580820:	1a000003 	bne	580834 <_ZN9Character8canClimbEf+0x28>
  580824:	ed9f7a45 	flds	s14, [pc, #276]
  580828:	eef47ac7 	fcmpes	s15, s14
  58082c:	eef1fa10 	fmstat
  580830:	8a00002e 	bhi	5808f0 <_ZN9Character8canClimbEf+0xe4>
  580834:	e3a05001 	mov	r5, #1	; 0x1
  580838:	e1a00004 	mov	r0, r4
  58083c:	ebffa930 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  580840:	e3500000 	cmp	r0, #0	; 0x0
  580844:	0a000003 	beq	580858 <_ZN9Character8canClimbEf+0x4c>
  580848:	e3550000 	cmp	r5, #0	; 0x0
  58084c:	1a000014 	bne	5808a4 <_ZN9Character8canClimbEf+0x98>
  580850:	e3a00000 	mov	r0, #0	; 0x0
  580854:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  580858:	e59f20e4 	ldr	r2, [pc, #228]	; 580944 <_ZN9Character8canClimbEf+0x138>
  58085c:	e3073abc 	movw	r3, #31420	; 0x7abc
  580860:	e3403001 	movt	r3, #1	; 0x1
  580864:	e79f2002 	ldr	r2, [pc, r2]
  580868:	e5922000 	ldr	r2, [r2]
  58086c:	e7923003 	ldr	r3, [r2, r3]
  580870:	e593301c 	ldr	r3, [r3, #28]
  580874:	e1a00003 	mov	r0, r3
  580878:	e5933000 	ldr	r3, [r3]
  58087c:	e1a0e00f 	mov	lr, pc
  580880:	e593f010 	ldr	pc, [r3, #16]
  580884:	e59439e8 	ldr	r3, [r4, #2536]
  580888:	e2832f7d 	add	r2, r3, #500	; 0x1f4
  58088c:	e1500002 	cmp	r0, r2
  580890:	858409e8 	strhi	r0, [r4, #2536]
  580894:	8affffeb 	bhi	580848 <_ZN9Character8canClimbEf+0x3c>
  580898:	e28330fa 	add	r3, r3, #250	; 0xfa
  58089c:	e1500003 	cmp	r0, r3
  5808a0:	3affffe8 	bcc	580848 <_ZN9Character8canClimbEf+0x3c>
  5808a4:	e5d43623 	ldrb	r3, [r4, #1571]
  5808a8:	e3530000 	cmp	r3, #0	; 0x0
  5808ac:	1affffe7 	bne	580850 <_ZN9Character8canClimbEf+0x44>
  5808b0:	e5d43624 	ldrb	r3, [r4, #1572]
  5808b4:	e3530000 	cmp	r3, #0	; 0x0
  5808b8:	1affffe4 	bne	580850 <_ZN9Character8canClimbEf+0x44>
  5808bc:	e5d4066a 	ldrb	r0, [r4, #1642]
  5808c0:	e3500000 	cmp	r0, #0	; 0x0
  5808c4:	1affffe1 	bne	580850 <_ZN9Character8canClimbEf+0x44>
  5808c8:	e30038b8 	movw	r3, #2232	; 0x8b8
  5808cc:	e3a05000 	mov	r5, #0	; 0x0
  5808d0:	e18460d3 	ldrd	r6, [r4, r3]
  5808d4:	e3a04001 	mov	r4, #1	; 0x1
  5808d8:	e0062004 	and	r2, r6, r4
  5808dc:	e0073005 	and	r3, r7, r5
  5808e0:	e3520001 	cmp	r2, #1	; 0x1
  5808e4:	0a000012 	beq	580934 <_ZN9Character8canClimbEf+0x128>
  5808e8:	e6ef0070 	uxtb	r0, r0
  5808ec:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  5808f0:	ebffa903 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  5808f4:	e3500000 	cmp	r0, #0	; 0x0
  5808f8:	1a000007 	bne	58091c <_ZN9Character8canClimbEf+0x110>
  5808fc:	e30038b8 	movw	r3, #2232	; 0x8b8
  580900:	e3a00601 	mov	r0, #1048576	; 0x100000
  580904:	e3a01000 	mov	r1, #0	; 0x0
  580908:	e18460d3 	ldrd	r6, [r4, r3]
  58090c:	e0062000 	and	r2, r6, r0
  580910:	e0073001 	and	r3, r7, r1
  580914:	e3520601 	cmp	r2, #1048576	; 0x100000
  580918:	0a000001 	beq	580924 <_ZN9Character8canClimbEf+0x118>
  58091c:	e3a05000 	mov	r5, #0	; 0x0
  580920:	eaffffc4 	b	580838 <_ZN9Character8canClimbEf+0x2c>
  580924:	e3530000 	cmp	r3, #0	; 0x0
  580928:	0affffc1 	beq	580834 <_ZN9Character8canClimbEf+0x28>
  58092c:	e3a05000 	mov	r5, #0	; 0x0
  580930:	eaffffc0 	b	580838 <_ZN9Character8canClimbEf+0x2c>
  580934:	e3530000 	cmp	r3, #0	; 0x0
  580938:	01a00002 	moveq	r0, r2
  58093c:	eaffffe9 	b	5808e8 <_ZN9Character8canClimbEf+0xdc>
  580940:	42480000 	.word	0x42480000
  580944:	00909420 	.word	0x00909420
