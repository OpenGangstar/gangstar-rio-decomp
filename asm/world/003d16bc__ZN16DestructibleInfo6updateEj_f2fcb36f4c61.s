/* _ZN16DestructibleInfo6updateEj
 * DestructibleInfo::update(unsigned int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28013
 * Address: 0x003d16bc  Size: 0x738
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:DestructibleInfo
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 28013
 * Status: analysis listing
 */

003d16bc <_ZN16DestructibleInfo6updateEj>:
  3d16bc:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  3d16c0:	ed2d8b10 	vstmdb	sp!, {d8-d15}
  3d16c4:	e590301c 	ldr	r3, [r0, #28]
  3d16c8:	ee0f1a90 	fmsr	s31, r1
  3d16cc:	e24dd08c 	sub	sp, sp, #140	; 0x8c
  3d16d0:	e1a07000 	mov	r7, r0
  3d16d4:	e3530000 	cmp	r3, #0	; 0x0
  3d16d8:	0a0001c3 	beq	3d1dec <_ZN16DestructibleInfo6updateEj+0x730>
  3d16dc:	e28d2084 	add	r2, sp, #132	; 0x84
  3d16e0:	e58d2020 	str	r2, [sp, #32]
  3d16e4:	e5901020 	ldr	r1, [r0, #32]
  3d16e8:	e1a00002 	mov	r0, r2
  3d16ec:	eb0573a5 	bl	52e588 <_ZN15AutoLockSegmentC1EPN6glitch5scene18CStreamedBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyNS1_25SProactiveMemoryAllocatorEEE>
  3d16f0:	e5974024 	ldr	r4, [r7, #36]
  3d16f4:	e3540000 	cmp	r4, #0	; 0x0
  3d16f8:	0a000160 	beq	3d1c80 <_ZN16DestructibleInfo6updateEj+0x5c4>
  3d16fc:	e3a03000 	mov	r3, #0	; 0x0
  3d1700:	e58d3004 	str	r3, [sp, #4]
  3d1704:	e59f3524 	ldr	r3, [pc, #1316]	; 3d1c30 <_ZN16DestructibleInfo6updateEj+0x574>
  3d1708:	e28d2078 	add	r2, sp, #120	; 0x78
  3d170c:	e1a0b007 	mov	fp, r7
  3d1710:	e3a04000 	mov	r4, #0	; 0x0
  3d1714:	e08f3003 	add	r3, pc, r3
  3d1718:	e58d3024 	str	r3, [sp, #36]
  3d171c:	e59f3510 	ldr	r3, [pc, #1296]	; 3d1c34 <_ZN16DestructibleInfo6updateEj+0x578>
  3d1720:	e58d2010 	str	r2, [sp, #16]
  3d1724:	e08f3003 	add	r3, pc, r3
  3d1728:	e58d3028 	str	r3, [sp, #40]
  3d172c:	e59f3504 	ldr	r3, [pc, #1284]	; 3d1c38 <_ZN16DestructibleInfo6updateEj+0x57c>
  3d1730:	e08f3003 	add	r3, pc, r3
  3d1734:	e58d302c 	str	r3, [sp, #44]
  3d1738:	ea000015 	b	3d1794 <_ZN16DestructibleInfo6updateEj+0xd8>
  3d173c:	e3550000 	cmp	r5, #0	; 0x0
  3d1740:	1a000042 	bne	3d1850 <_ZN16DestructibleInfo6updateEj+0x194>
  3d1744:	e59d0000 	ldr	r0, [sp]
  3d1748:	e3a01001 	mov	r1, #1	; 0x1
  3d174c:	ebfed549 	bl	386c78 <__aeabi_uwrite8+0x648>
  3d1750:	e3500000 	cmp	r0, #0	; 0x0
  3d1754:	1a000007 	bne	3d1778 <_ZN16DestructibleInfo6updateEj+0xbc>
  3d1758:	e1a00006 	mov	r0, r6
  3d175c:	e5963000 	ldr	r3, [r6]
  3d1760:	e1a0e00f 	mov	lr, pc
  3d1764:	e593f008 	ldr	pc, [r3, #8]
  3d1768:	e1a00006 	mov	r0, r6
  3d176c:	e5963000 	ldr	r3, [r6]
  3d1770:	e1a0e00f 	mov	lr, pc
  3d1774:	e593f004 	ldr	pc, [r3, #4]
  3d1778:	e59d2004 	ldr	r2, [sp, #4]
  3d177c:	e28bb028 	add	fp, fp, #40	; 0x28
  3d1780:	e5973024 	ldr	r3, [r7, #36]
  3d1784:	e2822001 	add	r2, r2, #1	; 0x1
  3d1788:	e58d2004 	str	r2, [sp, #4]
  3d178c:	e1530002 	cmp	r3, r2
  3d1790:	9a00013a 	bls	3d1c80 <_ZN16DestructibleInfo6updateEj+0x5c4>
  3d1794:	e59d0010 	ldr	r0, [sp, #16]
  3d1798:	e5971020 	ldr	r1, [r7, #32]
  3d179c:	e59b2028 	ldr	r2, [fp, #40]
  3d17a0:	eb057304 	bl	52e3b8 <_ZN13SegmentHandleC1EPN6glitch5scene18CStreamedBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyNS1_25SProactiveMemoryAllocatorEEEj>
  3d17a4:	e5976020 	ldr	r6, [r7, #32]
  3d17a8:	e3a03000 	mov	r3, #0	; 0x0
  3d17ac:	e58d3034 	str	r3, [sp, #52]
  3d17b0:	e1560003 	cmp	r6, r3
  3d17b4:	e58d3030 	str	r3, [sp, #48]
  3d17b8:	03a03004 	moveq	r3, #4	; 0x4
  3d17bc:	058d3000 	streq	r3, [sp]
  3d17c0:	0a000004 	beq	3d17d8 <_ZN16DestructibleInfo6updateEj+0x11c>
  3d17c4:	e2862004 	add	r2, r6, #4	; 0x4
  3d17c8:	e3a01001 	mov	r1, #1	; 0x1
  3d17cc:	e1a00002 	mov	r0, r2
  3d17d0:	e58d2000 	str	r2, [sp]
  3d17d4:	ebfed519 	bl	386c40 <__aeabi_uwrite8+0x610>
  3d17d8:	e59b3028 	ldr	r3, [fp, #40]
  3d17dc:	e3560000 	cmp	r6, #0	; 0x0
  3d17e0:	e58d300c 	str	r3, [sp, #12]
  3d17e4:	0a000104 	beq	3d1bfc <_ZN16DestructibleInfo6updateEj+0x540>
  3d17e8:	e59d0000 	ldr	r0, [sp]
  3d17ec:	e3a01001 	mov	r1, #1	; 0x1
  3d17f0:	ebfed512 	bl	386c40 <__aeabi_uwrite8+0x610>
  3d17f4:	e59d100c 	ldr	r1, [sp, #12]
  3d17f8:	e3a02001 	mov	r2, #1	; 0x1
  3d17fc:	e3a03000 	mov	r3, #0	; 0x0
  3d1800:	e596c000 	ldr	ip, [r6]
  3d1804:	e1a00006 	mov	r0, r6
  3d1808:	e1a0e00f 	mov	lr, pc
  3d180c:	e59cf068 	ldr	pc, [ip, #104]
  3d1810:	e3a01001 	mov	r1, #1	; 0x1
  3d1814:	e1a05000 	mov	r5, r0
  3d1818:	e59d0000 	ldr	r0, [sp]
  3d181c:	ebfed515 	bl	386c78 <__aeabi_uwrite8+0x648>
  3d1820:	e3500000 	cmp	r0, #0	; 0x0
  3d1824:	1affffc4 	bne	3d173c <_ZN16DestructibleInfo6updateEj+0x80>
  3d1828:	e1a00006 	mov	r0, r6
  3d182c:	e5963000 	ldr	r3, [r6]
  3d1830:	e1a0e00f 	mov	lr, pc
  3d1834:	e593f008 	ldr	pc, [r3, #8]
  3d1838:	e5963000 	ldr	r3, [r6]
  3d183c:	e1a00006 	mov	r0, r6
  3d1840:	e1a0e00f 	mov	lr, pc
  3d1844:	e593f004 	ldr	pc, [r3, #4]
  3d1848:	e3550000 	cmp	r5, #0	; 0x0
  3d184c:	0affffbc 	beq	3d1744 <_ZN16DestructibleInfo6updateEj+0x88>
  3d1850:	e59d0010 	ldr	r0, [sp, #16]
  3d1854:	e28d1030 	add	r1, sp, #48	; 0x30
  3d1858:	eb05731a 	bl	52e4c8 <_ZN13SegmentHandle14GetSegmentInfoERN6glitch5scene12SSegmentInfoE>
  3d185c:	e597301c 	ldr	r3, [r7, #28]
  3d1860:	eeb88a6f 	fuitos	s16, s31
  3d1864:	ed974a03 	flds	s8, [r7, #12]
  3d1868:	edd75a02 	flds	s11, [r7, #8]
  3d186c:	ed9f3aeb 	flds	s6, [pc, #940]
  3d1870:	e1d330f0 	ldrsh	r3, [r3]
  3d1874:	eddf3aea 	flds	s7, [pc, #936]
  3d1878:	ed975a04 	flds	s10, [r7, #16]
  3d187c:	edd74a05 	flds	s9, [r7, #20]
  3d1880:	e3530001 	cmp	r3, #1	; 0x1
  3d1884:	e59d4034 	ldr	r4, [sp, #52]
  3d1888:	ed946a00 	flds	s12, [r4]
  3d188c:	edd46a01 	flds	s13, [r4, #4]
  3d1890:	ed947a02 	flds	s14, [r4, #8]
  3d1894:	edd47a03 	flds	s15, [r4, #12]
  3d1898:	eef05ae5 	fabss	s11, s11
  3d189c:	edd4aa04 	flds	s21, [r4, #16]
  3d18a0:	ed94da05 	flds	s26, [r4, #20]
  3d18a4:	ed9f9af4 	flds	s18, [pc, #976]
  3d18a8:	eeb04ac4 	fabss	s8, s8
  3d18ac:	0ef03a43 	fcpyseq	s7, s6
  3d18b0:	ee344a25 	fadds	s8, s8, s11
  3d18b4:	eeb03a08 	fconsts	s6, #8
  3d18b8:	eef75a00 	fconsts	s11, #112
  3d18bc:	ee633a88 	fmuls	s7, s7, s16
  3d18c0:	0ef05a43 	fcpyseq	s11, s6
  3d18c4:	ee63ba84 	fmuls	s23, s7, s8
  3d18c8:	ee25caa4 	fmuls	s24, s11, s9
  3d18cc:	ee65ca85 	fmuls	s25, s11, s10
  3d18d0:	ee7c6a26 	fadds	s13, s24, s13
  3d18d4:	ee3c6a86 	fadds	s12, s25, s12
  3d18d8:	edc46a01 	fsts	s13, [r4, #4]
  3d18dc:	ee3b7a87 	fadds	s14, s23, s14
  3d18e0:	ed846a00 	fsts	s12, [r4]
  3d18e4:	ee7c7aa7 	fadds	s15, s25, s15
  3d18e8:	ed847a02 	fsts	s14, [r4, #8]
  3d18ec:	ee7caa2a 	fadds	s21, s24, s21
  3d18f0:	edc47a03 	fsts	s15, [r4, #12]
  3d18f4:	ee3bda8d 	fadds	s26, s23, s26
  3d18f8:	edc4aa04 	fsts	s21, [r4, #16]
  3d18fc:	ed84da05 	fsts	s26, [r4, #20]
  3d1900:	edd79a02 	flds	s19, [r7, #8]
  3d1904:	ee695aa9 	fmuls	s11, s19, s19
  3d1908:	edd78a03 	flds	s17, [r7, #12]
  3d190c:	eef18a68 	fnegs	s17, s17
  3d1910:	ee485aa8 	fmacs	s11, s17, s17
  3d1914:	ee755a89 	fadds	s11, s11, s18
  3d1918:	eef45a49 	fcmps	s11, s18
  3d191c:	eef0ea66 	fcpys	s29, s13
  3d1920:	eef1fa10 	fmstat
  3d1924:	eeb0ea46 	fcpys	s28, s12
  3d1928:	eeb0fa47 	fcpys	s30, s14
  3d192c:	eef0da67 	fcpys	s27, s15
  3d1930:	1a0000ee 	bne	3d1cf0 <_ZN16DestructibleInfo6updateEj+0x634>
  3d1934:	e597301c 	ldr	r3, [r7, #28]
  3d1938:	ed9f7aba 	flds	s14, [pc, #744]
  3d193c:	eddf7aba 	flds	s15, [pc, #744]
  3d1940:	eeb6aa00 	fconsts	s20, #96
  3d1944:	e28d5080 	add	r5, sp, #128	; 0x80
  3d1948:	e1d330f0 	ldrsh	r3, [r3]
  3d194c:	e3530001 	cmp	r3, #1	; 0x1
  3d1950:	0ef07a47 	fcpyseq	s15, s14
  3d1954:	ee677a88 	fmuls	s15, s15, s16
  3d1958:	ee278a8a 	fmuls	s16, s15, s20
  3d195c:	ee180a10 	fmrs	r0, s16
  3d1960:	ee7aeaae 	fadds	s29, s21, s29
  3d1964:	ebfe7e37 	bl	371248 <_ZN3glf11GlobalsBaseD1Ev-0x300>
  3d1968:	ee7dda8e 	fadds	s27, s27, s28
  3d196c:	ee3dda0f 	fadds	s26, s26, s30
  3d1970:	ee6daa8a 	fmuls	s21, s27, s20
  3d1974:	ee070a90 	fmsr	s15, r0
  3d1978:	ee180a10 	fmrs	r0, s16
  3d197c:	ee278a89 	fmuls	s16, s15, s18
  3d1980:	ee279aa8 	fmuls	s18, s15, s17
  3d1984:	ee678aa9 	fmuls	s17, s15, s19
  3d1988:	ebfe7d41 	bl	370e94 <_ZN3glf11GlobalsBaseD1Ev-0x6b4>
  3d198c:	e59b2028 	ldr	r2, [fp, #40]
  3d1990:	e5978020 	ldr	r8, [r7, #32]
  3d1994:	e58d2008 	str	r2, [sp, #8]
  3d1998:	e2881064 	add	r1, r8, #100	; 0x64
  3d199c:	e59d3008 	ldr	r3, [sp, #8]
  3d19a0:	e1a02005 	mov	r2, r5
  3d19a4:	e58d3080 	str	r3, [sp, #128]
  3d19a8:	ee6d9a0a 	fmuls	s19, s26, s20
  3d19ac:	ee2eaa8a 	fmuls	s20, s29, s20
  3d19b0:	ee0b0a10 	fmsr	s22, r0
  3d19b4:	e28d0070 	add	r0, sp, #112	; 0x70
  3d19b8:	eb00ebb6 	bl	40c898 <_ZNK5boost16unordered_detail22hash_table_unique_keysISt4pairIKjPN6glitch5scene27SStreamBatchSegmentInternalI14SSegmentExtPtrEEEjNS_4hashIjEESt8equal_toIjENS4_4core10SAllocatorISA_LNS4_6memory13E_MEMORY_HINTE0EEEE4findERS3_>
  3d19bc:	e598207c 	ldr	r2, [r8, #124]
  3d19c0:	e5983078 	ldr	r3, [r8, #120]
  3d19c4:	e59d4074 	ldr	r4, [sp, #116]
  3d19c8:	e7933102 	ldr	r3, [r3, r2, lsl #2]
  3d19cc:	e1540003 	cmp	r4, r3
  3d19d0:	0a00007b 	beq	3d1bc4 <_ZN16DestructibleInfo6updateEj+0x508>
  3d19d4:	e3540000 	cmp	r4, #0	; 0x0
  3d19d8:	12444008 	subne	r4, r4, #8	; 0x8
  3d19dc:	0a0000f9 	beq	3d1dc8 <_ZN16DestructibleInfo6updateEj+0x70c>
  3d19e0:	e594a004 	ldr	sl, [r4, #4]
  3d19e4:	e35a0000 	cmp	sl, #0	; 0x0
  3d19e8:	0a000075 	beq	3d1bc4 <_ZN16DestructibleInfo6updateEj+0x508>
  3d19ec:	e1da32bc 	ldrh	r3, [sl, #44]
  3d19f0:	e1a02005 	mov	r2, r5
  3d19f4:	e28d0068 	add	r0, sp, #104	; 0x68
  3d19f8:	e2881040 	add	r1, r8, #64	; 0x40
  3d19fc:	e58d3080 	str	r3, [sp, #128]
  3d1a00:	eb00f284 	bl	40e418 <_ZNK5boost16unordered_detail22hash_table_unique_keysISt4pairIKjPN6glitch5scene18CStreamedBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyNS5_25SProactiveMemoryAllocatorEE6SBatchEEjNS_4hashIjEESt8equal_toIjENS4_4core10SAllocatorISD_LNS4_6memory13E_MEMORY_HINTE0EEEE4findERS3_>
  3d1a04:	e5982058 	ldr	r2, [r8, #88]
  3d1a08:	e5983054 	ldr	r3, [r8, #84]
  3d1a0c:	e59d406c 	ldr	r4, [sp, #108]
  3d1a10:	e7933102 	ldr	r3, [r3, r2, lsl #2]
  3d1a14:	e1540003 	cmp	r4, r3
  3d1a18:	03a05000 	moveq	r5, #0	; 0x0
  3d1a1c:	0a000003 	beq	3d1a30 <_ZN16DestructibleInfo6updateEj+0x374>
  3d1a20:	e3540000 	cmp	r4, #0	; 0x0
  3d1a24:	12444008 	subne	r4, r4, #8	; 0x8
  3d1a28:	0a0000c9 	beq	3d1d54 <_ZN16DestructibleInfo6updateEj+0x698>
  3d1a2c:	e5945004 	ldr	r5, [r4, #4]
  3d1a30:	e5954018 	ldr	r4, [r5, #24]
  3d1a34:	e3540000 	cmp	r4, #0	; 0x0
  3d1a38:	0a0000ce 	beq	3d1d78 <_ZN16DestructibleInfo6updateEj+0x6bc>
  3d1a3c:	e5943008 	ldr	r3, [r4, #8]
  3d1a40:	e3530000 	cmp	r3, #0	; 0x0
  3d1a44:	0a0000d5 	beq	3d1da0 <_ZN16DestructibleInfo6updateEj+0x6e4>
  3d1a48:	e5989200 	ldr	r9, [r8, #512]
  3d1a4c:	e1d342b2 	ldrh	r4, [r3, #34]
  3d1a50:	e3590000 	cmp	r9, #0	; 0x0
  3d1a54:	e59a5018 	ldr	r5, [sl, #24]
  3d1a58:	0a000002 	beq	3d1a68 <_ZN16DestructibleInfo6updateEj+0x3ac>
  3d1a5c:	e2890004 	add	r0, r9, #4	; 0x4
  3d1a60:	e3a01001 	mov	r1, #1	; 0x1
  3d1a64:	ebfed475 	bl	386c40 <__aeabi_uwrite8+0x610>
  3d1a68:	e3550000 	cmp	r5, #0	; 0x0
  3d1a6c:	0a000050 	beq	3d1bb4 <_ZN16DestructibleInfo6updateEj+0x4f8>
  3d1a70:	e2883e26 	add	r3, r8, #608	; 0x260
  3d1a74:	e58db018 	str	fp, [sp, #24]
  3d1a78:	e2888fa2 	add	r8, r8, #648	; 0x288
  3d1a7c:	e28da058 	add	sl, sp, #88	; 0x58
  3d1a80:	e1a0b003 	mov	fp, r3
  3d1a84:	e58d6014 	str	r6, [sp, #20]
  3d1a88:	e58d701c 	str	r7, [sp, #28]
  3d1a8c:	e1d530b8 	ldrh	r3, [r5, #8]
  3d1a90:	e3590000 	cmp	r9, #0	; 0x0
  3d1a94:	e1d560ba 	ldrh	r6, [r5, #10]
  3d1a98:	e5957000 	ldr	r7, [r5]
  3d1a9c:	e5952004 	ldr	r2, [r5, #4]
  3d1aa0:	e0866003 	add	r6, r6, r3
  3d1aa4:	e0837007 	add	r7, r3, r7
  3d1aa8:	e0666002 	rsb	r6, r6, r2
  3d1aac:	0a00004c 	beq	3d1be4 <_ZN16DestructibleInfo6updateEj+0x528>
  3d1ab0:	e59d2008 	ldr	r2, [sp, #8]
  3d1ab4:	e1a00008 	mov	r0, r8
  3d1ab8:	e5993008 	ldr	r3, [r9, #8]
  3d1abc:	e58d705c 	str	r7, [sp, #92]
  3d1ac0:	e58d2058 	str	r2, [sp, #88]
  3d1ac4:	e0837007 	add	r7, r3, r7
  3d1ac8:	e58d6060 	str	r6, [sp, #96]
  3d1acc:	e58d7064 	str	r7, [sp, #100]
  3d1ad0:	eb14a5f1 	bl	8fb29c <_ZN3glf8SpinLock4LockEv>
  3d1ad4:	e1a0000b 	mov	r0, fp
  3d1ad8:	e1a0100a 	mov	r1, sl
  3d1adc:	eb00eb07 	bl	40c700 <_ZNSt5dequeIN6glitch5scene18CStreamedBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyNS1_25SProactiveMemoryAllocatorEE11SSubDataJobESaIS7_EE9push_backERKS7_>
  3d1ae0:	e1a00008 	mov	r0, r8
  3d1ae4:	eb14a606 	bl	8fb304 <_ZN3glf8SpinLock6UnlockEv>
  3d1ae8:	e3560000 	cmp	r6, #0	; 0x0
  3d1aec:	0a00002a 	beq	3d1b9c <_ZN16DestructibleInfo6updateEj+0x4e0>
  3d1af0:	ee3b3a0b 	fadds	s6, s22, s22
  3d1af4:	e0646006 	rsb	r6, r4, r6
  3d1af8:	ee7c1aea 	fsubs	s3, s25, s21
  3d1afc:	ee3c2a4a 	fsubs	s4, s24, s20
  3d1b00:	ee7b2ae9 	fsubs	s5, s23, s19
  3d1b04:	edd73a00 	flds	s7, [r7]
  3d1b08:	ed974a01 	flds	s8, [r7, #4]
  3d1b0c:	ee713aa3 	fadds	s7, s3, s7
  3d1b10:	edd74a02 	flds	s9, [r7, #8]
  3d1b14:	e0646006 	rsb	r6, r4, r6
  3d1b18:	e0863004 	add	r3, r6, r4
  3d1b1c:	e3530000 	cmp	r3, #0	; 0x0
  3d1b20:	ee324a04 	fadds	s8, s4, s8
  3d1b24:	ee724aa4 	fadds	s9, s5, s9
  3d1b28:	ee646a08 	fmuls	s13, s8, s16
  3d1b2c:	ee247a89 	fmuls	s14, s9, s18
  3d1b30:	ee637aa8 	fmuls	s15, s7, s17
  3d1b34:	ee546aa8 	fmscs	s13, s9, s17
  3d1b38:	ee137a88 	fmscs	s14, s7, s16
  3d1b3c:	ee547a09 	fmscs	s15, s8, s18
  3d1b40:	ee285a07 	fmuls	s10, s16, s14
  3d1b44:	ee695a27 	fmuls	s11, s18, s15
  3d1b48:	ee286aa6 	fmuls	s12, s17, s13
  3d1b4c:	ee185aa7 	fmscs	s10, s17, s15
  3d1b50:	ee585a26 	fmscs	s11, s16, s13
  3d1b54:	ee196a07 	fmscs	s12, s18, s14
  3d1b58:	ee433a26 	fmacs	s7, s6, s13
  3d1b5c:	ee034a07 	fmacs	s8, s6, s14
  3d1b60:	ee434a27 	fmacs	s9, s6, s15
  3d1b64:	ee355a05 	fadds	s10, s10, s10
  3d1b68:	ee755aa5 	fadds	s11, s11, s11
  3d1b6c:	ee366a06 	fadds	s12, s12, s12
  3d1b70:	ee756a23 	fadds	s13, s10, s7
  3d1b74:	ee357a84 	fadds	s14, s11, s8
  3d1b78:	ee767a24 	fadds	s15, s12, s9
  3d1b7c:	ee7a6aa6 	fadds	s13, s21, s13
  3d1b80:	ee3a7a07 	fadds	s14, s20, s14
  3d1b84:	edc76a00 	fsts	s13, [r7]
  3d1b88:	ee797aa7 	fadds	s15, s19, s15
  3d1b8c:	ed877a01 	fsts	s14, [r7, #4]
  3d1b90:	edc77a02 	fsts	s15, [r7, #8]
  3d1b94:	e0877004 	add	r7, r7, r4
  3d1b98:	1affffd9 	bne	3d1b04 <_ZN16DestructibleInfo6updateEj+0x448>
  3d1b9c:	e595500c 	ldr	r5, [r5, #12]
  3d1ba0:	e3550000 	cmp	r5, #0	; 0x0
  3d1ba4:	1affffb8 	bne	3d1a8c <_ZN16DestructibleInfo6updateEj+0x3d0>
  3d1ba8:	e59d6014 	ldr	r6, [sp, #20]
  3d1bac:	e59db018 	ldr	fp, [sp, #24]
  3d1bb0:	e59d701c 	ldr	r7, [sp, #28]
  3d1bb4:	e3590000 	cmp	r9, #0	; 0x0
  3d1bb8:	0a000001 	beq	3d1bc4 <_ZN16DestructibleInfo6updateEj+0x508>
  3d1bbc:	e1a00009 	mov	r0, r9
  3d1bc0:	ebfede85 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  3d1bc4:	e59d100c 	ldr	r1, [sp, #12]
  3d1bc8:	e1a00006 	mov	r0, r6
  3d1bcc:	e5963000 	ldr	r3, [r6]
  3d1bd0:	e3a02001 	mov	r2, #1	; 0x1
  3d1bd4:	e1a0e00f 	mov	lr, pc
  3d1bd8:	e593f06c 	ldr	pc, [r3, #108]
  3d1bdc:	e3a04001 	mov	r4, #1	; 0x1
  3d1be0:	eafffed7 	b	3d1744 <_ZN16DestructibleInfo6updateEj+0x88>
  3d1be4:	e59d0024 	ldr	r0, [sp, #36]
  3d1be8:	e3a010a6 	mov	r1, #166	; 0xa6
  3d1bec:	e59d2028 	ldr	r2, [sp, #40]
  3d1bf0:	e59d302c 	ldr	r3, [sp, #44]
  3d1bf4:	ebfe7de1 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3d1bf8:	eaffffac 	b	3d1ab0 <_ZN16DestructibleInfo6updateEj+0x3f4>
  3d1bfc:	e59f0038 	ldr	r0, [pc, #56]	; 3d1c3c <_ZN16DestructibleInfo6updateEj+0x580>
  3d1c00:	e3a010a6 	mov	r1, #166	; 0xa6
  3d1c04:	e59f2034 	ldr	r2, [pc, #52]	; 3d1c40 <_ZN16DestructibleInfo6updateEj+0x584>
  3d1c08:	e59f3034 	ldr	r3, [pc, #52]	; 3d1c44 <_ZN16DestructibleInfo6updateEj+0x588>
  3d1c0c:	e08f0000 	add	r0, pc, r0
  3d1c10:	e08f2002 	add	r2, pc, r2
  3d1c14:	e08f3003 	add	r3, pc, r3
  3d1c18:	ebfe7dd8 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3d1c1c:	eafffef4 	b	3d17f4 <_ZN16DestructibleInfo6updateEj+0x138>
  3d1c20:	3da3d70a 	.word	0x3da3d70a
  3d1c24:	3d23d70a 	.word	0x3d23d70a
  3d1c28:	3b8efa35 	.word	0x3b8efa35
  3d1c2c:	3c0efa35 	.word	0x3c0efa35
  3d1c30:	00958680 	.word	0x00958680
  3d1c34:	0095d8f4 	.word	0x0095d8f4
  3d1c38:	009586a0 	.word	0x009586a0
  3d1c3c:	00958188 	.word	0x00958188
  3d1c40:	00960fa4 	.word	0x00960fa4
  3d1c44:	009581bc 	.word	0x009581bc
  3d1c48:	00ab7fc0 	.word	0x00ab7fc0
  3d1c4c:	0095bd78 	.word	0x0095bd78
  3d1c50:	0095e0b0 	.word	0x0095e0b0
  3d1c54:	009bea38 	.word	0x009bea38
  3d1c58:	0095800c 	.word	0x0095800c
  3d1c5c:	0095d234 	.word	0x0095d234
  3d1c60:	00958040 	.word	0x00958040
  3d1c64:	00957fe4 	.word	0x00957fe4
  3d1c68:	0095d2b8 	.word	0x0095d2b8
  3d1c6c:	00958018 	.word	0x00958018
  3d1c70:	0095bd04 	.word	0x0095bd04
  3d1c74:	0095d558 	.word	0x0095d558
  3d1c78:	009be9c4 	.word	0x009be9c4
  3d1c7c:	00000000 	.word	0x00000000
  3d1c80:	e5973168 	ldr	r3, [r7, #360]
  3d1c84:	ee1f2a90 	fmrs	r2, s31
  3d1c88:	e0623003 	rsb	r3, r2, r3
  3d1c8c:	e5873168 	str	r3, [r7, #360]
  3d1c90:	e3530000 	cmp	r3, #0	; 0x0
  3d1c94:	ba000006 	blt	3d1cb4 <_ZN16DestructibleInfo6updateEj+0x5f8>
  3d1c98:	e3540000 	cmp	r4, #0	; 0x0
  3d1c9c:	0a000004 	beq	3d1cb4 <_ZN16DestructibleInfo6updateEj+0x5f8>
  3d1ca0:	e59d0020 	ldr	r0, [sp, #32]
  3d1ca4:	eb057240 	bl	52e5ac <_ZN15AutoLockSegmentD1Ev>
  3d1ca8:	e28dd08c 	add	sp, sp, #140	; 0x8c
  3d1cac:	ecbd8b10 	vldmia	sp!, {d8-d15}
  3d1cb0:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  3d1cb4:	e51f2074 	ldr	r2, [pc, #-116]	; 3d1c48 <_ZN16DestructibleInfo6updateEj+0x58c>
  3d1cb8:	e3073abc 	movw	r3, #31420	; 0x7abc
  3d1cbc:	e3403001 	movt	r3, #1	; 0x1
  3d1cc0:	e1a00007 	mov	r0, r7
  3d1cc4:	e79f2002 	ldr	r2, [pc, r2]
  3d1cc8:	e5922000 	ldr	r2, [r2]
  3d1ccc:	e7923003 	ldr	r3, [r2, r3]
  3d1cd0:	e3a02001 	mov	r2, #1	; 0x1
  3d1cd4:	e5933018 	ldr	r3, [r3, #24]
  3d1cd8:	e5933028 	ldr	r3, [r3, #40]
  3d1cdc:	e5c32028 	strb	r2, [r3, #40]
  3d1ce0:	e3a03000 	mov	r3, #0	; 0x0
  3d1ce4:	e5873168 	str	r3, [r7, #360]
  3d1ce8:	ebfff978 	bl	3d02d0 <_ZN16DestructibleInfo6DeinitEv>
  3d1cec:	eaffffeb 	b	3d1ca0 <_ZN16DestructibleInfo6updateEj+0x5e4>
  3d1cf0:	eeb15ae5 	fsqrts	s10, s11
  3d1cf4:	eeb45a45 	fcmps	s10, s10
  3d1cf8:	eef1fa10 	fmstat
  3d1cfc:	1a00000c 	bne	3d1d34 <_ZN16DestructibleInfo6updateEj+0x678>
  3d1d00:	eef0da67 	fcpys	s27, s15
  3d1d04:	ed94da05 	flds	s26, [r4, #20]
  3d1d08:	edd4aa04 	flds	s21, [r4, #16]
  3d1d0c:	eef77a00 	fconsts	s15, #112
  3d1d10:	eec77a85 	fdivs	s15, s15, s10
  3d1d14:	eeb0fa47 	fcpys	s30, s14
  3d1d18:	ed1f7a29 	flds	s14, [pc, #-164]
  3d1d1c:	eeb0ea46 	fcpys	s28, s12
  3d1d20:	eef0ea66 	fcpys	s29, s13
  3d1d24:	ee279a87 	fmuls	s18, s15, s14
  3d1d28:	ee688aa7 	fmuls	s17, s17, s15
  3d1d2c:	ee699aa7 	fmuls	s19, s19, s15
  3d1d30:	eafffeff 	b	3d1934 <_ZN16DestructibleInfo6updateEj+0x278>
  3d1d34:	ee150a90 	fmrs	r0, s11
  3d1d38:	ebfe7aba 	bl	370828 <_ZN3glf11GlobalsBaseD1Ev-0xd20>
  3d1d3c:	ed946a00 	flds	s12, [r4]
  3d1d40:	edd46a01 	flds	s13, [r4, #4]
  3d1d44:	ed947a02 	flds	s14, [r4, #8]
  3d1d48:	edd47a03 	flds	s15, [r4, #12]
  3d1d4c:	ee050a10 	fmsr	s10, r0
  3d1d50:	eaffffea 	b	3d1d00 <_ZN16DestructibleInfo6updateEj+0x644>
  3d1d54:	e51f0110 	ldr	r0, [pc, #-272]	; 3d1c4c <_ZN16DestructibleInfo6updateEj+0x590>
  3d1d58:	e3001141 	movw	r1, #321	; 0x141
  3d1d5c:	e51f2114 	ldr	r2, [pc, #-276]	; 3d1c50 <_ZN16DestructibleInfo6updateEj+0x594>
  3d1d60:	e51f3114 	ldr	r3, [pc, #-276]	; 3d1c54 <_ZN16DestructibleInfo6updateEj+0x598>
  3d1d64:	e08f0000 	add	r0, pc, r0
  3d1d68:	e08f2002 	add	r2, pc, r2
  3d1d6c:	e08f3003 	add	r3, pc, r3
  3d1d70:	ebfe7d82 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3d1d74:	eaffff2c 	b	3d1a2c <_ZN16DestructibleInfo6updateEj+0x370>
  3d1d78:	e51f0128 	ldr	r0, [pc, #-296]	; 3d1c58 <_ZN16DestructibleInfo6updateEj+0x59c>
  3d1d7c:	e3a010a6 	mov	r1, #166	; 0xa6
  3d1d80:	e51f212c 	ldr	r2, [pc, #-300]	; 3d1c5c <_ZN16DestructibleInfo6updateEj+0x5a0>
  3d1d84:	e51f312c 	ldr	r3, [pc, #-300]	; 3d1c60 <_ZN16DestructibleInfo6updateEj+0x5a4>
  3d1d88:	e08f0000 	add	r0, pc, r0
  3d1d8c:	e08f2002 	add	r2, pc, r2
  3d1d90:	e08f3003 	add	r3, pc, r3
  3d1d94:	ebfe7d79 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3d1d98:	e5954018 	ldr	r4, [r5, #24]
  3d1d9c:	eaffff26 	b	3d1a3c <_ZN16DestructibleInfo6updateEj+0x380>
  3d1da0:	e51f0144 	ldr	r0, [pc, #-324]	; 3d1c64 <_ZN16DestructibleInfo6updateEj+0x5a8>
  3d1da4:	e3a010a6 	mov	r1, #166	; 0xa6
  3d1da8:	e51f2148 	ldr	r2, [pc, #-328]	; 3d1c68 <_ZN16DestructibleInfo6updateEj+0x5ac>
  3d1dac:	e51f3148 	ldr	r3, [pc, #-328]	; 3d1c6c <_ZN16DestructibleInfo6updateEj+0x5b0>
  3d1db0:	e08f0000 	add	r0, pc, r0
  3d1db4:	e08f2002 	add	r2, pc, r2
  3d1db8:	e08f3003 	add	r3, pc, r3
  3d1dbc:	ebfe7d6f 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3d1dc0:	e5943008 	ldr	r3, [r4, #8]
  3d1dc4:	eaffff1f 	b	3d1a48 <_ZN16DestructibleInfo6updateEj+0x38c>
  3d1dc8:	e51f0160 	ldr	r0, [pc, #-352]	; 3d1c70 <_ZN16DestructibleInfo6updateEj+0x5b4>
  3d1dcc:	e3001141 	movw	r1, #321	; 0x141
  3d1dd0:	e51f2164 	ldr	r2, [pc, #-356]	; 3d1c74 <_ZN16DestructibleInfo6updateEj+0x5b8>
  3d1dd4:	e51f3164 	ldr	r3, [pc, #-356]	; 3d1c78 <_ZN16DestructibleInfo6updateEj+0x5bc>
  3d1dd8:	e08f0000 	add	r0, pc, r0
  3d1ddc:	e08f2002 	add	r2, pc, r2
  3d1de0:	e08f3003 	add	r3, pc, r3
  3d1de4:	ebfe7d65 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3d1de8:	eafffefc 	b	3d19e0 <_ZN16DestructibleInfo6updateEj+0x324>
  3d1dec:	ebfff937 	bl	3d02d0 <_ZN16DestructibleInfo6DeinitEv>
  3d1df0:	eaffffac 	b	3d1ca8 <_ZN16DestructibleInfo6updateEj+0x5ec>
