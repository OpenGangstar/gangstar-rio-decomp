/* _Z19getDeviceIdentifierv
 * getDeviceIdentifier()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 36128
 * Address: 0x0038f2e0  Size: 0x2c
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:getDeviceIdentifier
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 36128
 * Status: analysis listing
 */

0038f2e0 <_Z19getDeviceIdentifierv>:
  38f2e0:	e59f1020 	ldr	r1, [pc, #32]	; 38f308 <_Z19getDeviceIdentifierv+0x28>
  38f2e4:	e92d4010 	push	{r4, lr}
  38f2e8:	e24dd008 	sub	sp, sp, #8	; 0x8
  38f2ec:	e1a04000 	mov	r4, r0
  38f2f0:	e28d2004 	add	r2, sp, #4	; 0x4
  38f2f4:	e08f1001 	add	r1, pc, r1
  38f2f8:	eb237d87 	bl	c6e91c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x367e0>
  38f2fc:	e1a00004 	mov	r0, r4
  38f300:	e28dd008 	add	sp, sp, #8	; 0x8
  38f304:	e8bd8010 	pop	{r4, pc}
  38f308:	009e51f0 	.word	0x009e51f0
