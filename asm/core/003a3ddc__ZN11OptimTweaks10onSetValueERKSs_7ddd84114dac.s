/* _ZN11OptimTweaks10onSetValueERKSs
 * OptimTweaks::onSetValue(std::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33412
 * Address: 0x003a3ddc  Size: 0x48
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:OptimTweaks
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 33412
 * Status: analysis listing
 */

003a3ddc <_ZN11OptimTweaks10onSetValueERKSs>:
  3a3ddc:	e1a00001 	mov	r0, r1
  3a3de0:	e59f1030 	ldr	r1, [pc, #48]	; 3a3e18 <_ZN11OptimTweaks10onSetValueERKSs+0x3c>
  3a3de4:	e92d4010 	push	{r4, lr}
  3a3de8:	e08f1001 	add	r1, pc, r1
  3a3dec:	eb232a25 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  3a3df0:	e3500000 	cmp	r0, #0	; 0x0
  3a3df4:	18bd8010 	popne	{r4, pc}
  3a3df8:	e59f301c 	ldr	r3, [pc, #28]	; 3a3e1c <_ZN11OptimTweaks10onSetValueERKSs+0x40>
  3a3dfc:	e79f3003 	ldr	r3, [pc, r3]
  3a3e00:	e5930000 	ldr	r0, [r3]
  3a3e04:	e59f3014 	ldr	r3, [pc, #20]	; 3a3e20 <_ZN11OptimTweaks10onSetValueERKSs+0x44>
  3a3e08:	e79f3003 	ldr	r3, [pc, r3]
  3a3e0c:	e5d31000 	ldrb	r1, [r3]
  3a3e10:	e8bd4010 	pop	{r4, lr}
  3a3e14:	eaff4463 	b	374fa8 <_ZN3glf3App20EnableProfilerEventsEb>
  3a3e18:	009d2708 	.word	0x009d2708
  3a3e1c:	00ae5e88 	.word	0x00ae5e88
  3a3e20:	00ae5d64 	.word	0x00ae5d64
