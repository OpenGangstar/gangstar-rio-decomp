/* _Z9GetDevicev
 * GetDevice()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14907
 * Address: 0x003915a8  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:GetDevice
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 14907
 * Status: analysis listing
 */

003915a8 <_Z9GetDevicev>:
  3915a8:	e59f2014 	ldr	r2, [pc, #20]	; 3915c4 <_Z9GetDevicev+0x1c>
  3915ac:	e3073abc 	movw	r3, #31420	; 0x7abc
  3915b0:	e3403001 	movt	r3, #1	; 0x1
  3915b4:	e79f2002 	ldr	r2, [pc, r2]
  3915b8:	e5922000 	ldr	r2, [r2]
  3915bc:	e7920003 	ldr	r0, [r2, r3]
  3915c0:	e12fff1e 	bx	lr
  3915c4:	00af86d0 	.word	0x00af86d0
