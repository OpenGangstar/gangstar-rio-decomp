/* _ZN16AccelerometerGlfC1ERN3glf12InputManagerE
 * AccelerometerGlf::AccelerometerGlf(glf::InputManager&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4340
 * Address: 0x0052ea9c  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:AccelerometerGlf
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 4340
 * Status: analysis listing
 */

0052ea9c <_ZN16AccelerometerGlfC1ERN3glf12InputManagerE>:
  52ea9c:	e92d4070 	push	{r4, r5, r6, lr}
  52eaa0:	e59f4028 	ldr	r4, [pc, #40]	; 52ead0 <_ZN16AccelerometerGlfC1ERN3glf12InputManagerE+0x34>
  52eaa4:	e1a05000 	mov	r5, r0
  52eaa8:	e1a06001 	mov	r6, r1
  52eaac:	ebfffebf 	bl	52e5b0 <_ZN17AccelerometerBaseC2Ev>
  52eab0:	e59f301c 	ldr	r3, [pc, #28]	; 52ead4 <_ZN16AccelerometerGlfC1ERN3glf12InputManagerE+0x38>
  52eab4:	e08f4004 	add	r4, pc, r4
  52eab8:	e585604c 	str	r6, [r5, #76]
  52eabc:	e1a00005 	mov	r0, r5
  52eac0:	e7943003 	ldr	r3, [r4, r3]
  52eac4:	e2833008 	add	r3, r3, #8	; 0x8
  52eac8:	e5853000 	str	r3, [r5]
  52eacc:	e8bd8070 	pop	{r4, r5, r6, pc}
  52ead0:	009569f0 	.word	0x009569f0
  52ead4:	000028d8 	.word	0x000028d8
