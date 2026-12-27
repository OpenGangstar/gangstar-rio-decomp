/* _ZN12GSDisclaimer4ctorEPK12StateMachine
 * GSDisclaimer::ctor(StateMachine const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9530
 * Address: 0x003bf8ec  Size: 0x90
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:GSDisclaimer
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 9530
 * Status: analysis listing
 */

003bf8ec <_ZN12GSDisclaimer4ctorEPK12StateMachine>:
  3bf8ec:	e92d4070 	push	{r4, r5, r6, lr}
  3bf8f0:	ebff4445 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3bf8f4:	e5903004 	ldr	r3, [r0, #4]
  3bf8f8:	e1a04000 	mov	r4, r0
  3bf8fc:	e3530000 	cmp	r3, #0	; 0x0
  3bf900:	0a000011 	beq	3bf94c <_ZN12GSDisclaimer4ctorEPK12StateMachine+0x60>
  3bf904:	ebff4440 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3bf908:	e590300c 	ldr	r3, [r0, #12]
  3bf90c:	e1a04000 	mov	r4, r0
  3bf910:	e3530000 	cmp	r3, #0	; 0x0
  3bf914:	0a000002 	beq	3bf924 <_ZN12GSDisclaimer4ctorEPK12StateMachine+0x38>
  3bf918:	ebff2c76 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  3bf91c:	e8bd4070 	pop	{r4, r5, r6, lr}
  3bf920:	ea019396 	b	424780 <_ZN11CHudManager16deactivateScreenEv>
  3bf924:	e59f1048 	ldr	r1, [pc, #72]	; 3bf974 <_ZN12GSDisclaimer4ctorEPK12StateMachine+0x88>
  3bf928:	e30023fe 	movw	r2, #1022	; 0x3fe
  3bf92c:	e3a03001 	mov	r3, #1	; 0x1
  3bf930:	e3a0000c 	mov	r0, #12	; 0xc
  3bf934:	e08f1001 	add	r1, pc, r1
  3bf938:	ebff325b 	bl	38c2ac <_Z11CustomAllocjPKcii>
  3bf93c:	e1a05000 	mov	r5, r0
  3bf940:	eb07ffe4 	bl	5bf8d8 <_ZN14UnderlayLayoutC1Ev>
  3bf944:	e584500c 	str	r5, [r4, #12]
  3bf948:	eafffff2 	b	3bf918 <_ZN12GSDisclaimer4ctorEPK12StateMachine+0x2c>
  3bf94c:	e59f1024 	ldr	r1, [pc, #36]	; 3bf978 <_ZN12GSDisclaimer4ctorEPK12StateMachine+0x8c>
  3bf950:	e3a02e41 	mov	r2, #1040	; 0x410
  3bf954:	e3a03001 	mov	r3, #1	; 0x1
  3bf958:	e3a0002c 	mov	r0, #44	; 0x2c
  3bf95c:	e08f1001 	add	r1, pc, r1
  3bf960:	ebff3251 	bl	38c2ac <_Z11CustomAllocjPKcii>
  3bf964:	e1a05000 	mov	r5, r0
  3bf968:	eb07f1cb 	bl	5bc09c <_ZN16InGameTextLayoutC1Ev>
  3bf96c:	e5845004 	str	r5, [r4, #4]
  3bf970:	eaffffe3 	b	3bf904 <_ZN12GSDisclaimer4ctorEPK12StateMachine+0x18>
  3bf974:	0096da0c 	.word	0x0096da0c
  3bf978:	0096d9e4 	.word	0x0096d9e4
