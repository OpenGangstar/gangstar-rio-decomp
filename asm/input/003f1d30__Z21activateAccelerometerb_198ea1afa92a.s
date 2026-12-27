/* _Z21activateAccelerometerb
 * activateAccelerometer(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 36079
 * Address: 0x003f1d30  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:activateAccelerometer
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 36079
 * Status: analysis listing
 */

003f1d30 <_Z21activateAccelerometerb>:
  3f1d30:	e59f3024 	ldr	r3, [pc, #36]	; 3f1d5c <_Z21activateAccelerometerb+0x2c>
  3f1d34:	e92d4010 	push	{r4, lr}
  3f1d38:	e79f3003 	ldr	r3, [pc, r3]
  3f1d3c:	e1a04000 	mov	r4, r0
  3f1d40:	e5930000 	ldr	r0, [r3]
  3f1d44:	ebfe0d83 	bl	375358 <_ZN3glf3App11GetInputMgrEv>
  3f1d48:	e3082889 	movw	r2, #34953	; 0x8889
  3f1d4c:	e1a01004 	mov	r1, r4
  3f1d50:	e3432d08 	movt	r2, #15624	; 0x3d08
  3f1d54:	e8bd4010 	pop	{r4, lr}
  3f1d58:	ea145837 	b	907e3c <_ZN3glf12InputManager19EnableAccelerometerEbf>
  3f1d5c:	00a97f4c 	.word	0x00a97f4c
