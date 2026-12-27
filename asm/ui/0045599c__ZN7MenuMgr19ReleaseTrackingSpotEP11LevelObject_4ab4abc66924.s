/* _ZN7MenuMgr19ReleaseTrackingSpotEP11LevelObject
 * MenuMgr::ReleaseTrackingSpot(LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13835
 * Address: 0x0045599c  Size: 0x50
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuMgr
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 13835
 * Status: analysis listing
 */

0045599c <_ZN7MenuMgr19ReleaseTrackingSpotEP11LevelObject>:
  45599c:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  4559a0:	e1a05000 	mov	r5, r0
  4559a4:	e1a06001 	mov	r6, r1
  4559a8:	e5b570fc 	ldr	r7, [r5, #252]!
  4559ac:	e1570005 	cmp	r7, r5
  4559b0:	08bd81f0 	popeq	{r4, r5, r6, r7, r8, pc}
  4559b4:	e5973008 	ldr	r3, [r7, #8]
  4559b8:	e5974000 	ldr	r4, [r7]
  4559bc:	e1560003 	cmp	r6, r3
  4559c0:	0a000003 	beq	4559d4 <_ZN7MenuMgr19ReleaseTrackingSpotEP11LevelObject+0x38>
  4559c4:	e1550004 	cmp	r5, r4
  4559c8:	e1a07004 	mov	r7, r4
  4559cc:	1afffff8 	bne	4559b4 <_ZN7MenuMgr19ReleaseTrackingSpotEP11LevelObject+0x18>
  4559d0:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  4559d4:	e1a00007 	mov	r0, r7
  4559d8:	eb1f9696 	bl	c3b438 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32fc>
  4559dc:	e1a00007 	mov	r0, r7
  4559e0:	e3a01000 	mov	r1, #0	; 0x0
  4559e4:	ebfcda65 	bl	38c380 <_Z10CustomFreePvi>
  4559e8:	eafffff5 	b	4559c4 <_ZN7MenuMgr19ReleaseTrackingSpotEP11LevelObject+0x28>
