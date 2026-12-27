/* _Z22NativeCallGameloftLiveRKN7gameswf12FunctionCallE
 * NativeCallGameloftLive(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13104
 * Address: 0x005af6c0  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 13104
 * Status: analysis listing
 */

005af6c0 <_Z22NativeCallGameloftLiveRKN7gameswf12FunctionCallE>:
  5af6c0:	e59f0034 	ldr	r0, [pc, #52]	; 5af6fc <_Z22NativeCallGameloftLiveRKN7gameswf12FunctionCallE+0x3c>
  5af6c4:	e92d4010 	push	{r4, lr}
  5af6c8:	e08f0000 	add	r0, pc, r0
  5af6cc:	ebf7043d 	bl	3707c8 <_ZN3glf11GlobalsBaseD1Ev-0xd80>
  5af6d0:	eb1a0552 	bl	c30c20 <_ZN4glot15TrackingManager11GetInstanceEv>
  5af6d4:	e59f3024 	ldr	r3, [pc, #36]	; 5af700 <_Z22NativeCallGameloftLiveRKN7gameswf12FunctionCallE+0x40>
  5af6d8:	e30213d2 	movw	r1, #9170	; 0x23d2
  5af6dc:	e79f3003 	ldr	r3, [pc, r3]
  5af6e0:	e5933000 	ldr	r3, [r3]
  5af6e4:	e593267c 	ldr	r2, [r3, #1660]
  5af6e8:	e2822001 	add	r2, r2, #1	; 0x1
  5af6ec:	eb0015b2 	bl	5b4dbc <_ZNSt6vectorISbIcSt11char_traitsIcE13GameAllocatorIcEES2_IS4_EE13_M_insert_auxEN9__gnu_cxx17__normal_iteratorIPS4_S6_EERKS4_+0x1e98>
  5af6f0:	e3a00000 	mov	r0, #0	; 0x0
  5af6f4:	e8bd4010 	pop	{r4, lr}
  5af6f8:	eaf70aa4 	b	372190 <_ZN3glf17AndroidOpenGLLiveEb>
  5af6fc:	007a0bb4 	.word	0x007a0bb4
  5af700:	008d9510 	.word	0x008d9510
