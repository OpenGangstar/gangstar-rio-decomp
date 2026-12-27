/* _ZN16InGameTextLayout23showXtraMissionCompleteEv
 * InGameTextLayout::showXtraMissionComplete()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34368
 * Address: 0x005bc67c  Size: 0x98
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:InGameTextLayout
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 34368
 * Status: analysis listing
 */

005bc67c <_ZN16InGameTextLayout23showXtraMissionCompleteEv>:
  5bc67c:	e92d4010 	push	{r4, lr}
  5bc680:	e5d03010 	ldrb	r3, [r0, #16]
  5bc684:	e59f4080 	ldr	r4, [pc, #128]	; 5bc70c <_ZN16InGameTextLayout23showXtraMissionCompleteEv+0x90>
  5bc688:	e3530000 	cmp	r3, #0	; 0x0
  5bc68c:	e08f4004 	add	r4, pc, r4
  5bc690:	1a000001 	bne	5bc69c <_ZN16InGameTextLayout23showXtraMissionCompleteEv+0x20>
  5bc694:	e3a00000 	mov	r0, #0	; 0x0
  5bc698:	e8bd8010 	pop	{r4, pc}
  5bc69c:	ebf7520e 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  5bc6a0:	e5902010 	ldr	r2, [r0, #16]
  5bc6a4:	e5903014 	ldr	r3, [r0, #20]
  5bc6a8:	e0622003 	rsb	r2, r2, r3
  5bc6ac:	e1b02122 	lsrs	r2, r2, #2
  5bc6b0:	0a000013 	beq	5bc704 <_ZN16InGameTextLayout23showXtraMissionCompleteEv+0x88>
  5bc6b4:	e5133004 	ldr	r3, [r3, #-4]
  5bc6b8:	e3530000 	cmp	r3, #0	; 0x0
  5bc6bc:	0a000010 	beq	5bc704 <_ZN16InGameTextLayout23showXtraMissionCompleteEv+0x88>
  5bc6c0:	e1a00003 	mov	r0, r3
  5bc6c4:	e5933000 	ldr	r3, [r3]
  5bc6c8:	e1a0e00f 	mov	lr, pc
  5bc6cc:	e593f008 	ldr	pc, [r3, #8]
  5bc6d0:	e3500000 	cmp	r0, #0	; 0x0
  5bc6d4:	0a00000a 	beq	5bc704 <_ZN16InGameTextLayout23showXtraMissionCompleteEv+0x88>
  5bc6d8:	e59f2030 	ldr	r2, [pc, #48]	; 5bc710 <_ZN16InGameTextLayout23showXtraMissionCompleteEv+0x94>
  5bc6dc:	e7943002 	ldr	r3, [r4, r2]
  5bc6e0:	e1500003 	cmp	r0, r3
  5bc6e4:	1a000003 	bne	5bc6f8 <_ZN16InGameTextLayout23showXtraMissionCompleteEv+0x7c>
  5bc6e8:	eaffffe9 	b	5bc694 <_ZN16InGameTextLayout23showXtraMissionCompleteEv+0x18>
  5bc6ec:	e7943002 	ldr	r3, [r4, r2]
  5bc6f0:	e1500003 	cmp	r0, r3
  5bc6f4:	0affffe6 	beq	5bc694 <_ZN16InGameTextLayout23showXtraMissionCompleteEv+0x18>
  5bc6f8:	e5900004 	ldr	r0, [r0, #4]
  5bc6fc:	e3500000 	cmp	r0, #0	; 0x0
  5bc700:	1afffff9 	bne	5bc6ec <_ZN16InGameTextLayout23showXtraMissionCompleteEv+0x70>
  5bc704:	e8bd4010 	pop	{r4, lr}
  5bc708:	eaf7f3ab 	b	3b95bc <_ZN9GS3DStuff8isInGameEv>
  5bc70c:	008c8e18 	.word	0x008c8e18
  5bc710:	000007a0 	.word	0x000007a0
