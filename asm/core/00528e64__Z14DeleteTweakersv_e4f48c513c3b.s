/* _Z14DeleteTweakersv
 * DeleteTweakers()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33535
 * Address: 0x00528e64  Size: 0x74
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:DeleteTweakers
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 33535
 * Status: analysis listing
 */

00528e64 <_Z14DeleteTweakersv>:
  528e64:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  528e68:	e59f705c 	ldr	r7, [pc, #92]	; 528ecc <_Z14DeleteTweakersv+0x68>
  528e6c:	e59f805c 	ldr	r8, [pc, #92]	; 528ed0 <_Z14DeleteTweakersv+0x6c>
  528e70:	e08f7007 	add	r7, pc, r7
  528e74:	e7973008 	ldr	r3, [r7, r8]
  528e78:	e5932000 	ldr	r2, [r3]
  528e7c:	e3520000 	cmp	r2, #0	; 0x0
  528e80:	08bd81f0 	popeq	{r4, r5, r6, r7, r8, pc}
  528e84:	e59f3048 	ldr	r3, [pc, #72]	; 528ed4 <_Z14DeleteTweakersv+0x70>
  528e88:	e3a05000 	mov	r5, #0	; 0x0
  528e8c:	e1a06005 	mov	r6, r5
  528e90:	e7974003 	ldr	r4, [r7, r3]
  528e94:	e594300c 	ldr	r3, [r4, #12]
  528e98:	e2855001 	add	r5, r5, #1	; 0x1
  528e9c:	e2530000 	subs	r0, r3, #0	; 0x0
  528ea0:	0a000004 	beq	528eb8 <_Z14DeleteTweakersv+0x54>
  528ea4:	e5933000 	ldr	r3, [r3]
  528ea8:	e1a0e00f 	mov	lr, pc
  528eac:	e593f004 	ldr	pc, [r3, #4]
  528eb0:	e7973008 	ldr	r3, [r7, r8]
  528eb4:	e5932000 	ldr	r2, [r3]
  528eb8:	e1520005 	cmp	r2, r5
  528ebc:	e584600c 	str	r6, [r4, #12]
  528ec0:	e2844014 	add	r4, r4, #20	; 0x14
  528ec4:	8afffff2 	bhi	528e94 <_Z14DeleteTweakersv+0x30>
  528ec8:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  528ecc:	0095c634 	.word	0x0095c634
  528ed0:	000040c8 	.word	0x000040c8
  528ed4:	00002594 	.word	0x00002594
