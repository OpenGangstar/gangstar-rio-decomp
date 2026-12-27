/* _Z21NativeSetControlValueRKN7gameswf12FunctionCallE
 * NativeSetControlValue(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7837
 * Address: 0x005a01bc  Size: 0x13c
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 7837
 * Status: analysis listing
 */

005a01bc <_Z21NativeSetControlValueRKN7gameswf12FunctionCallE>:
  5a01bc:	e92d4030 	push	{r4, r5, lr}
  5a01c0:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5a01c4:	e1a05000 	mov	r5, r0
  5a01c8:	ebf7c20f 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5a01cc:	e595300c 	ldr	r3, [r5, #12]
  5a01d0:	e5933000 	ldr	r3, [r3]
  5a01d4:	e1a04000 	mov	r4, r0
  5a01d8:	e5950014 	ldr	r0, [r5, #20]
  5a01dc:	e0800080 	add	r0, r0, r0, lsl #1
  5a01e0:	e0830100 	add	r0, r3, r0, lsl #2
  5a01e4:	eb11e033 	bl	a182b8 <_ZNK7gameswf7ASValue8toNumberEv>
  5a01e8:	ec410b17 	vmov	d7, r0, r1
  5a01ec:	eefd7bc7 	ftosizd	s15, d7
  5a01f0:	ee173a90 	fmrs	r3, s15
  5a01f4:	edc47a17 	fsts	s15, [r4, #92]
  5a01f8:	e3530005 	cmp	r3, #5	; 0x5
  5a01fc:	908ff103 	addls	pc, pc, r3, lsl #2
  5a0200:	ea000016 	b	5a0260 <_Z21NativeSetControlValueRKN7gameswf12FunctionCallE+0xa4>
  5a0204:	ea000018 	b	5a026c <_Z21NativeSetControlValueRKN7gameswf12FunctionCallE+0xb0>
  5a0208:	ea00001e 	b	5a0288 <_Z21NativeSetControlValueRKN7gameswf12FunctionCallE+0xcc>
  5a020c:	ea000024 	b	5a02a4 <_Z21NativeSetControlValueRKN7gameswf12FunctionCallE+0xe8>
  5a0210:	ea00002a 	b	5a02c0 <_Z21NativeSetControlValueRKN7gameswf12FunctionCallE+0x104>
  5a0214:	ea000030 	b	5a02dc <_Z21NativeSetControlValueRKN7gameswf12FunctionCallE+0x120>
  5a0218:	eaffffff 	b	5a021c <_Z21NativeSetControlValueRKN7gameswf12FunctionCallE+0x60>
  5a021c:	ebf7aa35 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  5a0220:	e5941034 	ldr	r1, [r4, #52]
  5a0224:	ebf9fc39 	bl	41f310 <_ZN11CHudManager15setSteeringModeENS_12SteeringModeE>
  5a0228:	ebf7aa32 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  5a022c:	e5941054 	ldr	r1, [r4, #84]
  5a0230:	ebf9fcc9 	bl	41f55c <_ZN11CHudManager15setThrottleModeENS_12ThrottleModeE>
  5a0234:	e1a0000d 	mov	r0, sp
  5a0238:	e1a0400d 	mov	r4, sp
  5a023c:	ebfad5f7 	bl	455a20 <_ZN11PreferencesC1Ev>
  5a0240:	ebfadc20 	bl	4572c8 <_ZN11Preferences18GetDefaultFilenameEv>
  5a0244:	e1a01000 	mov	r1, r0
  5a0248:	e1a0000d 	mov	r0, sp
  5a024c:	ebfad621 	bl	455ad8 <_ZN11Preferences13SampleAndSaveEPKc>
  5a0250:	e1a0000d 	mov	r0, sp
  5a0254:	ebfad60b 	bl	455a88 <_ZN11PreferencesD1Ev>
  5a0258:	e28dd00c 	add	sp, sp, #12	; 0xc
  5a025c:	e8bd8030 	pop	{r4, r5, pc}
  5a0260:	e3e03000 	mvn	r3, #0	; 0x0
  5a0264:	e584305c 	str	r3, [r4, #92]
  5a0268:	eafffff1 	b	5a0234 <_Z21NativeSetControlValueRKN7gameswf12FunctionCallE+0x78>
  5a026c:	ebf7aa21 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  5a0270:	e594103c 	ldr	r1, [r4, #60]
  5a0274:	ebf9fc25 	bl	41f310 <_ZN11CHudManager15setSteeringModeENS_12SteeringModeE>
  5a0278:	ebf7aa1e 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  5a027c:	e5941054 	ldr	r1, [r4, #84]
  5a0280:	ebf9fcb5 	bl	41f55c <_ZN11CHudManager15setThrottleModeENS_12ThrottleModeE>
  5a0284:	eaffffea 	b	5a0234 <_Z21NativeSetControlValueRKN7gameswf12FunctionCallE+0x78>
  5a0288:	ebf7aa1a 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  5a028c:	e594103c 	ldr	r1, [r4, #60]
  5a0290:	ebf9fc1e 	bl	41f310 <_ZN11CHudManager15setSteeringModeENS_12SteeringModeE>
  5a0294:	ebf7aa17 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  5a0298:	e594104c 	ldr	r1, [r4, #76]
  5a029c:	ebf9fcae 	bl	41f55c <_ZN11CHudManager15setThrottleModeENS_12ThrottleModeE>
  5a02a0:	eaffffe3 	b	5a0234 <_Z21NativeSetControlValueRKN7gameswf12FunctionCallE+0x78>
  5a02a4:	ebf7aa13 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  5a02a8:	e5941044 	ldr	r1, [r4, #68]
  5a02ac:	ebf9fc17 	bl	41f310 <_ZN11CHudManager15setSteeringModeENS_12SteeringModeE>
  5a02b0:	ebf7aa10 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  5a02b4:	e5941054 	ldr	r1, [r4, #84]
  5a02b8:	ebf9fca7 	bl	41f55c <_ZN11CHudManager15setThrottleModeENS_12ThrottleModeE>
  5a02bc:	eaffffdc 	b	5a0234 <_Z21NativeSetControlValueRKN7gameswf12FunctionCallE+0x78>
  5a02c0:	ebf7aa0c 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  5a02c4:	e5941044 	ldr	r1, [r4, #68]
  5a02c8:	ebf9fc10 	bl	41f310 <_ZN11CHudManager15setSteeringModeENS_12SteeringModeE>
  5a02cc:	ebf7aa09 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  5a02d0:	e594104c 	ldr	r1, [r4, #76]
  5a02d4:	ebf9fca0 	bl	41f55c <_ZN11CHudManager15setThrottleModeENS_12ThrottleModeE>
  5a02d8:	eaffffd5 	b	5a0234 <_Z21NativeSetControlValueRKN7gameswf12FunctionCallE+0x78>
  5a02dc:	ebf7aa05 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  5a02e0:	e5941034 	ldr	r1, [r4, #52]
  5a02e4:	ebf9fc09 	bl	41f310 <_ZN11CHudManager15setSteeringModeENS_12SteeringModeE>
  5a02e8:	ebf7aa02 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  5a02ec:	e594104c 	ldr	r1, [r4, #76]
  5a02f0:	ebf9fc99 	bl	41f55c <_ZN11CHudManager15setThrottleModeENS_12ThrottleModeE>
  5a02f4:	eaffffce 	b	5a0234 <_Z21NativeSetControlValueRKN7gameswf12FunctionCallE+0x78>
