/* _ZN7Jetpack11setGlowAnimEb
 * Jetpack::setGlowAnim(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29588
 * Address: 0x004ed220  Size: 0x7c
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Jetpack; source candidate from embedded path
 * Source file candidate: Jetpack.cpp
 * Section: .text
 * Alias symbol indices: 29588
 * Status: analysis listing
 */

004ed220 <_ZN7Jetpack11setGlowAnimEb>:
  4ed220:	e92d4010 	push	{r4, lr}
  4ed224:	e5904918 	ldr	r4, [r0, #2328]
  4ed228:	e3540000 	cmp	r4, #0	; 0x0
  4ed22c:	08bd8010 	popeq	{r4, pc}
  4ed230:	e3510000 	cmp	r1, #0	; 0x0
  4ed234:	1a00000a 	bne	4ed264 <_ZN7Jetpack11setGlowAnimEb+0x44>
  4ed238:	e1a00004 	mov	r0, r4
  4ed23c:	e5943000 	ldr	r3, [r4]
  4ed240:	e1a0e00f 	mov	lr, pc
  4ed244:	e593f044 	ldr	pc, [r3, #68]
  4ed248:	e59f1044 	ldr	r1, [pc, #68]	; 4ed294 <_ZN7Jetpack11setGlowAnimEb+0x74>
  4ed24c:	e1a00004 	mov	r0, r4
  4ed250:	e5943000 	ldr	r3, [r4]
  4ed254:	e08f1001 	add	r1, pc, r1
  4ed258:	e1a0e00f 	mov	lr, pc
  4ed25c:	e593f018 	ldr	pc, [r3, #24]
  4ed260:	e8bd8010 	pop	{r4, pc}
  4ed264:	e1a00004 	mov	r0, r4
  4ed268:	e5943000 	ldr	r3, [r4]
  4ed26c:	e3a01001 	mov	r1, #1	; 0x1
  4ed270:	e1a0e00f 	mov	lr, pc
  4ed274:	e593f044 	ldr	pc, [r3, #68]
  4ed278:	e59f1018 	ldr	r1, [pc, #24]	; 4ed298 <_ZN7Jetpack11setGlowAnimEb+0x78>
  4ed27c:	e1a00004 	mov	r0, r4
  4ed280:	e5943000 	ldr	r3, [r4]
  4ed284:	e08f1001 	add	r1, pc, r1
  4ed288:	e1a0e00f 	mov	lr, pc
  4ed28c:	e593f018 	ldr	pc, [r3, #24]
  4ed290:	e8bd8010 	pop	{r4, pc}
  4ed294:	008556c8 	.word	0x008556c8
  4ed298:	0084bdc4 	.word	0x0084bdc4
