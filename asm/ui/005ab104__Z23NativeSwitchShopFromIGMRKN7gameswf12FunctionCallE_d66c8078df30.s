/* _Z23NativeSwitchShopFromIGMRKN7gameswf12FunctionCallE
 * NativeSwitchShopFromIGM(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28603
 * Address: 0x005ab104  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 28603
 * Status: analysis listing
 */

005ab104 <_Z23NativeSwitchShopFromIGMRKN7gameswf12FunctionCallE>:
  5ab104:	e92d4010 	push	{r4, lr}
  5ab108:	e5903014 	ldr	r3, [r0, #20]
  5ab10c:	e590200c 	ldr	r2, [r0, #12]
  5ab110:	e0833083 	add	r3, r3, r3, lsl #1
  5ab114:	e5922000 	ldr	r2, [r2]
  5ab118:	e0820103 	add	r0, r2, r3, lsl #2
  5ab11c:	eb11b465 	bl	a182b8 <_ZNK7gameswf7ASValue8toNumberEv>
  5ab120:	ec410b17 	vmov	d7, r0, r1
  5ab124:	eefd7bc7 	ftosizd	s15, d7
  5ab128:	ee170a90 	fmrs	r0, s15
  5ab12c:	e8bd4010 	pop	{r4, lr}
  5ab130:	eaffffeb 	b	5ab0e4 <_Z23NativeSwitchShopFromIGMi>
