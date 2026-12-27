/* _Z28NativeGetPreviousCalibrationRKN7gameswf12FunctionCallE
 * NativeGetPreviousCalibration(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22351
 * Address: 0x005b01e0  Size: 0xb0
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 22351
 * Status: analysis listing
 */

005b01e0 <_Z28NativeGetPreviousCalibrationRKN7gameswf12FunctionCallE>:
  5b01e0:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  5b01e4:	e24dd0d4 	sub	sp, sp, #212	; 0xd4
  5b01e8:	e1a07000 	mov	r7, r0
  5b01ec:	e59f4090 	ldr	r4, [pc, #144]	; 5b0284 <_Z28NativeGetPreviousCalibrationRKN7gameswf12FunctionCallE+0xa4>
  5b01f0:	e1a0000d 	mov	r0, sp
  5b01f4:	e28d60bc 	add	r6, sp, #188	; 0xbc
  5b01f8:	eb001d35 	bl	5b76d4 <_ZNSt6vectorISbIcSt11char_traitsIcE13GameAllocatorIcEES2_IS4_EE13_M_insert_auxEN9__gnu_cxx17__normal_iteratorIPS4_S6_EERKS4_+0x47b0>
  5b01fc:	e59f3084 	ldr	r3, [pc, #132]	; 5b0288 <_Z28NativeGetPreviousCalibrationRKN7gameswf12FunctionCallE+0xa8>
  5b0200:	e08f4004 	add	r4, pc, r4
  5b0204:	e28d0008 	add	r0, sp, #8	; 0x8
  5b0208:	e1a0500d 	mov	r5, sp
  5b020c:	e7943003 	ldr	r3, [r4, r3]
  5b0210:	e5931000 	ldr	r1, [r3]
  5b0214:	eb1ad632 	bl	c65ae4 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2d9a8>
  5b0218:	e59f306c 	ldr	r3, [pc, #108]	; 5b028c <_Z28NativeGetPreviousCalibrationRKN7gameswf12FunctionCallE+0xac>
  5b021c:	e28d10d0 	add	r1, sp, #208	; 0xd0
  5b0220:	e1a0000d 	mov	r0, sp
  5b0224:	e7943003 	ldr	r3, [r4, r3]
  5b0228:	e283300c 	add	r3, r3, #12	; 0xc
  5b022c:	e5213008 	str	r3, [r1, #-8]!
  5b0230:	eb000a28 	bl	5b2ad8 <_ZStrsIcSt11char_traitsIcE13GameAllocatorIcEERSt13basic_istreamIT_T0_ES8_RSbIS5_S6_T1_E>
  5b0234:	e5974000 	ldr	r4, [r7]
  5b0238:	e1a00006 	mov	r0, r6
  5b023c:	e59d10c8 	ldr	r1, [sp, #200]
  5b0240:	e3a03000 	mov	r3, #0	; 0x0
  5b0244:	e5cd30bd 	strb	r3, [sp, #189]
  5b0248:	e5cd30bc 	strb	r3, [sp, #188]
  5b024c:	eb11a416 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  5b0250:	e1a01006 	mov	r1, r6
  5b0254:	e1a00004 	mov	r0, r4
  5b0258:	eb11a0bf 	bl	a1855c <_ZN7gameswf7ASValueaSERKS0_>
  5b025c:	e1a00006 	mov	r0, r6
  5b0260:	eb11a198 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5b0264:	e59d00c8 	ldr	r0, [sp, #200]
  5b0268:	e28d10cc 	add	r1, sp, #204	; 0xcc
  5b026c:	e240000c 	sub	r0, r0, #12	; 0xc
  5b0270:	ebf9537a 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  5b0274:	e1a0000d 	mov	r0, sp
  5b0278:	eb1ae578 	bl	c69860 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x31724>
  5b027c:	e28dd0d4 	add	sp, sp, #212	; 0xd4
  5b0280:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  5b0284:	008d52a4 	.word	0x008d52a4
  5b0288:	00003750 	.word	0x00003750
  5b028c:	000041b8 	.word	0x000041b8
