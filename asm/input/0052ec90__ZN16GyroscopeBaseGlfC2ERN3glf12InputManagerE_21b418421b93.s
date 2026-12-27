/* _ZN16GyroscopeBaseGlfC2ERN3glf12InputManagerE
 * GyroscopeBaseGlf::GyroscopeBaseGlf(glf::InputManager&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10310
 * Address: 0x0052ec90  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:GyroscopeBaseGlf
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 10310
 * Status: analysis listing
 */

0052ec90 <_ZN16GyroscopeBaseGlfC2ERN3glf12InputManagerE>:
  52ec90:	e92d4070 	push	{r4, r5, r6, lr}
  52ec94:	e59f4030 	ldr	r4, [pc, #48]	; 52eccc <_ZN16GyroscopeBaseGlfC2ERN3glf12InputManagerE+0x3c>
  52ec98:	e1a05000 	mov	r5, r0
  52ec9c:	e1a06001 	mov	r6, r1
  52eca0:	ebffffb2 	bl	52eb70 <_ZN13GyroscopeBaseC2Ev>
  52eca4:	e59f3024 	ldr	r3, [pc, #36]	; 52ecd0 <_ZN16GyroscopeBaseGlfC2ERN3glf12InputManagerE+0x40>
  52eca8:	e08f4004 	add	r4, pc, r4
  52ecac:	e1a00005 	mov	r0, r5
  52ecb0:	e5856010 	str	r6, [r5, #16]
  52ecb4:	e7943003 	ldr	r3, [r4, r3]
  52ecb8:	e2833008 	add	r3, r3, #8	; 0x8
  52ecbc:	e5853000 	str	r3, [r5]
  52ecc0:	ebffffe5 	bl	52ec5c <_ZN13GyroscopeBase8clearAllEv>
  52ecc4:	e1a00005 	mov	r0, r5
  52ecc8:	e8bd8070 	pop	{r4, r5, r6, pc}
  52eccc:	009567fc 	.word	0x009567fc
  52ecd0:	00003640 	.word	0x00003640
