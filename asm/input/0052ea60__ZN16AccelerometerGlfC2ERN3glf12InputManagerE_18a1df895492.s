/* _ZN16AccelerometerGlfC2ERN3glf12InputManagerE
 * AccelerometerGlf::AccelerometerGlf(glf::InputManager&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5353
 * Address: 0x0052ea60  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:AccelerometerGlf
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 5353
 * Status: analysis listing
 */

0052ea60 <_ZN16AccelerometerGlfC2ERN3glf12InputManagerE>:
  52ea60:	e92d4070 	push	{r4, r5, r6, lr}
  52ea64:	e59f4028 	ldr	r4, [pc, #40]	; 52ea94 <_ZN16AccelerometerGlfC2ERN3glf12InputManagerE+0x34>
  52ea68:	e1a05000 	mov	r5, r0
  52ea6c:	e1a06001 	mov	r6, r1
  52ea70:	ebfffece 	bl	52e5b0 <_ZN17AccelerometerBaseC2Ev>
  52ea74:	e59f301c 	ldr	r3, [pc, #28]	; 52ea98 <_ZN16AccelerometerGlfC2ERN3glf12InputManagerE+0x38>
  52ea78:	e08f4004 	add	r4, pc, r4
  52ea7c:	e585604c 	str	r6, [r5, #76]
  52ea80:	e1a00005 	mov	r0, r5
  52ea84:	e7943003 	ldr	r3, [r4, r3]
  52ea88:	e2833008 	add	r3, r3, #8	; 0x8
  52ea8c:	e5853000 	str	r3, [r5]
  52ea90:	e8bd8070 	pop	{r4, r5, r6, pc}
  52ea94:	00956a2c 	.word	0x00956a2c
  52ea98:	000028d8 	.word	0x000028d8
