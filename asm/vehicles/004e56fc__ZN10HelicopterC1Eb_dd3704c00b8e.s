/* _ZN10HelicopterC1Eb
 * Helicopter::Helicopter(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2094
 * Address: 0x004e56fc  Size: 0x31c
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Helicopter; source candidate from embedded path
 * Source file candidate: Helicopter.cpp
 * Section: .text
 * Alias symbol indices: 2094
 * Status: analysis listing
 */

004e56fc <_ZN10HelicopterC1Eb>:
  4e56fc:	e92d4370 	push	{r4, r5, r6, r8, r9, lr}
  4e5700:	ed2d8b02 	vstmdb	sp!, {d8}
  4e5704:	e59f62f8 	ldr	r6, [pc, #760]	; 4e5a04 <_ZN10HelicopterC1Eb+0x308>
  4e5708:	ed9f8abb 	flds	s16, [pc, #748]
  4e570c:	e1a04000 	mov	r4, r0
  4e5710:	eb04d1ad 	bl	619dcc <_ZN7VehicleC2Eb>
  4e5714:	e59f32ec 	ldr	r3, [pc, #748]	; 4e5a08 <_ZN10HelicopterC1Eb+0x30c>
  4e5718:	e08f6006 	add	r6, pc, r6
  4e571c:	e59f12e8 	ldr	r1, [pc, #744]	; 4e5a0c <_ZN10HelicopterC1Eb+0x310>
  4e5720:	e3e08000 	mvn	r8, #0	; 0x0
  4e5724:	e3e09000 	mvn	r9, #0	; 0x0
  4e5728:	e59fc2e0 	ldr	ip, [pc, #736]	; 4e5a10 <_ZN10HelicopterC1Eb+0x314>
  4e572c:	e7963003 	ldr	r3, [r6, r3]
  4e5730:	e3a05000 	mov	r5, #0	; 0x0
  4e5734:	e7961001 	ldr	r1, [r6, r1]
  4e5738:	ee18ea10 	fmrs	lr, s16
  4e573c:	e2832f79 	add	r2, r3, #484	; 0x1e4
  4e5740:	e5842004 	str	r2, [r4, #4]
  4e5744:	ee182a10 	fmrs	r2, s16
  4e5748:	e584281c 	str	r2, [r4, #2076]
  4e574c:	e5842820 	str	r2, [r4, #2080]
  4e5750:	e3002898 	movw	r2, #2200	; 0x898
  4e5754:	e2811008 	add	r1, r1, #8	; 0x8
  4e5758:	e5841840 	str	r1, [r4, #2112]
  4e575c:	e5841868 	str	r1, [r4, #2152]
  4e5760:	e2833008 	add	r3, r3, #8	; 0x8
  4e5764:	e18480f2 	strd	r8, [r4, r2]
  4e5768:	e3002848 	movw	r2, #2120	; 0x848
  4e576c:	eddf7aa3 	flds	s15, [pc, #652]
  4e5770:	e3a00d05 	mov	r0, #320	; 0x140
  4e5774:	e18480f2 	strd	r8, [r4, r2]
  4e5778:	e3a02052 	mov	r2, #82	; 0x52
  4e577c:	e5843000 	str	r3, [r4]
  4e5780:	e3a03e87 	mov	r3, #2160	; 0x870
  4e5784:	e18480f3 	strd	r8, [r4, r3]
  4e5788:	e3a03002 	mov	r3, #2	; 0x2
  4e578c:	e584e82c 	str	lr, [r4, #2092]
  4e5790:	e584e830 	str	lr, [r4, #2096]
  4e5794:	e584e834 	str	lr, [r4, #2100]
  4e5798:	e584e83c 	str	lr, [r4, #2108]
  4e579c:	e5845824 	str	r5, [r4, #2084]
  4e57a0:	e5845828 	str	r5, [r4, #2088]
  4e57a4:	e5845838 	str	r5, [r4, #2104]
  4e57a8:	e5845850 	str	r5, [r4, #2128]
  4e57ac:	e5845854 	str	r5, [r4, #2132]
  4e57b0:	e5845858 	str	r5, [r4, #2136]
  4e57b4:	e584585c 	str	r5, [r4, #2140]
  4e57b8:	e5845860 	str	r5, [r4, #2144]
  4e57bc:	e5845878 	str	r5, [r4, #2168]
  4e57c0:	e584587c 	str	r5, [r4, #2172]
  4e57c4:	e5845880 	str	r5, [r4, #2176]
  4e57c8:	e5845884 	str	r5, [r4, #2180]
  4e57cc:	e5845888 	str	r5, [r4, #2184]
  4e57d0:	e58458a0 	str	r5, [r4, #2208]
  4e57d4:	e58458a4 	str	r5, [r4, #2212]
  4e57d8:	e58458a8 	str	r5, [r4, #2216]
  4e57dc:	e58458ac 	str	r5, [r4, #2220]
  4e57e0:	e58458b0 	str	r5, [r4, #2224]
  4e57e4:	e5841890 	str	r1, [r4, #2192]
  4e57e8:	ee171a90 	fmrs	r1, s15
  4e57ec:	e796c00c 	ldr	ip, [r6, ip]
  4e57f0:	e58418b8 	str	r1, [r4, #2232]
  4e57f4:	e3a01004 	mov	r1, #4	; 0x4
  4e57f8:	e58412dc 	str	r1, [r4, #732]
  4e57fc:	e28cc00c 	add	ip, ip, #12	; 0xc
  4e5800:	e59f120c 	ldr	r1, [pc, #524]	; 4e5a14 <_ZN10HelicopterC1Eb+0x318>
  4e5804:	e584c8c4 	str	ip, [r4, #2244]
  4e5808:	e08f1001 	add	r1, pc, r1
  4e580c:	e584c8c0 	str	ip, [r4, #2240]
  4e5810:	e584e8cc 	str	lr, [r4, #2252]
  4e5814:	e5c45324 	strb	r5, [r4, #804]
  4e5818:	ebfa9aa3 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4e581c:	e28030f0 	add	r3, r0, #240	; 0xf0
  4e5820:	e2801050 	add	r1, r0, #80	; 0x50
  4e5824:	e28020a0 	add	r2, r0, #160	; 0xa0
  4e5828:	e5805000 	str	r5, [r0]
  4e582c:	e5805004 	str	r5, [r0, #4]
  4e5830:	ed808a03 	fsts	s16, [r0, #12]
  4e5834:	e5c05008 	strb	r5, [r0, #8]
  4e5838:	ed808a04 	fsts	s16, [r0, #16]
  4e583c:	ed808a05 	fsts	s16, [r0, #20]
  4e5840:	ed808a06 	fsts	s16, [r0, #24]
  4e5844:	ed808a07 	fsts	s16, [r0, #28]
  4e5848:	ed808a08 	fsts	s16, [r0, #32]
  4e584c:	ed808a09 	fsts	s16, [r0, #36]
  4e5850:	ed808a0a 	fsts	s16, [r0, #40]
  4e5854:	ed808a0b 	fsts	s16, [r0, #44]
  4e5858:	ed808a0c 	fsts	s16, [r0, #48]
  4e585c:	e5c05034 	strb	r5, [r0, #52]
  4e5860:	ed808a0e 	fsts	s16, [r0, #56]
  4e5864:	ed808a0f 	fsts	s16, [r0, #60]
  4e5868:	ed808a10 	fsts	s16, [r0, #64]
  4e586c:	e5805044 	str	r5, [r0, #68]
  4e5870:	ed808a13 	fsts	s16, [r0, #76]
  4e5874:	e5c05048 	strb	r5, [r0, #72]
  4e5878:	e5805050 	str	r5, [r0, #80]
  4e587c:	ed818a03 	fsts	s16, [r1, #12]
  4e5880:	e5815004 	str	r5, [r1, #4]
  4e5884:	ed818a04 	fsts	s16, [r1, #16]
  4e5888:	e5c15008 	strb	r5, [r1, #8]
  4e588c:	ed818a05 	fsts	s16, [r1, #20]
  4e5890:	ed818a06 	fsts	s16, [r1, #24]
  4e5894:	ed818a07 	fsts	s16, [r1, #28]
  4e5898:	ed818a08 	fsts	s16, [r1, #32]
  4e589c:	ed818a09 	fsts	s16, [r1, #36]
  4e58a0:	ed818a0a 	fsts	s16, [r1, #40]
  4e58a4:	ed818a0b 	fsts	s16, [r1, #44]
  4e58a8:	ed818a0c 	fsts	s16, [r1, #48]
  4e58ac:	e5c15034 	strb	r5, [r1, #52]
  4e58b0:	ed818a13 	fsts	s16, [r1, #76]
  4e58b4:	ed818a0e 	fsts	s16, [r1, #56]
  4e58b8:	ed818a0f 	fsts	s16, [r1, #60]
  4e58bc:	ed818a10 	fsts	s16, [r1, #64]
  4e58c0:	e5815044 	str	r5, [r1, #68]
  4e58c4:	e5c15048 	strb	r5, [r1, #72]
  4e58c8:	e58050a0 	str	r5, [r0, #160]
  4e58cc:	ed828a13 	fsts	s16, [r2, #76]
  4e58d0:	e5825004 	str	r5, [r2, #4]
  4e58d4:	ed828a03 	fsts	s16, [r2, #12]
  4e58d8:	e5c25008 	strb	r5, [r2, #8]
  4e58dc:	ed828a04 	fsts	s16, [r2, #16]
  4e58e0:	ed828a05 	fsts	s16, [r2, #20]
  4e58e4:	ed828a06 	fsts	s16, [r2, #24]
  4e58e8:	ed828a07 	fsts	s16, [r2, #28]
  4e58ec:	ed828a08 	fsts	s16, [r2, #32]
  4e58f0:	ed828a09 	fsts	s16, [r2, #36]
  4e58f4:	ed828a0a 	fsts	s16, [r2, #40]
  4e58f8:	ed828a0b 	fsts	s16, [r2, #44]
  4e58fc:	ed828a0c 	fsts	s16, [r2, #48]
  4e5900:	e5c25034 	strb	r5, [r2, #52]
  4e5904:	ed828a0e 	fsts	s16, [r2, #56]
  4e5908:	ed828a0f 	fsts	s16, [r2, #60]
  4e590c:	ed828a10 	fsts	s16, [r2, #64]
  4e5910:	e5825044 	str	r5, [r2, #68]
  4e5914:	e5c25048 	strb	r5, [r2, #72]
  4e5918:	e58050f0 	str	r5, [r0, #240]
  4e591c:	ed838a03 	fsts	s16, [r3, #12]
  4e5920:	e5835004 	str	r5, [r3, #4]
  4e5924:	ed838a04 	fsts	s16, [r3, #16]
  4e5928:	e5c35008 	strb	r5, [r3, #8]
  4e592c:	ed838a05 	fsts	s16, [r3, #20]
  4e5930:	ed838a06 	fsts	s16, [r3, #24]
  4e5934:	ed838a07 	fsts	s16, [r3, #28]
  4e5938:	ed838a13 	fsts	s16, [r3, #76]
  4e593c:	ed838a08 	fsts	s16, [r3, #32]
  4e5940:	ed838a09 	fsts	s16, [r3, #36]
  4e5944:	ed838a0a 	fsts	s16, [r3, #40]
  4e5948:	ed838a0b 	fsts	s16, [r3, #44]
  4e594c:	ed838a0c 	fsts	s16, [r3, #48]
  4e5950:	e5c35034 	strb	r5, [r3, #52]
  4e5954:	ed838a0e 	fsts	s16, [r3, #56]
  4e5958:	ed838a0f 	fsts	s16, [r3, #60]
  4e595c:	ed838a10 	fsts	s16, [r3, #64]
  4e5960:	e5835044 	str	r5, [r3, #68]
  4e5964:	e5c35048 	strb	r5, [r3, #72]
  4e5968:	e59432dc 	ldr	r3, [r4, #732]
  4e596c:	e58402e0 	str	r0, [r4, #736]
  4e5970:	e1530005 	cmp	r3, r5
  4e5974:	da00001d 	ble	4e59f0 <_ZN10HelicopterC1Eb+0x2f4>
  4e5978:	e1a01005 	mov	r1, r5
  4e597c:	e1a02005 	mov	r2, r5
  4e5980:	ea000000 	b	4e5988 <_ZN10HelicopterC1Eb+0x28c>
  4e5984:	e59402e0 	ldr	r0, [r4, #736]
  4e5988:	e0803005 	add	r3, r0, r5
  4e598c:	e7802005 	str	r2, [r0, r5]
  4e5990:	ed838a13 	fsts	s16, [r3, #76]
  4e5994:	ed838a03 	fsts	s16, [r3, #12]
  4e5998:	e5832004 	str	r2, [r3, #4]
  4e599c:	ed838a04 	fsts	s16, [r3, #16]
  4e59a0:	e5c32008 	strb	r2, [r3, #8]
  4e59a4:	ed838a05 	fsts	s16, [r3, #20]
  4e59a8:	ed838a06 	fsts	s16, [r3, #24]
  4e59ac:	ed838a07 	fsts	s16, [r3, #28]
  4e59b0:	ed838a08 	fsts	s16, [r3, #32]
  4e59b4:	ed838a09 	fsts	s16, [r3, #36]
  4e59b8:	ed838a0a 	fsts	s16, [r3, #40]
  4e59bc:	ed838a0b 	fsts	s16, [r3, #44]
  4e59c0:	ed838a0c 	fsts	s16, [r3, #48]
  4e59c4:	e5c32034 	strb	r2, [r3, #52]
  4e59c8:	ed838a10 	fsts	s16, [r3, #64]
  4e59cc:	ed838a0f 	fsts	s16, [r3, #60]
  4e59d0:	ed838a0e 	fsts	s16, [r3, #56]
  4e59d4:	e5832044 	str	r2, [r3, #68]
  4e59d8:	e5c32048 	strb	r2, [r3, #72]
  4e59dc:	e2811001 	add	r1, r1, #1	; 0x1
  4e59e0:	e59432dc 	ldr	r3, [r4, #732]
  4e59e4:	e2855050 	add	r5, r5, #80	; 0x50
  4e59e8:	e1530001 	cmp	r3, r1
  4e59ec:	caffffe4 	bgt	4e5984 <_ZN10HelicopterC1Eb+0x288>
  4e59f0:	e1a00004 	mov	r0, r4
  4e59f4:	ecbd8b02 	vldmia	sp!, {d8}
  4e59f8:	e8bd8370 	pop	{r4, r5, r6, r8, r9, pc}
  4e59fc:	00000000 	.word	0x00000000
  4e5a00:	3cf5c28f 	.word	0x3cf5c28f
  4e5a04:	0099fd8c 	.word	0x0099fd8c
  4e5a08:	00000a80 	.word	0x00000a80
  4e5a0c:	00002e28 	.word	0x00002e28
  4e5a10:	000041b8 	.word	0x000041b8
  4e5a14:	0085e178 	.word	0x0085e178
