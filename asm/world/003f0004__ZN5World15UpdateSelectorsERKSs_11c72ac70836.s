/* _ZN5World15UpdateSelectorsERKSs
 * World::UpdateSelectors(std::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31577
 * Address: 0x003f0004  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:World; source candidate from embedded path
 * Source file candidate: World.cpp
 * Section: .text
 * Alias symbol indices: 31577
 * Status: analysis listing
 */

003f0004 <_ZN5World15UpdateSelectorsERKSs>:
  3f0004:	e59f3024 	ldr	r3, [pc, #36]	; 3f0030 <_ZN5World15UpdateSelectorsERKSs+0x2c>
  3f0008:	e92d4010 	push	{r4, lr}
  3f000c:	e79f3003 	ldr	r3, [pc, r3]
  3f0010:	e1a04000 	mov	r4, r0
  3f0014:	e5930000 	ldr	r0, [r3]
  3f0018:	e2800060 	add	r0, r0, #96	; 0x60
  3f001c:	eb005344 	bl	404d34 <_ZNSt3mapISsP11MyLodRangesSt4lessISsESaISt4pairIKSsS1_EEEixERS5_>
  3f0020:	e5901000 	ldr	r1, [r0]
  3f0024:	e1a00004 	mov	r0, r4
  3f0028:	e8bd4010 	pop	{r4, lr}
  3f002c:	ea000025 	b	3f00c8 <_ZN5World14ApplySelectorsEP11MyLodRanges>
  3f0030:	00a95fc4 	.word	0x00a95fc4
