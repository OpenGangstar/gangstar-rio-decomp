/* _Z5IsIosv
 * IsIos()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5640
 * Address: 0x003a7a28  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:IsIos
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 5640
 * Status: analysis listing
 */

003a7a28 <_Z5IsIosv>:
  3a7a28:	e59f3024 	ldr	r3, [pc, #36]	; 3a7a54 <_Z5IsIosv+0x2c>
  3a7a2c:	e92d4010 	push	{r4, lr}
  3a7a30:	e79f3003 	ldr	r3, [pc, r3]
  3a7a34:	e59f101c 	ldr	r1, [pc, #28]	; 3a7a58 <_Z5IsIosv+0x30>
  3a7a38:	e5933000 	ldr	r3, [r3]
  3a7a3c:	e08f1001 	add	r1, pc, r1
  3a7a40:	e59300c4 	ldr	r0, [r3, #196]
  3a7a44:	ebff262c 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  3a7a48:	e2500000 	subs	r0, r0, #0	; 0x0
  3a7a4c:	13a00001 	movne	r0, #1	; 0x1
  3a7a50:	e8bd8010 	pop	{r4, pc}
  3a7a54:	00adf46c 	.word	0x00adf46c
  3a7a58:	00984f94 	.word	0x00984f94
