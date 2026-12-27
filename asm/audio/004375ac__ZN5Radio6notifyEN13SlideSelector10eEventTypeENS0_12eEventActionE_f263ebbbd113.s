/* _ZN5Radio6notifyEN13SlideSelector10eEventTypeENS0_12eEventActionE
 * Radio::notify(SlideSelector::eEventType, SlideSelector::eEventAction)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7929
 * Address: 0x004375ac  Size: 0x98
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:Radio
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 7929
 * Status: analysis listing
 */

004375ac <_ZN5Radio6notifyEN13SlideSelector10eEventTypeENS0_12eEventActionE>:
  4375ac:	e3510002 	cmp	r1, #2	; 0x2
  4375b0:	e92d4030 	push	{r4, r5, lr}
  4375b4:	e1a04000 	mov	r4, r0
  4375b8:	e24dd00c 	sub	sp, sp, #12	; 0xc
  4375bc:	0a000001 	beq	4375c8 <_ZN5Radio6notifyEN13SlideSelector10eEventTypeENS0_12eEventActionE+0x1c>
  4375c0:	e28dd00c 	add	sp, sp, #12	; 0xc
  4375c4:	e8bd8030 	pop	{r4, r5, pc}
  4375c8:	e3520001 	cmp	r2, #1	; 0x1
  4375cc:	0a00000f 	beq	437610 <_ZN5Radio6notifyEN13SlideSelector10eEventTypeENS0_12eEventActionE+0x64>
  4375d0:	e3520002 	cmp	r2, #2	; 0x2
  4375d4:	0a000001 	beq	4375e0 <_ZN5Radio6notifyEN13SlideSelector10eEventTypeENS0_12eEventActionE+0x34>
  4375d8:	e3520000 	cmp	r2, #0	; 0x0
  4375dc:	1afffff7 	bne	4375c0 <_ZN5Radio6notifyEN13SlideSelector10eEventTypeENS0_12eEventActionE+0x14>
  4375e0:	ebfd65d2 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  4375e4:	e594106c 	ldr	r1, [r4, #108]
  4375e8:	e1a05000 	mov	r5, r0
  4375ec:	e1a00004 	mov	r0, r4
  4375f0:	eb00006f 	bl	4377b4 <_ZNK5Radio23translateFrameToStationEi>
  4375f4:	e3a02001 	mov	r2, #1	; 0x1
  4375f8:	e1a01000 	mov	r1, r0
  4375fc:	e1a00005 	mov	r0, r5
  437600:	eb04303e 	bl	543700 <_ZN12SoundManager18changeRadioStationEib>
  437604:	e594306c 	ldr	r3, [r4, #108]
  437608:	e5843068 	str	r3, [r4, #104]
  43760c:	eaffffeb 	b	4375c0 <_ZN5Radio6notifyEN13SlideSelector10eEventTypeENS0_12eEventActionE+0x14>
  437610:	e58d2004 	str	r2, [sp, #4]
  437614:	ebfd65c5 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  437618:	e594106c 	ldr	r1, [r4, #108]
  43761c:	e1a05000 	mov	r5, r0
  437620:	e1a00004 	mov	r0, r4
  437624:	eb000062 	bl	4377b4 <_ZNK5Radio23translateFrameToStationEi>
  437628:	e59d2004 	ldr	r2, [sp, #4]
  43762c:	e1a01000 	mov	r1, r0
  437630:	e1a00005 	mov	r0, r5
  437634:	eb043031 	bl	543700 <_ZN12SoundManager18changeRadioStationEib>
  437638:	e594306c 	ldr	r3, [r4, #108]
  43763c:	e5843068 	str	r3, [r4, #104]
  437640:	eaffffde 	b	4375c0 <_ZN5Radio6notifyEN13SlideSelector10eEventTypeENS0_12eEventActionE+0x14>
