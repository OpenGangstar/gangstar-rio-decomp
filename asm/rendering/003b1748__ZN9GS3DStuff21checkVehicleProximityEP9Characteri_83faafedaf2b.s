/* _ZN9GS3DStuff21checkVehicleProximityEP9Characteri
 * GS3DStuff::checkVehicleProximity(Character*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23782
 * Address: 0x003b1748  Size: 0x1cc
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GS3DStuff; source candidate from embedded path
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Alias symbol indices: 23782
 * Status: analysis listing
 */

003b1748 <_ZN9GS3DStuff21checkVehicleProximityEP9Characteri>:
  3b1748:	e59f31c0 	ldr	r3, [pc, #448]	; 3b1910 <_ZN9GS3DStuff21checkVehicleProximityEP9Characteri+0x1c8>
  3b174c:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  3b1750:	e79f6003 	ldr	r6, [pc, r3]
  3b1754:	e3074abc 	movw	r4, #31420	; 0x7abc
  3b1758:	e1a05000 	mov	r5, r0
  3b175c:	e5963000 	ldr	r3, [r6]
  3b1760:	e3404001 	movt	r4, #1	; 0x1
  3b1764:	e24dd028 	sub	sp, sp, #40	; 0x28
  3b1768:	e1a07001 	mov	r7, r1
  3b176c:	e7933004 	ldr	r3, [r3, r4]
  3b1770:	e593301c 	ldr	r3, [r3, #28]
  3b1774:	e1a00003 	mov	r0, r3
  3b1778:	e5933000 	ldr	r3, [r3]
  3b177c:	e1a0e00f 	mov	lr, pc
  3b1780:	e593f010 	ldr	pc, [r3, #16]
  3b1784:	e5953910 	ldr	r3, [r5, #2320]
  3b1788:	e28330fa 	add	r3, r3, #250	; 0xfa
  3b178c:	e1530000 	cmp	r3, r0
  3b1790:	83a00000 	movhi	r0, #0	; 0x0
  3b1794:	9a000001 	bls	3b17a0 <_ZN9GS3DStuff21checkVehicleProximityEP9Characteri+0x58>
  3b1798:	e28dd028 	add	sp, sp, #40	; 0x28
  3b179c:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  3b17a0:	e5963000 	ldr	r3, [r6]
  3b17a4:	e7933004 	ldr	r3, [r3, r4]
  3b17a8:	e593301c 	ldr	r3, [r3, #28]
  3b17ac:	e1a00003 	mov	r0, r3
  3b17b0:	e5933000 	ldr	r3, [r3]
  3b17b4:	e1a0e00f 	mov	lr, pc
  3b17b8:	e593f010 	ldr	pc, [r3, #16]
  3b17bc:	e5953884 	ldr	r3, [r5, #2180]
  3b17c0:	e3530000 	cmp	r3, #0	; 0x0
  3b17c4:	e5850910 	str	r0, [r5, #2320]
  3b17c8:	0a000007 	beq	3b17ec <_ZN9GS3DStuff21checkVehicleProximityEP9Characteri+0xa4>
  3b17cc:	e30038b8 	movw	r3, #2232	; 0x8b8
  3b17d0:	e3a00c01 	mov	r0, #256	; 0x100
  3b17d4:	e3a01000 	mov	r1, #0	; 0x0
  3b17d8:	e18580d3 	ldrd	r8, [r5, r3]
  3b17dc:	e0082000 	and	r2, r8, r0
  3b17e0:	e0093001 	and	r3, r9, r1
  3b17e4:	e3520c01 	cmp	r2, #256	; 0x100
  3b17e8:	0a00003e 	beq	3b18e8 <_ZN9GS3DStuff21checkVehicleProximityEP9Characteri+0x1a0>
  3b17ec:	e5d53623 	ldrb	r3, [r5, #1571]
  3b17f0:	e3530000 	cmp	r3, #0	; 0x0
  3b17f4:	1a000038 	bne	3b18dc <_ZN9GS3DStuff21checkVehicleProximityEP9Characteri+0x194>
  3b17f8:	e5d53624 	ldrb	r3, [r5, #1572]
  3b17fc:	e3530000 	cmp	r3, #0	; 0x0
  3b1800:	1a000035 	bne	3b18dc <_ZN9GS3DStuff21checkVehicleProximityEP9Characteri+0x194>
  3b1804:	e1a00005 	mov	r0, r5
  3b1808:	e28d1024 	add	r1, sp, #36	; 0x24
  3b180c:	ebffff8a 	bl	3b163c <_ZN9GS3DStuff17getClosestVehicleEP11LevelObjectRf>
  3b1810:	e2504000 	subs	r4, r0, #0	; 0x0
  3b1814:	0a000030 	beq	3b18dc <_ZN9GS3DStuff21checkVehicleProximityEP9Characteri+0x194>
  3b1818:	eb00687f 	bl	3cba1c <_ZNK11LevelObject7isActorEv>
  3b181c:	e3500000 	cmp	r0, #0	; 0x0
  3b1820:	0a000003 	beq	3b1834 <_ZN9GS3DStuff21checkVehicleProximityEP9Characteri+0xec>
  3b1824:	e1a00005 	mov	r0, r5
  3b1828:	eb06e535 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  3b182c:	e3500000 	cmp	r0, #0	; 0x0
  3b1830:	0a000029 	beq	3b18dc <_ZN9GS3DStuff21checkVehicleProximityEP9Characteri+0x194>
  3b1834:	e1a00004 	mov	r0, r4
  3b1838:	e1a01005 	mov	r1, r5
  3b183c:	eb09e562 	bl	62adcc <_ZN7Vehicle12canBeEnteredEP9Character>
  3b1840:	e3500000 	cmp	r0, #0	; 0x0
  3b1844:	0a000024 	beq	3b18dc <_ZN9GS3DStuff21checkVehicleProximityEP9Characteri+0x194>
  3b1848:	e3770002 	cmn	r7, #2	; 0x2
  3b184c:	0a000028 	beq	3b18f4 <_ZN9GS3DStuff21checkVehicleProximityEP9Characteri+0x1ac>
  3b1850:	e28d8018 	add	r8, sp, #24	; 0x18
  3b1854:	e1a01005 	mov	r1, r5
  3b1858:	e1a00008 	mov	r0, r8
  3b185c:	e28da00c 	add	sl, sp, #12	; 0xc
  3b1860:	e5953000 	ldr	r3, [r5]
  3b1864:	e1a0600d 	mov	r6, sp
  3b1868:	e1a0e00f 	mov	lr, pc
  3b186c:	e593f06c 	ldr	pc, [r3, #108]
  3b1870:	e5953000 	ldr	r3, [r5]
  3b1874:	e1a0000a 	mov	r0, sl
  3b1878:	e1a01005 	mov	r1, r5
  3b187c:	e1a0e00f 	mov	lr, pc
  3b1880:	e593f06c 	ldr	pc, [r3, #108]
  3b1884:	e1a0100a 	mov	r1, sl
  3b1888:	e1a00004 	mov	r0, r4
  3b188c:	eb09dcf6 	bl	628c6c <_ZN7Vehicle19getNearestDoorDummyEN6glitch4core8vector3dIfEE>
  3b1890:	e1a01000 	mov	r1, r0
  3b1894:	e1a0000d 	mov	r0, sp
  3b1898:	eb0b9c10 	bl	6988e0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  3b189c:	e1a00008 	mov	r0, r8
  3b18a0:	e1a0100d 	mov	r1, sp
  3b18a4:	eb010d49 	bl	3f4dd0 <_ZNK6glitch4core8vector3dIfE17getDistanceFromSQERKS2_>
  3b18a8:	e3770001 	cmn	r7, #1	; 0x1
  3b18ac:	1e067a90 	fmsrne	s13, r7
  3b18b0:	e58d0024 	str	r0, [sp, #36]
  3b18b4:	1eb87ae6 	fsitosne	s14, s13
  3b18b8:	059435f0 	ldreq	r3, [r4, #1520]
  3b18bc:	0e073a10 	fmsreq	s14, r3
  3b18c0:	ee070a90 	fmsr	s15, r0
  3b18c4:	0eb87ac7 	fsitoseq	s14, s14
  3b18c8:	eeb47ae7 	fcmpes	s14, s15
  3b18cc:	eef1fa10 	fmstat
  3b18d0:	a5854770 	strge	r4, [r5, #1904]
  3b18d4:	a3a00001 	movge	r0, #1	; 0x1
  3b18d8:	aaffffae 	bge	3b1798 <_ZN9GS3DStuff21checkVehicleProximityEP9Characteri+0x50>
  3b18dc:	e3a00000 	mov	r0, #0	; 0x0
  3b18e0:	e5850770 	str	r0, [r5, #1904]
  3b18e4:	eaffffab 	b	3b1798 <_ZN9GS3DStuff21checkVehicleProximityEP9Characteri+0x50>
  3b18e8:	e3530000 	cmp	r3, #0	; 0x0
  3b18ec:	1affffbe 	bne	3b17ec <_ZN9GS3DStuff21checkVehicleProximityEP9Characteri+0xa4>
  3b18f0:	eafffff9 	b	3b18dc <_ZN9GS3DStuff21checkVehicleProximityEP9Characteri+0x194>
  3b18f4:	e1a00005 	mov	r0, r5
  3b18f8:	e1a01004 	mov	r1, r4
  3b18fc:	eb073408 	bl	57e924 <_ZN9Character12canSeeTargetEP11LevelObject>
  3b1900:	e3500000 	cmp	r0, #0	; 0x0
  3b1904:	e3a00001 	mov	r0, #1	; 0x1
  3b1908:	15854770 	strne	r4, [r5, #1904]
  3b190c:	eaffffa1 	b	3b1798 <_ZN9GS3DStuff21checkVehicleProximityEP9Characteri+0x50>
  3b1910:	00ad8534 	.word	0x00ad8534
