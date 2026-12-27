/* _Z17getMacAddressListRSt6vectorISt4pairISsSsESaIS1_EE
 * getMacAddressList(std::vector<std::pair<std::basic_string<char, std::char_traits<char>, std::allocator<char> >, std::basic_string<char, std::char_traits<char>, std::allocator<char> > >, std::allocator<std::pair<std::basic_string<char, std::char_traits<char>, std::allocator<char> >, std::basic_string<char, std::char_traits<char>, std::allocator<char> > > > >&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26990
 * Address: 0x0038f144  Size: 0x19c
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:getMacAddressList
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 26990
 * Status: analysis listing
 */

0038f144 <_Z17getMacAddressListRSt6vectorISt4pairISsSsESaIS1_EE>:
  38f144:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  38f148:	e590a000 	ldr	sl, [r0]
  38f14c:	e5908004 	ldr	r8, [r0, #4]
  38f150:	e24dd034 	sub	sp, sp, #52	; 0x34
  38f154:	e1a04000 	mov	r4, r0
  38f158:	e15a0008 	cmp	sl, r8
  38f15c:	0a00000f 	beq	38f1a0 <_Z17getMacAddressListRSt6vectorISt4pairISsSsESaIS1_EE+0x5c>
  38f160:	e59f316c 	ldr	r3, [pc, #364]	; 38f2d4 <_Z17getMacAddressListRSt6vectorISt4pairISsSsESaIS1_EE+0x190>
  38f164:	e1a0500a 	mov	r5, sl
  38f168:	e28db024 	add	fp, sp, #36	; 0x24
  38f16c:	e28d9020 	add	r9, sp, #32	; 0x20
  38f170:	e79f6003 	ldr	r6, [pc, r3]
  38f174:	e5957004 	ldr	r7, [r5, #4]
  38f178:	e247700c 	sub	r7, r7, #12	; 0xc
  38f17c:	e1570006 	cmp	r7, r6
  38f180:	1a000041 	bne	38f28c <_Z17getMacAddressListRSt6vectorISt4pairISsSsESaIS1_EE+0x148>
  38f184:	e5957000 	ldr	r7, [r5]
  38f188:	e2855008 	add	r5, r5, #8	; 0x8
  38f18c:	e247700c 	sub	r7, r7, #12	; 0xc
  38f190:	e1570006 	cmp	r7, r6
  38f194:	1a000045 	bne	38f2b0 <_Z17getMacAddressListRSt6vectorISt4pairISsSsESaIS1_EE+0x16c>
  38f198:	e1580005 	cmp	r8, r5
  38f19c:	1afffff4 	bne	38f174 <_Z17getMacAddressListRSt6vectorISt4pairISsSsESaIS1_EE+0x30>
  38f1a0:	e59f1130 	ldr	r1, [pc, #304]	; 38f2d8 <_Z17getMacAddressListRSt6vectorISt4pairISsSsESaIS1_EE+0x194>
  38f1a4:	e28d700c 	add	r7, sp, #12	; 0xc
  38f1a8:	e28d202c 	add	r2, sp, #44	; 0x2c
  38f1ac:	e584a004 	str	sl, [r4, #4]
  38f1b0:	e08f1001 	add	r1, pc, r1
  38f1b4:	e1a00007 	mov	r0, r7
  38f1b8:	eb237dd7 	bl	c6e91c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x367e0>
  38f1bc:	e59f1118 	ldr	r1, [pc, #280]	; 38f2dc <_Z17getMacAddressListRSt6vectorISt4pairISsSsESaIS1_EE+0x198>
  38f1c0:	e28d6008 	add	r6, sp, #8	; 0x8
  38f1c4:	e28d2028 	add	r2, sp, #40	; 0x28
  38f1c8:	e08f1001 	add	r1, pc, r1
  38f1cc:	e1a00006 	mov	r0, r6
  38f1d0:	eb237dd1 	bl	c6e91c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x367e0>
  38f1d4:	e28d8004 	add	r8, sp, #4	; 0x4
  38f1d8:	e1a01007 	mov	r1, r7
  38f1dc:	e1a0000d 	mov	r0, sp
  38f1e0:	eb2380f5 	bl	c6f5bc <_ZN4glot18TrackingConnection8sendDataEbPKc+0x37480>
  38f1e4:	e1a01006 	mov	r1, r6
  38f1e8:	e1a00008 	mov	r0, r8
  38f1ec:	e1a0500d 	mov	r5, sp
  38f1f0:	eb2380f1 	bl	c6f5bc <_ZN4glot18TrackingConnection8sendDataEbPKc+0x37480>
  38f1f4:	e5946004 	ldr	r6, [r4, #4]
  38f1f8:	e5943008 	ldr	r3, [r4, #8]
  38f1fc:	e1560003 	cmp	r6, r3
  38f200:	0a00001c 	beq	38f278 <_Z17getMacAddressListRSt6vectorISt4pairISsSsESaIS1_EE+0x134>
  38f204:	e3560000 	cmp	r6, #0	; 0x0
  38f208:	0a000006 	beq	38f228 <_Z17getMacAddressListRSt6vectorISt4pairISsSsESaIS1_EE+0xe4>
  38f20c:	e1a0100d 	mov	r1, sp
  38f210:	e1a00006 	mov	r0, r6
  38f214:	eb2380e8 	bl	c6f5bc <_ZN4glot18TrackingConnection8sendDataEbPKc+0x37480>
  38f218:	e2860004 	add	r0, r6, #4	; 0x4
  38f21c:	e1a01008 	mov	r1, r8
  38f220:	eb2380e5 	bl	c6f5bc <_ZN4glot18TrackingConnection8sendDataEbPKc+0x37480>
  38f224:	e5946004 	ldr	r6, [r4, #4]
  38f228:	e2866008 	add	r6, r6, #8	; 0x8
  38f22c:	e5846004 	str	r6, [r4, #4]
  38f230:	e59d0004 	ldr	r0, [sp, #4]
  38f234:	e28d101c 	add	r1, sp, #28	; 0x1c
  38f238:	e240000c 	sub	r0, r0, #12	; 0xc
  38f23c:	eb237b4d 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  38f240:	e59d0000 	ldr	r0, [sp]
  38f244:	e28d1018 	add	r1, sp, #24	; 0x18
  38f248:	e240000c 	sub	r0, r0, #12	; 0xc
  38f24c:	eb237b49 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  38f250:	e59d0008 	ldr	r0, [sp, #8]
  38f254:	e28d1014 	add	r1, sp, #20	; 0x14
  38f258:	e240000c 	sub	r0, r0, #12	; 0xc
  38f25c:	eb237b45 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  38f260:	e59d000c 	ldr	r0, [sp, #12]
  38f264:	e28d1010 	add	r1, sp, #16	; 0x10
  38f268:	e240000c 	sub	r0, r0, #12	; 0xc
  38f26c:	eb237b41 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  38f270:	e28dd034 	add	sp, sp, #52	; 0x34
  38f274:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  38f278:	e1a00004 	mov	r0, r4
  38f27c:	e1a01006 	mov	r1, r6
  38f280:	e1a0200d 	mov	r2, sp
  38f284:	eb01d798 	bl	4050ec <_ZNSt6vectorISt4pairISsSsESaIS1_EE13_M_insert_auxEN9__gnu_cxx17__normal_iteratorIPS1_S3_EERKS1_>
  38f288:	eaffffe8 	b	38f230 <_Z17getMacAddressListRSt6vectorISt4pairISsSsESaIS1_EE+0xec>
  38f28c:	e3e01000 	mvn	r1, #0	; 0x0
  38f290:	e2870008 	add	r0, r7, #8	; 0x8
  38f294:	eb23d311 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  38f298:	e3500000 	cmp	r0, #0	; 0x0
  38f29c:	caffffb8 	bgt	38f184 <_Z17getMacAddressListRSt6vectorISt4pairISsSsESaIS1_EE+0x40>
  38f2a0:	e1a00007 	mov	r0, r7
  38f2a4:	e1a0100b 	mov	r1, fp
  38f2a8:	eb237b31 	bl	c6df74 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e38>
  38f2ac:	eaffffb4 	b	38f184 <_Z17getMacAddressListRSt6vectorISt4pairISsSsESaIS1_EE+0x40>
  38f2b0:	e3e01000 	mvn	r1, #0	; 0x0
  38f2b4:	e2870008 	add	r0, r7, #8	; 0x8
  38f2b8:	eb23d308 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  38f2bc:	e3500000 	cmp	r0, #0	; 0x0
  38f2c0:	caffffb4 	bgt	38f198 <_Z17getMacAddressListRSt6vectorISt4pairISsSsESaIS1_EE+0x54>
  38f2c4:	e1a00007 	mov	r0, r7
  38f2c8:	e1a01009 	mov	r1, r9
  38f2cc:	eb237b28 	bl	c6df74 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e38>
  38f2d0:	eaffffb0 	b	38f198 <_Z17getMacAddressListRSt6vectorISt4pairISsSsESaIS1_EE+0x54>
  38f2d4:	00afae80 	.word	0x00afae80
  38f2d8:	0099ace0 	.word	0x0099ace0
  38f2dc:	0099accc 	.word	0x0099accc
