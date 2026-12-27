/* _Z20NativeHelpNavigationRKN7gameswf12FunctionCallE
 * NativeHelpNavigation(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6346
 * Address: 0x005b0e14  Size: 0x2c
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 6346
 * Status: analysis listing
 */

005b0e14 <_Z20NativeHelpNavigationRKN7gameswf12FunctionCallE>:
  5b0e14:	e92d4010 	push	{r4, lr}
  5b0e18:	eb19ff80 	bl	c30c20 <_ZN4glot15TrackingManager11GetInstanceEv>
  5b0e1c:	e59f3018 	ldr	r3, [pc, #24]	; 5b0e3c <_Z20NativeHelpNavigationRKN7gameswf12FunctionCallE+0x28>
  5b0e20:	e30213cd 	movw	r1, #9165	; 0x23cd
  5b0e24:	e79f3003 	ldr	r3, [pc, r3]
  5b0e28:	e5933000 	ldr	r3, [r3]
  5b0e2c:	e593267c 	ldr	r2, [r3, #1660]
  5b0e30:	e2822001 	add	r2, r2, #1	; 0x1
  5b0e34:	e8bd4010 	pop	{r4, lr}
  5b0e38:	ea000fdf 	b	5b4dbc <_ZNSt6vectorISbIcSt11char_traitsIcE13GameAllocatorIcEES2_IS4_EE13_M_insert_auxEN9__gnu_cxx17__normal_iteratorIPS4_S6_EERKS4_+0x1e98>
  5b0e3c:	008d7dc8 	.word	0x008d7dc8
