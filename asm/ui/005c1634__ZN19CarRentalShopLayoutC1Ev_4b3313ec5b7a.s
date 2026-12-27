/* _ZN19CarRentalShopLayoutC1Ev
 * CarRentalShopLayout::CarRentalShopLayout()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26362
 * Address: 0x005c1634  Size: 0x264
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:CarRentalShopLayout
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 26362
 * Status: analysis listing
 */

005c1634 <_ZN19CarRentalShopLayoutC1Ev>:
  5c1634:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  5c1638:	ed2d8b04 	vstmdb	sp!, {d8-d9}
  5c163c:	e24dd028 	sub	sp, sp, #40	; 0x28
  5c1640:	eddf8a8e 	flds	s17, [pc, #568]
  5c1644:	e1a05000 	mov	r5, r0
  5c1648:	ebf73cef 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5c164c:	eb0010cf 	bl	5c5990 <_ZN7MenuMgr13GetShopsFlashEv>
  5c1650:	e59f4230 	ldr	r4, [pc, #560]	; 5c1888 <_ZN19CarRentalShopLayoutC1Ev+0x254>
  5c1654:	e59f3230 	ldr	r3, [pc, #560]	; 5c188c <_ZN19CarRentalShopLayoutC1Ev+0x258>
  5c1658:	e3a06000 	mov	r6, #0	; 0x0
  5c165c:	e08f4004 	add	r4, pc, r4
  5c1660:	e5c56008 	strb	r6, [r5, #8]
  5c1664:	eeb39a04 	fconsts	s18, #52
  5c1668:	e7943003 	ldr	r3, [r4, r3]
  5c166c:	e2833008 	add	r3, r3, #8	; 0x8
  5c1670:	e5853000 	str	r3, [r5]
  5c1674:	e5850004 	str	r0, [r5, #4]
  5c1678:	ebf73d68 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  5c167c:	e59f120c 	ldr	r1, [pc, #524]	; 5c1890 <_ZN19CarRentalShopLayoutC1Ev+0x25c>
  5c1680:	e1a02006 	mov	r2, r6
  5c1684:	e08f1001 	add	r1, pc, r1
  5c1688:	ebfe5429 	bl	556734 <_ZNK13ScriptManager17getScriptFromNameEPKcN6Script5eTypeE>
  5c168c:	e1a07000 	mov	r7, r0
  5c1690:	ebfb07fd 	bl	48368c <_ZN6Script3runEv>
  5c1694:	e1a01006 	mov	r1, r6
  5c1698:	e1a00007 	mov	r0, r7
  5c169c:	ebfb06e4 	bl	483234 <_ZN6Script6updateEi>
  5c16a0:	ebfcffbf 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  5c16a4:	ebfd0a43 	bl	503fb8 <_ZNK13CameraManager9getCameraEv>
  5c16a8:	e59f21e4 	ldr	r2, [pc, #484]	; 5c1894 <_ZN19CarRentalShopLayoutC1Ev+0x260>
  5c16ac:	e7944002 	ldr	r4, [r4, r2]
  5c16b0:	e5948000 	ldr	r8, [r4]
  5c16b4:	e5982000 	ldr	r2, [r8]
  5c16b8:	e5927154 	ldr	r7, [r2, #340]
  5c16bc:	e5903000 	ldr	r3, [r0]
  5c16c0:	e1a06000 	mov	r6, r0
  5c16c4:	e1a0e00f 	mov	lr, pc
  5c16c8:	e593f150 	ldr	pc, [r3, #336]
  5c16cc:	e1a01000 	mov	r1, r0
  5c16d0:	e1a00008 	mov	r0, r8
  5c16d4:	e12fff37 	blx	r7
  5c16d8:	e5948000 	ldr	r8, [r4]
  5c16dc:	e5963000 	ldr	r3, [r6]
  5c16e0:	e1a00006 	mov	r0, r6
  5c16e4:	e5982000 	ldr	r2, [r8]
  5c16e8:	e5927134 	ldr	r7, [r2, #308]
  5c16ec:	e1a0e00f 	mov	lr, pc
  5c16f0:	e593f120 	ldr	pc, [r3, #288]
  5c16f4:	e1a01000 	mov	r1, r0
  5c16f8:	e1a00008 	mov	r0, r8
  5c16fc:	e12fff37 	blx	r7
  5c1700:	e5948000 	ldr	r8, [r4]
  5c1704:	e5963000 	ldr	r3, [r6]
  5c1708:	e1a00006 	mov	r0, r6
  5c170c:	e5982000 	ldr	r2, [r8]
  5c1710:	e592712c 	ldr	r7, [r2, #300]
  5c1714:	e1a0e00f 	mov	lr, pc
  5c1718:	e593f118 	ldr	pc, [r3, #280]
  5c171c:	e1a01000 	mov	r1, r0
  5c1720:	e1a00008 	mov	r0, r8
  5c1724:	e12fff37 	blx	r7
  5c1728:	e5948000 	ldr	r8, [r4]
  5c172c:	e5963000 	ldr	r3, [r6]
  5c1730:	e1a00006 	mov	r0, r6
  5c1734:	e5982000 	ldr	r2, [r8]
  5c1738:	e5927128 	ldr	r7, [r2, #296]
  5c173c:	e1a0e00f 	mov	lr, pc
  5c1740:	e593f114 	ldr	pc, [r3, #276]
  5c1744:	e1a01000 	mov	r1, r0
  5c1748:	e1a00008 	mov	r0, r8
  5c174c:	e12fff37 	blx	r7
  5c1750:	e5948000 	ldr	r8, [r4]
  5c1754:	e5963000 	ldr	r3, [r6]
  5c1758:	e1a00006 	mov	r0, r6
  5c175c:	e5982000 	ldr	r2, [r8]
  5c1760:	e5927130 	ldr	r7, [r2, #304]
  5c1764:	e1a0e00f 	mov	lr, pc
  5c1768:	e593f11c 	ldr	pc, [r3, #284]
  5c176c:	e1a01000 	mov	r1, r0
  5c1770:	e1a00008 	mov	r0, r8
  5c1774:	e12fff37 	blx	r7
  5c1778:	eef77a00 	fconsts	s15, #112
  5c177c:	e5943000 	ldr	r3, [r4]
  5c1780:	e28d101c 	add	r1, sp, #28	; 0x1c
  5c1784:	e1a00003 	mov	r0, r3
  5c1788:	e5933000 	ldr	r3, [r3]
  5c178c:	e593310c 	ldr	r3, [r3, #268]
  5c1790:	edcd8a07 	fsts	s17, [sp, #28]
  5c1794:	edcd8a08 	fsts	s17, [sp, #32]
  5c1798:	edcd7a09 	fsts	s15, [sp, #36]
  5c179c:	e12fff33 	blx	r3
  5c17a0:	e5963000 	ldr	r3, [r6]
  5c17a4:	e1a00006 	mov	r0, r6
  5c17a8:	e5947000 	ldr	r7, [r4]
  5c17ac:	e1a0e00f 	mov	lr, pc
  5c17b0:	e593f050 	ldr	pc, [r3, #80]
  5c17b4:	e1a01000 	mov	r1, r0
  5c17b8:	e1a00007 	mov	r0, r7
  5c17bc:	eb0358b0 	bl	697a84 <_ZN6glitch5scene10ISceneNode25setAbsoluteTransformationERKNS_4core8CMatrix4IfEE>
  5c17c0:	e5963000 	ldr	r3, [r6]
  5c17c4:	e1a00006 	mov	r0, r6
  5c17c8:	e1a0e00f 	mov	lr, pc
  5c17cc:	e593f11c 	ldr	pc, [r3, #284]
  5c17d0:	eeb77a08 	fconsts	s14, #120
  5c17d4:	e5947000 	ldr	r7, [r4]
  5c17d8:	e5973000 	ldr	r3, [r7]
  5c17dc:	e59360a8 	ldr	r6, [r3, #168]
  5c17e0:	ee070a90 	fmsr	s15, r0
  5c17e4:	ee377ac7 	fsubs	s14, s15, s14
  5c17e8:	eddf7a25 	flds	s15, [pc, #148]
  5c17ec:	ee278a27 	fmuls	s16, s14, s15
  5c17f0:	ebfcff6b 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  5c17f4:	e28d1010 	add	r1, sp, #16	; 0x10
  5c17f8:	ee786a09 	fadds	s13, s16, s18
  5c17fc:	ed906a15 	flds	s12, [r0, #84]
  5c1800:	edd07a16 	flds	s15, [r0, #88]
  5c1804:	ed907a14 	flds	s14, [r0, #80]
  5c1808:	ee388a06 	fadds	s16, s16, s12
  5c180c:	e1a00007 	mov	r0, r7
  5c1810:	ee367a87 	fadds	s14, s13, s14
  5c1814:	ed8d8a05 	fsts	s16, [sp, #20]
  5c1818:	ee777aa8 	fadds	s15, s15, s17
  5c181c:	ed8d7a04 	fsts	s14, [sp, #16]
  5c1820:	edcd7a06 	fsts	s15, [sp, #24]
  5c1824:	e12fff36 	blx	r6
  5c1828:	e5947000 	ldr	r7, [r4]
  5c182c:	e5973000 	ldr	r3, [r7]
  5c1830:	e5936100 	ldr	r6, [r3, #256]
  5c1834:	ebfcff5a 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  5c1838:	e28d1004 	add	r1, sp, #4	; 0x4
  5c183c:	edd07a21 	flds	s15, [r0, #132]
  5c1840:	edd06a22 	flds	s13, [r0, #136]
  5c1844:	ed907a23 	flds	s14, [r0, #140]
  5c1848:	ee369a89 	fadds	s18, s13, s18
  5c184c:	e1a00007 	mov	r0, r7
  5c1850:	ee377a28 	fadds	s14, s14, s17
  5c1854:	ed8d9a02 	fsts	s18, [sp, #8]
  5c1858:	ee778aa8 	fadds	s17, s15, s17
  5c185c:	ed8d7a03 	fsts	s14, [sp, #12]
  5c1860:	edcd8a01 	fsts	s17, [sp, #4]
  5c1864:	e12fff36 	blx	r6
  5c1868:	e5940000 	ldr	r0, [r4]
  5c186c:	eb02ff37 	bl	681550 <_ZN6glitch5scene16CCameraSceneNode19recalculateMatricesEv>
  5c1870:	e1a00005 	mov	r0, r5
  5c1874:	e28dd028 	add	sp, sp, #40	; 0x28
  5c1878:	ecbd8b04 	vldmia	sp!, {d8-d9}
  5c187c:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  5c1880:	00000000 	.word	0x00000000
  5c1884:	42480000 	.word	0x42480000
  5c1888:	008c3e48 	.word	0x008c3e48
  5c188c:	0000495c 	.word	0x0000495c
  5c1890:	00790548 	.word	0x00790548
  5c1894:	00001f5c 	.word	0x00001f5c
