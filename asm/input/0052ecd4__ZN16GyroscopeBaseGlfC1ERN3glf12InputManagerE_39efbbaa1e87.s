/* _ZN16GyroscopeBaseGlfC1ERN3glf12InputManagerE
 * GyroscopeBaseGlf::GyroscopeBaseGlf(glf::InputManager&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9778
 * Address: 0x0052ecd4  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:GyroscopeBaseGlf
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 9778
 * Status: analysis listing
 */

0052ecd4 <_ZN16GyroscopeBaseGlfC1ERN3glf12InputManagerE>:
  52ecd4:	e92d4070 	push	{r4, r5, r6, lr}
  52ecd8:	e59f4030 	ldr	r4, [pc, #48]	; 52ed10 <_ZN16GyroscopeBaseGlfC1ERN3glf12InputManagerE+0x3c>
  52ecdc:	e1a05000 	mov	r5, r0
  52ece0:	e1a06001 	mov	r6, r1
  52ece4:	ebffffa1 	bl	52eb70 <_ZN13GyroscopeBaseC2Ev>
  52ece8:	e59f3024 	ldr	r3, [pc, #36]	; 52ed14 <_ZN16GyroscopeBaseGlfC1ERN3glf12InputManagerE+0x40>
  52ecec:	e08f4004 	add	r4, pc, r4
  52ecf0:	e1a00005 	mov	r0, r5
  52ecf4:	e5856010 	str	r6, [r5, #16]
  52ecf8:	e7943003 	ldr	r3, [r4, r3]
  52ecfc:	e2833008 	add	r3, r3, #8	; 0x8
  52ed00:	e5853000 	str	r3, [r5]
  52ed04:	ebffffd4 	bl	52ec5c <_ZN13GyroscopeBase8clearAllEv>
  52ed08:	e1a00005 	mov	r0, r5
  52ed0c:	e8bd8070 	pop	{r4, r5, r6, pc}
  52ed10:	009567b8 	.word	0x009567b8
  52ed14:	00003640 	.word	0x00003640
