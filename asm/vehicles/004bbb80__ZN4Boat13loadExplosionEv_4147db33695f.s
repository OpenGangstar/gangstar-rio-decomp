/* _ZN4Boat13loadExplosionEv
 * Boat::loadExplosion()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15717
 * Address: 0x004bbb80  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Boat; source candidate from embedded path
 * Source file candidate: Boat.cpp
 * Section: .text
 * Alias symbol indices: 15717
 * Status: analysis listing
 */

004bbb80 <_ZN4Boat13loadExplosionEv>:
  4bbb80:	e92d4010 	push	{r4, lr}
  4bbb84:	e59036b0 	ldr	r3, [r0, #1712]
  4bbb88:	e3a02000 	mov	r2, #0	; 0x0
  4bbb8c:	e1a04000 	mov	r4, r0
  4bbb90:	e1530002 	cmp	r3, r2
  4bbb94:	e58026b0 	str	r2, [r0, #1712]
  4bbb98:	0a000003 	beq	4bbbac <_ZN4Boat13loadExplosionEv+0x2c>
  4bbb9c:	e5932000 	ldr	r2, [r3]
  4bbba0:	e512000c 	ldr	r0, [r2, #-12]
  4bbba4:	e0830000 	add	r0, r3, r0
  4bbba8:	ebfb368b 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4bbbac:	e3a03000 	mov	r3, #0	; 0x0
  4bbbb0:	e58436b4 	str	r3, [r4, #1716]
  4bbbb4:	e8bd8010 	pop	{r4, pc}
