/* _Z24NativeControlsNavigationRKN7gameswf12FunctionCallE
 * NativeControlsNavigation(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 840
 * Address: 0x005b0e40  Size: 0x2c
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 840
 * Status: analysis listing
 */

005b0e40 <_Z24NativeControlsNavigationRKN7gameswf12FunctionCallE>:
  5b0e40:	e92d4010 	push	{r4, lr}
  5b0e44:	eb19ff75 	bl	c30c20 <_ZN4glot15TrackingManager11GetInstanceEv>
  5b0e48:	e59f3018 	ldr	r3, [pc, #24]	; 5b0e68 <_Z24NativeControlsNavigationRKN7gameswf12FunctionCallE+0x28>
  5b0e4c:	e30213ce 	movw	r1, #9166	; 0x23ce
  5b0e50:	e79f3003 	ldr	r3, [pc, r3]
  5b0e54:	e5933000 	ldr	r3, [r3]
  5b0e58:	e593267c 	ldr	r2, [r3, #1660]
  5b0e5c:	e2822001 	add	r2, r2, #1	; 0x1
  5b0e60:	e8bd4010 	pop	{r4, lr}
  5b0e64:	ea000fd4 	b	5b4dbc <_ZNSt6vectorISbIcSt11char_traitsIcE13GameAllocatorIcEES2_IS4_EE13_M_insert_auxEN9__gnu_cxx17__normal_iteratorIPS4_S6_EERKS4_+0x1e98>
  5b0e68:	008d7d9c 	.word	0x008d7d9c
