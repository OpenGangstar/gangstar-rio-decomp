/* _Z18NativeCallFacebookRKN7gameswf12FunctionCallE
 * NativeCallFacebook(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23892
 * Address: 0x005af7c0  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 23892
 * Status: analysis listing
 */

005af7c0 <_Z18NativeCallFacebookRKN7gameswf12FunctionCallE>:
  5af7c0:	e59f0030 	ldr	r0, [pc, #48]	; 5af7f8 <_Z18NativeCallFacebookRKN7gameswf12FunctionCallE+0x38>
  5af7c4:	e92d4010 	push	{r4, lr}
  5af7c8:	e08f0000 	add	r0, pc, r0
  5af7cc:	ebf703fd 	bl	3707c8 <_ZN3glf11GlobalsBaseD1Ev-0xd80>
  5af7d0:	eb1a0512 	bl	c30c20 <_ZN4glot15TrackingManager11GetInstanceEv>
  5af7d4:	e59f3020 	ldr	r3, [pc, #32]	; 5af7fc <_Z18NativeCallFacebookRKN7gameswf12FunctionCallE+0x3c>
  5af7d8:	e30213d1 	movw	r1, #9169	; 0x23d1
  5af7dc:	e79f3003 	ldr	r3, [pc, r3]
  5af7e0:	e5933000 	ldr	r3, [r3]
  5af7e4:	e593267c 	ldr	r2, [r3, #1660]
  5af7e8:	e2822001 	add	r2, r2, #1	; 0x1
  5af7ec:	eb001572 	bl	5b4dbc <_ZNSt6vectorISbIcSt11char_traitsIcE13GameAllocatorIcEES2_IS4_EE13_M_insert_auxEN9__gnu_cxx17__normal_iteratorIPS4_S6_EERKS4_+0x1e98>
  5af7f0:	e8bd4010 	pop	{r4, lr}
  5af7f4:	eaf70a3b 	b	3720e8 <_ZN3glf21AndroidLaunchFacebookEv>
  5af7f8:	007a0c28 	.word	0x007a0c28
  5af7fc:	008d9410 	.word	0x008d9410
