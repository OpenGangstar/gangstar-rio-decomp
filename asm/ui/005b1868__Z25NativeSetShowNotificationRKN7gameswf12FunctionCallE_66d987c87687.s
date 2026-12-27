/* _Z25NativeSetShowNotificationRKN7gameswf12FunctionCallE
 * NativeSetShowNotification(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7821
 * Address: 0x005b1868  Size: 0xa0
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 7821
 * Status: analysis listing
 */

005b1868 <_Z25NativeSetShowNotificationRKN7gameswf12FunctionCallE>:
  5b1868:	e92d4010 	push	{r4, lr}
  5b186c:	e24dd008 	sub	sp, sp, #8	; 0x8
  5b1870:	e1a0000d 	mov	r0, sp
  5b1874:	e1a0400d 	mov	r4, sp
  5b1878:	ebfa9068 	bl	455a20 <_ZN11PreferencesC1Ev>
  5b187c:	ebf77c62 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5b1880:	e5d030cc 	ldrb	r3, [r0, #204]
  5b1884:	e2233001 	eor	r3, r3, #1	; 0x1
  5b1888:	e5c030cc 	strb	r3, [r0, #204]
  5b188c:	ebfa968d 	bl	4572c8 <_ZN11Preferences18GetDefaultFilenameEv>
  5b1890:	e1a01000 	mov	r1, r0
  5b1894:	e1a0000d 	mov	r0, sp
  5b1898:	ebfa908e 	bl	455ad8 <_ZN11Preferences13SampleAndSaveEPKc>
  5b189c:	ebf77c5a 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5b18a0:	e5d030cc 	ldrb	r3, [r0, #204]
  5b18a4:	e3530000 	cmp	r3, #0	; 0x0
  5b18a8:	1a00000b 	bne	5b18dc <_Z25NativeSetShowNotificationRKN7gameswf12FunctionCallE+0x74>
  5b18ac:	eb19fcdb 	bl	c30c20 <_ZN4glot15TrackingManager11GetInstanceEv>
  5b18b0:	e59f3048 	ldr	r3, [pc, #72]	; 5b1900 <_Z25NativeSetShowNotificationRKN7gameswf12FunctionCallE+0x98>
  5b18b4:	e30613bd 	movw	r1, #25533	; 0x63bd
  5b18b8:	e79f3003 	ldr	r3, [pc, r3]
  5b18bc:	e5933000 	ldr	r3, [r3]
  5b18c0:	e593267c 	ldr	r2, [r3, #1660]
  5b18c4:	e2822001 	add	r2, r2, #1	; 0x1
  5b18c8:	eb0010a9 	bl	5b5b74 <_ZNSt6vectorISbIcSt11char_traitsIcE13GameAllocatorIcEES2_IS4_EE13_M_insert_auxEN9__gnu_cxx17__normal_iteratorIPS4_S6_EERKS4_+0x2c50>
  5b18cc:	e1a0000d 	mov	r0, sp
  5b18d0:	ebfa906c 	bl	455a88 <_ZN11PreferencesD1Ev>
  5b18d4:	e28dd008 	add	sp, sp, #8	; 0x8
  5b18d8:	e8bd8010 	pop	{r4, pc}
  5b18dc:	eb19fccf 	bl	c30c20 <_ZN4glot15TrackingManager11GetInstanceEv>
  5b18e0:	e59f301c 	ldr	r3, [pc, #28]	; 5b1904 <_Z25NativeSetShowNotificationRKN7gameswf12FunctionCallE+0x9c>
  5b18e4:	e30613bc 	movw	r1, #25532	; 0x63bc
  5b18e8:	e79f3003 	ldr	r3, [pc, r3]
  5b18ec:	e5933000 	ldr	r3, [r3]
  5b18f0:	e593267c 	ldr	r2, [r3, #1660]
  5b18f4:	e2822001 	add	r2, r2, #1	; 0x1
  5b18f8:	eb00109d 	bl	5b5b74 <_ZNSt6vectorISbIcSt11char_traitsIcE13GameAllocatorIcEES2_IS4_EE13_M_insert_auxEN9__gnu_cxx17__normal_iteratorIPS4_S6_EERKS4_+0x2c50>
  5b18fc:	eafffff2 	b	5b18cc <_Z25NativeSetShowNotificationRKN7gameswf12FunctionCallE+0x64>
  5b1900:	008d7334 	.word	0x008d7334
  5b1904:	008d7304 	.word	0x008d7304
