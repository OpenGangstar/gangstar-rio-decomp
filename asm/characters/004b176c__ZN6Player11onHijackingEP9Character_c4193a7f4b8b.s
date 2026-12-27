/* _ZN6Player11onHijackingEP9Character
 * Player::onHijacking(Character*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35245
 * Address: 0x004b176c  Size: 0x1a0
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 35245
 * Status: analysis listing
 */

004b176c <_ZN6Player11onHijackingEP9Character>:
  4b176c:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  4b1770:	e59f4184 	ldr	r4, [pc, #388]	; 4b18fc <_ZN6Player11onHijackingEP9Character+0x190>
  4b1774:	e59f3184 	ldr	r3, [pc, #388]	; 4b1900 <_ZN6Player11onHijackingEP9Character+0x194>
  4b1778:	e1a06000 	mov	r6, r0
  4b177c:	e08f4004 	add	r4, pc, r4
  4b1780:	e1a05001 	mov	r5, r1
  4b1784:	e7947003 	ldr	r7, [r4, r3]
  4b1788:	e5978000 	ldr	r8, [r7]
  4b178c:	e3580000 	cmp	r8, #0	; 0x0
  4b1790:	0a00004f 	beq	4b18d4 <_ZN6Player11onHijackingEP9Character+0x168>
  4b1794:	e1a00008 	mov	r0, r8
  4b1798:	e1a01005 	mov	r1, r5
  4b179c:	ebfe810e 	bl	451bdc <_ZNK18WantedLevelManager10isAffectedERK11LevelObject>
  4b17a0:	e3500000 	cmp	r0, #0	; 0x0
  4b17a4:	1a000021 	bne	4b1830 <_ZN6Player11onHijackingEP9Character+0xc4>
  4b17a8:	e59f7154 	ldr	r7, [pc, #340]	; 4b1904 <_ZN6Player11onHijackingEP9Character+0x198>
  4b17ac:	e5953000 	ldr	r3, [r5]
  4b17b0:	e1a00005 	mov	r0, r5
  4b17b4:	e1a0e00f 	mov	lr, pc
  4b17b8:	e593f140 	ldr	pc, [r3, #320]
  4b17bc:	e7944007 	ldr	r4, [r4, r7]
  4b17c0:	e5943010 	ldr	r3, [r4, #16]
  4b17c4:	e5902050 	ldr	r2, [r0, #80]
  4b17c8:	e1a01302 	lsl	r1, r2, #6
  4b17cc:	e0411182 	sub	r1, r1, r2, lsl #3
  4b17d0:	e0833001 	add	r3, r3, r1
  4b17d4:	e5933010 	ldr	r3, [r3, #16]
  4b17d8:	e3530005 	cmp	r3, #5	; 0x5
  4b17dc:	0a000025 	beq	4b1878 <_ZN6Player11onHijackingEP9Character+0x10c>
  4b17e0:	e3520005 	cmp	r2, #5	; 0x5
  4b17e4:	0a000023 	beq	4b1878 <_ZN6Player11onHijackingEP9Character+0x10c>
  4b17e8:	e5953000 	ldr	r3, [r5]
  4b17ec:	e1a00005 	mov	r0, r5
  4b17f0:	e1a0e00f 	mov	lr, pc
  4b17f4:	e593f140 	ldr	pc, [r3, #320]
  4b17f8:	e5943010 	ldr	r3, [r4, #16]
  4b17fc:	e5902050 	ldr	r2, [r0, #80]
  4b1800:	e1a01302 	lsl	r1, r2, #6
  4b1804:	e0412182 	sub	r2, r1, r2, lsl #3
  4b1808:	e0833002 	add	r3, r3, r2
  4b180c:	e5933010 	ldr	r3, [r3, #16]
  4b1810:	e3530004 	cmp	r3, #4	; 0x4
  4b1814:	0a000021 	beq	4b18a0 <_ZN6Player11onHijackingEP9Character+0x134>
  4b1818:	e1a00006 	mov	r0, r6
  4b181c:	e5963000 	ldr	r3, [r6]
  4b1820:	e3a0101e 	mov	r1, #30	; 0x1e
  4b1824:	e1a0e00f 	mov	lr, pc
  4b1828:	e593f0d8 	ldr	pc, [r3, #216]
  4b182c:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  4b1830:	e59f70cc 	ldr	r7, [pc, #204]	; 4b1904 <_ZN6Player11onHijackingEP9Character+0x198>
  4b1834:	e5952050 	ldr	r2, [r5, #80]
  4b1838:	e7943007 	ldr	r3, [r4, r7]
  4b183c:	e1a01302 	lsl	r1, r2, #6
  4b1840:	e5933010 	ldr	r3, [r3, #16]
  4b1844:	e0412182 	sub	r2, r1, r2, lsl #3
  4b1848:	e0833002 	add	r3, r3, r2
  4b184c:	e5932028 	ldr	r2, [r3, #40]
  4b1850:	e5933024 	ldr	r3, [r3, #36]
  4b1854:	e1530002 	cmp	r3, r2
  4b1858:	0a00000c 	beq	4b1890 <_ZN6Player11onHijackingEP9Character+0x124>
  4b185c:	e5933000 	ldr	r3, [r3]
  4b1860:	e3530000 	cmp	r3, #0	; 0x0
  4b1864:	ba000009 	blt	4b1890 <_ZN6Player11onHijackingEP9Character+0x124>
  4b1868:	ebfb7dbd 	bl	390f64 <_ZN18WantedLevelManager11getInstanceEv>
  4b186c:	e3a0100a 	mov	r1, #10	; 0xa
  4b1870:	ebfe7fbe 	bl	451770 <_ZN18WantedLevelManager21incrementMayhemPointsEi>
  4b1874:	eaffffcc 	b	4b17ac <_ZN6Player11onHijackingEP9Character+0x40>
  4b1878:	e1a00006 	mov	r0, r6
  4b187c:	e5963000 	ldr	r3, [r6]
  4b1880:	e3a0101f 	mov	r1, #31	; 0x1f
  4b1884:	e1a0e00f 	mov	lr, pc
  4b1888:	e593f0d8 	ldr	pc, [r3, #216]
  4b188c:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  4b1890:	ebfb7db3 	bl	390f64 <_ZN18WantedLevelManager11getInstanceEv>
  4b1894:	e3a01009 	mov	r1, #9	; 0x9
  4b1898:	ebfe7fb4 	bl	451770 <_ZN18WantedLevelManager21incrementMayhemPointsEi>
  4b189c:	eaffffc2 	b	4b17ac <_ZN6Player11onHijackingEP9Character+0x40>
  4b18a0:	e5953000 	ldr	r3, [r5]
  4b18a4:	e1a00005 	mov	r0, r5
  4b18a8:	e1a0e00f 	mov	lr, pc
  4b18ac:	e593f140 	ldr	pc, [r3, #320]
  4b18b0:	e5903050 	ldr	r3, [r0, #80]
  4b18b4:	e3530024 	cmp	r3, #36	; 0x24
  4b18b8:	0affffd6 	beq	4b1818 <_ZN6Player11onHijackingEP9Character+0xac>
  4b18bc:	e1a00006 	mov	r0, r6
  4b18c0:	e5963000 	ldr	r3, [r6]
  4b18c4:	e3a01020 	mov	r1, #32	; 0x20
  4b18c8:	e1a0e00f 	mov	lr, pc
  4b18cc:	e593f0d8 	ldr	pc, [r3, #216]
  4b18d0:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  4b18d4:	e59f102c 	ldr	r1, [pc, #44]	; 4b1908 <_ZN6Player11onHijackingEP9Character+0x19c>
  4b18d8:	e3a02085 	mov	r2, #133	; 0x85
  4b18dc:	e3a03001 	mov	r3, #1	; 0x1
  4b18e0:	e3a00080 	mov	r0, #128	; 0x80
  4b18e4:	e08f1001 	add	r1, pc, r1
  4b18e8:	ebfb6a6f 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4b18ec:	e1a08000 	mov	r8, r0
  4b18f0:	ebfe7d66 	bl	450e90 <_ZN18WantedLevelManagerC1Ev>
  4b18f4:	e5878000 	str	r8, [r7]
  4b18f8:	eaffffa5 	b	4b1794 <_ZN6Player11onHijackingEP9Character+0x28>
  4b18fc:	009d3d28 	.word	0x009d3d28
  4b1900:	00002c54 	.word	0x00002c54
  4b1904:	00003600 	.word	0x00003600
  4b1908:	00878680 	.word	0x00878680
