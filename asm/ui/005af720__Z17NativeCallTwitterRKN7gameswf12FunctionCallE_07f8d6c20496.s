/* _Z17NativeCallTwitterRKN7gameswf12FunctionCallE
 * NativeCallTwitter(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2522
 * Address: 0x005af720  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 2522
 * Status: analysis listing
 */

005af720 <_Z17NativeCallTwitterRKN7gameswf12FunctionCallE>:
  5af720:	e59f0030 	ldr	r0, [pc, #48]	; 5af758 <_Z17NativeCallTwitterRKN7gameswf12FunctionCallE+0x38>
  5af724:	e92d4010 	push	{r4, lr}
  5af728:	e08f0000 	add	r0, pc, r0
  5af72c:	ebf70425 	bl	3707c8 <_ZN3glf11GlobalsBaseD1Ev-0xd80>
  5af730:	eb1a053a 	bl	c30c20 <_ZN4glot15TrackingManager11GetInstanceEv>
  5af734:	e59f3020 	ldr	r3, [pc, #32]	; 5af75c <_Z17NativeCallTwitterRKN7gameswf12FunctionCallE+0x3c>
  5af738:	e30213d0 	movw	r1, #9168	; 0x23d0
  5af73c:	e79f3003 	ldr	r3, [pc, r3]
  5af740:	e5933000 	ldr	r3, [r3]
  5af744:	e593267c 	ldr	r2, [r3, #1660]
  5af748:	e2822001 	add	r2, r2, #1	; 0x1
  5af74c:	eb00159a 	bl	5b4dbc <_ZNSt6vectorISbIcSt11char_traitsIcE13GameAllocatorIcEES2_IS4_EE13_M_insert_auxEN9__gnu_cxx17__normal_iteratorIPS4_S6_EERKS4_+0x1e98>
  5af750:	e8bd4010 	pop	{r4, lr}
  5af754:	eaf70a6d 	b	372110 <_ZN3glf20AndroidLaunchTwitterEv>
  5af758:	007a0c10 	.word	0x007a0c10
  5af75c:	008d94b0 	.word	0x008d94b0
