/* _Z15DeinitAllInOnesv
 * DeinitAllInOnes()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12586
 * Address: 0x00561a44  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:DeinitAllInOnes
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 12586
 * Status: analysis listing
 */

00561a44 <_Z15DeinitAllInOnesv>:
  561a44:	e59f3030 	ldr	r3, [pc, #48]	; 561a7c <_Z15DeinitAllInOnesv+0x38>
  561a48:	e92d4070 	push	{r4, r5, r6, lr}
  561a4c:	e3a04000 	mov	r4, #0	; 0x0
  561a50:	e79f5003 	ldr	r5, [pc, r3]
  561a54:	e0850304 	add	r0, r5, r4, lsl #6
  561a58:	e2844001 	add	r4, r4, #1	; 0x1
  561a5c:	eb0002af 	bl	562520 <_ZN18AllInOneDefinition6DeinitEv>
  561a60:	e3540010 	cmp	r4, #16	; 0x10
  561a64:	1afffffa 	bne	561a54 <_Z15DeinitAllInOnesv+0x10>
  561a68:	e59f3010 	ldr	r3, [pc, #16]	; 561a80 <_Z15DeinitAllInOnesv+0x3c>
  561a6c:	e3a02001 	mov	r2, #1	; 0x1
  561a70:	e79f3003 	ldr	r3, [pc, r3]
  561a74:	e5c32000 	strb	r2, [r3]
  561a78:	e8bd8070 	pop	{r4, r5, r6, pc}
  561a7c:	00926bc4 	.word	0x00926bc4
  561a80:	00927520 	.word	0x00927520
