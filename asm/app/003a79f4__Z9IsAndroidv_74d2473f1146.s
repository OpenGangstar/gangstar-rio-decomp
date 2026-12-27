/* _Z9IsAndroidv
 * IsAndroid()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33486
 * Address: 0x003a79f4  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:IsAndroid
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 33486
 * Status: analysis listing
 */

003a79f4 <_Z9IsAndroidv>:
  3a79f4:	e59f3024 	ldr	r3, [pc, #36]	; 3a7a20 <_Z9IsAndroidv+0x2c>
  3a79f8:	e92d4010 	push	{r4, lr}
  3a79fc:	e79f3003 	ldr	r3, [pc, r3]
  3a7a00:	e59f101c 	ldr	r1, [pc, #28]	; 3a7a24 <_Z9IsAndroidv+0x30>
  3a7a04:	e5933000 	ldr	r3, [r3]
  3a7a08:	e08f1001 	add	r1, pc, r1
  3a7a0c:	e59300c4 	ldr	r0, [r3, #196]
  3a7a10:	ebff2639 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  3a7a14:	e2500000 	subs	r0, r0, #0	; 0x0
  3a7a18:	13a00001 	movne	r0, #1	; 0x1
  3a7a1c:	e8bd8010 	pop	{r4, pc}
  3a7a20:	00adf4a0 	.word	0x00adf4a0
  3a7a24:	00984fc0 	.word	0x00984fc0
