/* _ZN8TrackingC2Ev
 * Tracking::Tracking()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4579
 * Address: 0x0045d158  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:Tracking
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 4579
 * Status: analysis listing
 */

0045d158 <_ZN8TrackingC2Ev>:
  45d158:	e92d4070 	push	{r4, r5, r6, lr}
  45d15c:	e59f4020 	ldr	r4, [pc, #32]	; 45d184 <_ZN8TrackingC2Ev+0x2c>
  45d160:	e1a05000 	mov	r5, r0
  45d164:	ebffd2db 	bl	451cd8 <_ZN11PersistenceC2Ev>
  45d168:	e59f3018 	ldr	r3, [pc, #24]	; 45d188 <_ZN8TrackingC2Ev+0x30>
  45d16c:	e08f4004 	add	r4, pc, r4
  45d170:	e1a00005 	mov	r0, r5
  45d174:	e7943003 	ldr	r3, [r4, r3]
  45d178:	e2833008 	add	r3, r3, #8	; 0x8
  45d17c:	e5853000 	str	r3, [r5]
  45d180:	e8bd8070 	pop	{r4, r5, r6, pc}
  45d184:	00a28338 	.word	0x00a28338
  45d188:	000007f4 	.word	0x000007f4
