/* _ZN16PhysicAttributes29IntersectSegmentWithHeightMapERKN6glitch4core8vector3dIfEES5_PS3_S6_b
 * PhysicAttributes::IntersectSegmentWithHeightMap(glitch::core::vector3d<float> const&, glitch::core::vector3d<float> const&, glitch::core::vector3d<float>*, glitch::core::vector3d<float>*, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21134
 * Address: 0x003e17bc  Size: 0x1d8
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:PhysicAttributes; source candidate from embedded path
 * Source file candidate: PhysicAttributes.cpp
 * Section: .text
 * Alias symbol indices: 21134
 * Status: analysis listing
 */

003e17bc <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapERKN6glitch4core8vector3dIfEES5_PS3_S6_b>:
  3e17bc:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  3e17c0:	e59f41a0 	ldr	r4, [pc, #416]	; 3e1968 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapERKN6glitch4core8vector3dIfEES5_PS3_S6_b+0x1ac>
  3e17c4:	e1a0a003 	mov	sl, r3
  3e17c8:	e59f319c 	ldr	r3, [pc, #412]	; 3e196c <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapERKN6glitch4core8vector3dIfEES5_PS3_S6_b+0x1b0>
  3e17cc:	e08f4004 	add	r4, pc, r4
  3e17d0:	e1a0e002 	mov	lr, r2
  3e17d4:	e24dd01c 	sub	sp, sp, #28	; 0x1c
  3e17d8:	e1a06001 	mov	r6, r1
  3e17dc:	e7943003 	ldr	r3, [r4, r3]
  3e17e0:	e3a085fe 	mov	r8, #1065353216	; 0x3f800000
  3e17e4:	e59fc184 	ldr	ip, [pc, #388]	; 3e1970 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapERKN6glitch4core8vector3dIfEES5_PS3_S6_b+0x1b4>
  3e17e8:	e59f7184 	ldr	r7, [pc, #388]	; 3e1974 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapERKN6glitch4core8vector3dIfEES5_PS3_S6_b+0x1b8>
  3e17ec:	e1d320b0 	ldrh	r2, [r3]
  3e17f0:	e794c00c 	ldr	ip, [r4, ip]
  3e17f4:	e2822001 	add	r2, r2, #1	; 0x1
  3e17f8:	e5ddb044 	ldrb	fp, [sp, #68]
  3e17fc:	e7947007 	ldr	r7, [r4, r7]
  3e1800:	e6ff2072 	uxth	r2, r2
  3e1804:	e1c320b0 	strh	r2, [r3]
  3e1808:	e3520b01 	cmp	r2, #1024	; 0x400
  3e180c:	e59d9040 	ldr	r9, [sp, #64]
  3e1810:	a3a02000 	movge	r2, #0	; 0x0
  3e1814:	a1c320b0 	strhge	r2, [r3]
  3e1818:	e59f3158 	ldr	r3, [pc, #344]	; 3e1978 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapERKN6glitch4core8vector3dIfEES5_PS3_S6_b+0x1bc>
  3e181c:	edd17a00 	flds	s15, [r1]
  3e1820:	e59f2154 	ldr	r2, [pc, #340]	; 3e197c <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapERKN6glitch4core8vector3dIfEES5_PS3_S6_b+0x1c0>
  3e1824:	e7943003 	ldr	r3, [r4, r3]
  3e1828:	e7942002 	ldr	r2, [r4, r2]
  3e182c:	e5931000 	ldr	r1, [r3]
  3e1830:	e59f3148 	ldr	r3, [pc, #328]	; 3e1980 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapERKN6glitch4core8vector3dIfEES5_PS3_S6_b+0x1c4>
  3e1834:	e58d2004 	str	r2, [sp, #4]
  3e1838:	e3a02000 	mov	r2, #0	; 0x0
  3e183c:	e7945003 	ldr	r5, [r4, r3]
  3e1840:	edc57a00 	fsts	s15, [r5]
  3e1844:	edd67a01 	flds	s15, [r6, #4]
  3e1848:	edc57a01 	fsts	s15, [r5, #4]
  3e184c:	edd67a02 	flds	s15, [r6, #8]
  3e1850:	edc57a02 	fsts	s15, [r5, #8]
  3e1854:	edde7a00 	flds	s15, [lr]
  3e1858:	edcc7a00 	fsts	s15, [ip]
  3e185c:	edde7a01 	flds	s15, [lr, #4]
  3e1860:	edcc7a01 	fsts	s15, [ip, #4]
  3e1864:	edde7a02 	flds	s15, [lr, #8]
  3e1868:	e59de004 	ldr	lr, [sp, #4]
  3e186c:	e1a03008 	mov	r3, r8
  3e1870:	edcc7a02 	fsts	s15, [ip, #8]
  3e1874:	e5878000 	str	r8, [r7]
  3e1878:	e5ceb000 	strb	fp, [lr]
  3e187c:	ebfffebb 	bl	3e1370 <_ZN16PhysicAttributes14TraverseKDTreeEP10KDTreeNodeff>
  3e1880:	e3500000 	cmp	r0, #0	; 0x0
  3e1884:	03a00001 	moveq	r0, #1	; 0x1
  3e1888:	0a000034 	beq	3e1960 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapERKN6glitch4core8vector3dIfEES5_PS3_S6_b+0x1a4>
  3e188c:	e35a0000 	cmp	sl, #0	; 0x0
  3e1890:	0a000007 	beq	3e18b4 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapERKN6glitch4core8vector3dIfEES5_PS3_S6_b+0xf8>
  3e1894:	e59f30e8 	ldr	r3, [pc, #232]	; 3e1984 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapERKN6glitch4core8vector3dIfEES5_PS3_S6_b+0x1c8>
  3e1898:	e7943003 	ldr	r3, [r4, r3]
  3e189c:	edd37a00 	flds	s15, [r3]
  3e18a0:	edca7a00 	fsts	s15, [sl]
  3e18a4:	edd37a01 	flds	s15, [r3, #4]
  3e18a8:	edca7a01 	fsts	s15, [sl, #4]
  3e18ac:	edd37a02 	flds	s15, [r3, #8]
  3e18b0:	edca7a02 	fsts	s15, [sl, #8]
  3e18b4:	e3590000 	cmp	r9, #0	; 0x0
  3e18b8:	01a00009 	moveq	r0, r9
  3e18bc:	0a000027 	beq	3e1960 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapERKN6glitch4core8vector3dIfEES5_PS3_S6_b+0x1a4>
  3e18c0:	e59f30c0 	ldr	r3, [pc, #192]	; 3e1988 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapERKN6glitch4core8vector3dIfEES5_PS3_S6_b+0x1cc>
  3e18c4:	e28d000c 	add	r0, sp, #12	; 0xc
  3e18c8:	e7942003 	ldr	r2, [r4, r3]
  3e18cc:	edd24a02 	flds	s9, [r2, #8]
  3e18d0:	e59f30b4 	ldr	r3, [pc, #180]	; 3e198c <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapERKN6glitch4core8vector3dIfEES5_PS3_S6_b+0x1d0>
  3e18d4:	edd23a00 	flds	s7, [r2]
  3e18d8:	edd25a01 	flds	s11, [r2, #4]
  3e18dc:	e7941003 	ldr	r1, [r4, r3]
  3e18e0:	edd16a02 	flds	s13, [r1, #8]
  3e18e4:	e59f30a4 	ldr	r3, [pc, #164]	; 3e1990 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapERKN6glitch4core8vector3dIfEES5_PS3_S6_b+0x1d4>
  3e18e8:	ee744ae6 	fsubs	s9, s9, s13
  3e18ec:	ed917a00 	flds	s14, [r1]
  3e18f0:	edd17a01 	flds	s15, [r1, #4]
  3e18f4:	e7943003 	ldr	r3, [r4, r3]
  3e18f8:	ed936a02 	flds	s12, [r3, #8]
  3e18fc:	ed935a00 	flds	s10, [r3]
  3e1900:	ed934a01 	flds	s8, [r3, #4]
  3e1904:	ee355a47 	fsubs	s10, s10, s14
  3e1908:	ee366a66 	fsubs	s12, s12, s13
  3e190c:	ee755ae7 	fsubs	s11, s11, s15
  3e1910:	ee344a67 	fsubs	s8, s8, s15
  3e1914:	ee733ac7 	fsubs	s7, s7, s14
  3e1918:	ee656a85 	fmuls	s13, s11, s10
  3e191c:	ee237a86 	fmuls	s14, s7, s12
  3e1920:	ee647a84 	fmuls	s15, s9, s8
  3e1924:	ee536a84 	fmscs	s13, s7, s8
  3e1928:	ee557a86 	fmscs	s15, s11, s12
  3e192c:	edcd6a05 	fsts	s13, [sp, #20]
  3e1930:	ee147a85 	fmscs	s14, s9, s10
  3e1934:	edcd7a03 	fsts	s15, [sp, #12]
  3e1938:	ed8d7a04 	fsts	s14, [sp, #16]
  3e193c:	eb004ba5 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  3e1940:	e1a03000 	mov	r3, r0
  3e1944:	e3a00000 	mov	r0, #0	; 0x0
  3e1948:	edd37a00 	flds	s15, [r3]
  3e194c:	edc97a00 	fsts	s15, [r9]
  3e1950:	edd37a01 	flds	s15, [r3, #4]
  3e1954:	edc97a01 	fsts	s15, [r9, #4]
  3e1958:	edd37a02 	flds	s15, [r3, #8]
  3e195c:	edc97a02 	fsts	s15, [r9, #8]
  3e1960:	e28dd01c 	add	sp, sp, #28	; 0x1c
  3e1964:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  3e1968:	00aa3cd8 	.word	0x00aa3cd8
  3e196c:	000037ec 	.word	0x000037ec
  3e1970:	00002b44 	.word	0x00002b44
  3e1974:	00000b38 	.word	0x00000b38
  3e1978:	00002c64 	.word	0x00002c64
  3e197c:	00001cb0 	.word	0x00001cb0
  3e1980:	00002334 	.word	0x00002334
  3e1984:	000043a4 	.word	0x000043a4
  3e1988:	00001dec 	.word	0x00001dec
  3e198c:	000026e0 	.word	0x000026e0
  3e1990:	00001534 	.word	0x00001534
