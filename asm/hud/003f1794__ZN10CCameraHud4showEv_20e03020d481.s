/* _ZN10CCameraHud4showEv
 * CCameraHud::show()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27412
 * Address: 0x003f1794  Size: 0x3c0
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CCameraHud
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 27412
 * Status: analysis listing
 */

003f1794 <_ZN10CCameraHud4showEv>:
  3f1794:	e92d40d0 	push	{r4, r6, r7, lr}
  3f1798:	e1c020d8 	ldrd	r2, [r0, #8]
  3f179c:	e3a06001 	mov	r6, #1	; 0x1
  3f17a0:	e3a07000 	mov	r7, #0	; 0x0
  3f17a4:	e3a01001 	mov	r1, #1	; 0x1
  3f17a8:	e1a04000 	mov	r4, r0
  3f17ac:	e5c01004 	strb	r1, [r0, #4]
  3f17b0:	e0020006 	and	r0, r2, r6
  3f17b4:	e0031007 	and	r1, r3, r7
  3f17b8:	e190c001 	orrs	ip, r0, r1
  3f17bc:	1a0000dc 	bne	3f1b34 <_ZN10CCameraHud4showEv+0x3a0>
  3f17c0:	e3a06020 	mov	r6, #32	; 0x20
  3f17c4:	e3a07000 	mov	r7, #0	; 0x0
  3f17c8:	e0020006 	and	r0, r2, r6
  3f17cc:	e0031007 	and	r1, r3, r7
  3f17d0:	e190c001 	orrs	ip, r0, r1
  3f17d4:	1a0000ce 	bne	3f1b14 <_ZN10CCameraHud4showEv+0x380>
  3f17d8:	e3a06301 	mov	r6, #67108864	; 0x4000000
  3f17dc:	e3a07000 	mov	r7, #0	; 0x0
  3f17e0:	e0020006 	and	r0, r2, r6
  3f17e4:	e0031007 	and	r1, r3, r7
  3f17e8:	e190c001 	orrs	ip, r0, r1
  3f17ec:	1a0000c0 	bne	3f1af4 <_ZN10CCameraHud4showEv+0x360>
  3f17f0:	e3a06040 	mov	r6, #64	; 0x40
  3f17f4:	e3a07000 	mov	r7, #0	; 0x0
  3f17f8:	e0020006 	and	r0, r2, r6
  3f17fc:	e0031007 	and	r1, r3, r7
  3f1800:	e190c001 	orrs	ip, r0, r1
  3f1804:	1a0000b2 	bne	3f1ad4 <_ZN10CCameraHud4showEv+0x340>
  3f1808:	e3a06080 	mov	r6, #128	; 0x80
  3f180c:	e3a07000 	mov	r7, #0	; 0x0
  3f1810:	e0020006 	and	r0, r2, r6
  3f1814:	e0031007 	and	r1, r3, r7
  3f1818:	e190c001 	orrs	ip, r0, r1
  3f181c:	1a0000a4 	bne	3f1ab4 <_ZN10CCameraHud4showEv+0x320>
  3f1820:	e3a06b01 	mov	r6, #1024	; 0x400
  3f1824:	e3a07000 	mov	r7, #0	; 0x0
  3f1828:	e0020006 	and	r0, r2, r6
  3f182c:	e0031007 	and	r1, r3, r7
  3f1830:	e190c001 	orrs	ip, r0, r1
  3f1834:	1a000096 	bne	3f1a94 <_ZN10CCameraHud4showEv+0x300>
  3f1838:	e3a06202 	mov	r6, #536870912	; 0x20000000
  3f183c:	e3a07000 	mov	r7, #0	; 0x0
  3f1840:	e0020006 	and	r0, r2, r6
  3f1844:	e0031007 	and	r1, r3, r7
  3f1848:	e190c001 	orrs	ip, r0, r1
  3f184c:	1a000088 	bne	3f1a74 <_ZN10CCameraHud4showEv+0x2e0>
  3f1850:	e3a06302 	mov	r6, #134217728	; 0x8000000
  3f1854:	e3a07000 	mov	r7, #0	; 0x0
  3f1858:	e0020006 	and	r0, r2, r6
  3f185c:	e0031007 	and	r1, r3, r7
  3f1860:	e190c001 	orrs	ip, r0, r1
  3f1864:	1a00007a 	bne	3f1a54 <_ZN10CCameraHud4showEv+0x2c0>
  3f1868:	e3a06a02 	mov	r6, #8192	; 0x2000
  3f186c:	e3a07000 	mov	r7, #0	; 0x0
  3f1870:	e0020006 	and	r0, r2, r6
  3f1874:	e0031007 	and	r1, r3, r7
  3f1878:	e190c001 	orrs	ip, r0, r1
  3f187c:	1a00006c 	bne	3f1a34 <_ZN10CCameraHud4showEv+0x2a0>
  3f1880:	e3a06a01 	mov	r6, #4096	; 0x1000
  3f1884:	e3a07000 	mov	r7, #0	; 0x0
  3f1888:	e0020006 	and	r0, r2, r6
  3f188c:	e0031007 	and	r1, r3, r7
  3f1890:	e190c001 	orrs	ip, r0, r1
  3f1894:	1a00005e 	bne	3f1a14 <_ZN10CCameraHud4showEv+0x280>
  3f1898:	e3a06c01 	mov	r6, #256	; 0x100
  3f189c:	e3a07000 	mov	r7, #0	; 0x0
  3f18a0:	e0020006 	and	r0, r2, r6
  3f18a4:	e0031007 	and	r1, r3, r7
  3f18a8:	e190c001 	orrs	ip, r0, r1
  3f18ac:	1a000050 	bne	3f19f4 <_ZN10CCameraHud4showEv+0x260>
  3f18b0:	e3a06501 	mov	r6, #4194304	; 0x400000
  3f18b4:	e3a07000 	mov	r7, #0	; 0x0
  3f18b8:	e0020006 	and	r0, r2, r6
  3f18bc:	e0031007 	and	r1, r3, r7
  3f18c0:	e190c001 	orrs	ip, r0, r1
  3f18c4:	1a000042 	bne	3f19d4 <_ZN10CCameraHud4showEv+0x240>
  3f18c8:	e3a06402 	mov	r6, #33554432	; 0x2000000
  3f18cc:	e3a07000 	mov	r7, #0	; 0x0
  3f18d0:	e0020006 	and	r0, r2, r6
  3f18d4:	e0031007 	and	r1, r3, r7
  3f18d8:	e190c001 	orrs	ip, r0, r1
  3f18dc:	1a000034 	bne	3f19b4 <_ZN10CCameraHud4showEv+0x220>
  3f18e0:	e3a06201 	mov	r6, #268435456	; 0x10000000
  3f18e4:	e3a07000 	mov	r7, #0	; 0x0
  3f18e8:	e0020006 	and	r0, r2, r6
  3f18ec:	e0031007 	and	r1, r3, r7
  3f18f0:	e190c001 	orrs	ip, r0, r1
  3f18f4:	1a000026 	bne	3f1994 <_ZN10CCameraHud4showEv+0x200>
  3f18f8:	e3520000 	cmp	r2, #0	; 0x0
  3f18fc:	ba00000b 	blt	3f1930 <_ZN10CCameraHud4showEv+0x19c>
  3f1900:	e3a07001 	mov	r7, #1	; 0x1
  3f1904:	e3a06000 	mov	r6, #0	; 0x0
  3f1908:	e0031007 	and	r1, r3, r7
  3f190c:	e3510000 	cmp	r1, #0	; 0x0
  3f1910:	08bd80d0 	popeq	{r4, r6, r7, pc}
  3f1914:	e5943010 	ldr	r3, [r4, #16]
  3f1918:	e59330a8 	ldr	r3, [r3, #168]
  3f191c:	e1a00003 	mov	r0, r3
  3f1920:	e5933000 	ldr	r3, [r3]
  3f1924:	e1a0e00f 	mov	lr, pc
  3f1928:	e593f014 	ldr	pc, [r3, #20]
  3f192c:	e8bd80d0 	pop	{r4, r6, r7, pc}
  3f1930:	e5943010 	ldr	r3, [r4, #16]
  3f1934:	e3a07001 	mov	r7, #1	; 0x1
  3f1938:	e3a06000 	mov	r6, #0	; 0x0
  3f193c:	e59330b0 	ldr	r3, [r3, #176]
  3f1940:	e1a00003 	mov	r0, r3
  3f1944:	e5933000 	ldr	r3, [r3]
  3f1948:	e1a0e00f 	mov	lr, pc
  3f194c:	e593f014 	ldr	pc, [r3, #20]
  3f1950:	e5943010 	ldr	r3, [r4, #16]
  3f1954:	e59330b4 	ldr	r3, [r3, #180]
  3f1958:	e1a00003 	mov	r0, r3
  3f195c:	e5933000 	ldr	r3, [r3]
  3f1960:	e1a0e00f 	mov	lr, pc
  3f1964:	e593f014 	ldr	pc, [r3, #20]
  3f1968:	e5943010 	ldr	r3, [r4, #16]
  3f196c:	e59330b8 	ldr	r3, [r3, #184]
  3f1970:	e1a00003 	mov	r0, r3
  3f1974:	e5933000 	ldr	r3, [r3]
  3f1978:	e1a0e00f 	mov	lr, pc
  3f197c:	e593f014 	ldr	pc, [r3, #20]
  3f1980:	e1c420d8 	ldrd	r2, [r4, #8]
  3f1984:	e0031007 	and	r1, r3, r7
  3f1988:	e3510000 	cmp	r1, #0	; 0x0
  3f198c:	08bd80d0 	popeq	{r4, r6, r7, pc}
  3f1990:	eaffffdf 	b	3f1914 <_ZN10CCameraHud4showEv+0x180>
  3f1994:	e5943010 	ldr	r3, [r4, #16]
  3f1998:	e59330f4 	ldr	r3, [r3, #244]
  3f199c:	e1a00003 	mov	r0, r3
  3f19a0:	e5933000 	ldr	r3, [r3]
  3f19a4:	e1a0e00f 	mov	lr, pc
  3f19a8:	e593f014 	ldr	pc, [r3, #20]
  3f19ac:	e1c420d8 	ldrd	r2, [r4, #8]
  3f19b0:	eaffffd0 	b	3f18f8 <_ZN10CCameraHud4showEv+0x164>
  3f19b4:	e5943010 	ldr	r3, [r4, #16]
  3f19b8:	e59330e0 	ldr	r3, [r3, #224]
  3f19bc:	e1a00003 	mov	r0, r3
  3f19c0:	e5933000 	ldr	r3, [r3]
  3f19c4:	e1a0e00f 	mov	lr, pc
  3f19c8:	e593f014 	ldr	pc, [r3, #20]
  3f19cc:	e1c420d8 	ldrd	r2, [r4, #8]
  3f19d0:	eaffffc2 	b	3f18e0 <_ZN10CCameraHud4showEv+0x14c>
  3f19d4:	e5943010 	ldr	r3, [r4, #16]
  3f19d8:	e59330fc 	ldr	r3, [r3, #252]
  3f19dc:	e1a00003 	mov	r0, r3
  3f19e0:	e5933000 	ldr	r3, [r3]
  3f19e4:	e1a0e00f 	mov	lr, pc
  3f19e8:	e593f014 	ldr	pc, [r3, #20]
  3f19ec:	e1c420d8 	ldrd	r2, [r4, #8]
  3f19f0:	eaffffb4 	b	3f18c8 <_ZN10CCameraHud4showEv+0x134>
  3f19f4:	e5943010 	ldr	r3, [r4, #16]
  3f19f8:	e59330f8 	ldr	r3, [r3, #248]
  3f19fc:	e1a00003 	mov	r0, r3
  3f1a00:	e5933000 	ldr	r3, [r3]
  3f1a04:	e1a0e00f 	mov	lr, pc
  3f1a08:	e593f014 	ldr	pc, [r3, #20]
  3f1a0c:	e1c420d8 	ldrd	r2, [r4, #8]
  3f1a10:	eaffffa6 	b	3f18b0 <_ZN10CCameraHud4showEv+0x11c>
  3f1a14:	e5943010 	ldr	r3, [r4, #16]
  3f1a18:	e59330f0 	ldr	r3, [r3, #240]
  3f1a1c:	e1a00003 	mov	r0, r3
  3f1a20:	e5933000 	ldr	r3, [r3]
  3f1a24:	e1a0e00f 	mov	lr, pc
  3f1a28:	e593f014 	ldr	pc, [r3, #20]
  3f1a2c:	e1c420d8 	ldrd	r2, [r4, #8]
  3f1a30:	eaffff98 	b	3f1898 <_ZN10CCameraHud4showEv+0x104>
  3f1a34:	e5943010 	ldr	r3, [r4, #16]
  3f1a38:	e59330e4 	ldr	r3, [r3, #228]
  3f1a3c:	e1a00003 	mov	r0, r3
  3f1a40:	e5933000 	ldr	r3, [r3]
  3f1a44:	e1a0e00f 	mov	lr, pc
  3f1a48:	e593f014 	ldr	pc, [r3, #20]
  3f1a4c:	e1c420d8 	ldrd	r2, [r4, #8]
  3f1a50:	eaffff8a 	b	3f1880 <_ZN10CCameraHud4showEv+0xec>
  3f1a54:	e5943010 	ldr	r3, [r4, #16]
  3f1a58:	e59330d8 	ldr	r3, [r3, #216]
  3f1a5c:	e1a00003 	mov	r0, r3
  3f1a60:	e5933000 	ldr	r3, [r3]
  3f1a64:	e1a0e00f 	mov	lr, pc
  3f1a68:	e593f014 	ldr	pc, [r3, #20]
  3f1a6c:	e1c420d8 	ldrd	r2, [r4, #8]
  3f1a70:	eaffff7c 	b	3f1868 <_ZN10CCameraHud4showEv+0xd4>
  3f1a74:	e5943010 	ldr	r3, [r4, #16]
  3f1a78:	e59330d4 	ldr	r3, [r3, #212]
  3f1a7c:	e1a00003 	mov	r0, r3
  3f1a80:	e5933000 	ldr	r3, [r3]
  3f1a84:	e1a0e00f 	mov	lr, pc
  3f1a88:	e593f014 	ldr	pc, [r3, #20]
  3f1a8c:	e1c420d8 	ldrd	r2, [r4, #8]
  3f1a90:	eaffff6e 	b	3f1850 <_ZN10CCameraHud4showEv+0xbc>
  3f1a94:	e5943010 	ldr	r3, [r4, #16]
  3f1a98:	e59330cc 	ldr	r3, [r3, #204]
  3f1a9c:	e1a00003 	mov	r0, r3
  3f1aa0:	e5933000 	ldr	r3, [r3]
  3f1aa4:	e1a0e00f 	mov	lr, pc
  3f1aa8:	e593f014 	ldr	pc, [r3, #20]
  3f1aac:	e1c420d8 	ldrd	r2, [r4, #8]
  3f1ab0:	eaffff60 	b	3f1838 <_ZN10CCameraHud4showEv+0xa4>
  3f1ab4:	e5943010 	ldr	r3, [r4, #16]
  3f1ab8:	e59330c8 	ldr	r3, [r3, #200]
  3f1abc:	e1a00003 	mov	r0, r3
  3f1ac0:	e5933000 	ldr	r3, [r3]
  3f1ac4:	e1a0e00f 	mov	lr, pc
  3f1ac8:	e593f014 	ldr	pc, [r3, #20]
  3f1acc:	e1c420d8 	ldrd	r2, [r4, #8]
  3f1ad0:	eaffff52 	b	3f1820 <_ZN10CCameraHud4showEv+0x8c>
  3f1ad4:	e5943010 	ldr	r3, [r4, #16]
  3f1ad8:	e5933064 	ldr	r3, [r3, #100]
  3f1adc:	e1a00003 	mov	r0, r3
  3f1ae0:	e5933000 	ldr	r3, [r3]
  3f1ae4:	e1a0e00f 	mov	lr, pc
  3f1ae8:	e593f014 	ldr	pc, [r3, #20]
  3f1aec:	e1c420d8 	ldrd	r2, [r4, #8]
  3f1af0:	eaffff44 	b	3f1808 <_ZN10CCameraHud4showEv+0x74>
  3f1af4:	e5943010 	ldr	r3, [r4, #16]
  3f1af8:	e5933060 	ldr	r3, [r3, #96]
  3f1afc:	e1a00003 	mov	r0, r3
  3f1b00:	e5933000 	ldr	r3, [r3]
  3f1b04:	e1a0e00f 	mov	lr, pc
  3f1b08:	e593f014 	ldr	pc, [r3, #20]
  3f1b0c:	e1c420d8 	ldrd	r2, [r4, #8]
  3f1b10:	eaffff36 	b	3f17f0 <_ZN10CCameraHud4showEv+0x5c>
  3f1b14:	e5943010 	ldr	r3, [r4, #16]
  3f1b18:	e5933058 	ldr	r3, [r3, #88]
  3f1b1c:	e1a00003 	mov	r0, r3
  3f1b20:	e5933000 	ldr	r3, [r3]
  3f1b24:	e1a0e00f 	mov	lr, pc
  3f1b28:	e593f014 	ldr	pc, [r3, #20]
  3f1b2c:	e1c420d8 	ldrd	r2, [r4, #8]
  3f1b30:	eaffff28 	b	3f17d8 <_ZN10CCameraHud4showEv+0x44>
  3f1b34:	e5943010 	ldr	r3, [r4, #16]
  3f1b38:	e5933038 	ldr	r3, [r3, #56]
  3f1b3c:	e1a00003 	mov	r0, r3
  3f1b40:	e5933000 	ldr	r3, [r3]
  3f1b44:	e1a0e00f 	mov	lr, pc
  3f1b48:	e593f014 	ldr	pc, [r3, #20]
  3f1b4c:	e1c420d8 	ldrd	r2, [r4, #8]
  3f1b50:	eaffff1a 	b	3f17c0 <_ZN10CCameraHud4showEv+0x2c>
