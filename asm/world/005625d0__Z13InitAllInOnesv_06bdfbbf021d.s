/* _Z13InitAllInOnesv
 * InitAllInOnes()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 645
 * Address: 0x005625d0  Size: 0x8c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:InitAllInOnes
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 645
 * Status: analysis listing
 */

005625d0 <_Z13InitAllInOnesv>:
  5625d0:	e59f3074 	ldr	r3, [pc, #116]	; 56264c <_Z13InitAllInOnesv+0x7c>
  5625d4:	e59f2074 	ldr	r2, [pc, #116]	; 562650 <_Z13InitAllInOnesv+0x80>
  5625d8:	e08f3003 	add	r3, pc, r3
  5625dc:	e92d4070 	push	{r4, r5, r6, lr}
  5625e0:	e7932002 	ldr	r2, [r3, r2]
  5625e4:	e5d21000 	ldrb	r1, [r2]
  5625e8:	e3510000 	cmp	r1, #0	; 0x0
  5625ec:	08bd8070 	popeq	{r4, r5, r6, pc}
  5625f0:	e59f105c 	ldr	r1, [pc, #92]	; 562654 <_Z13InitAllInOnesv+0x84>
  5625f4:	e3a00000 	mov	r0, #0	; 0x0
  5625f8:	e59fc058 	ldr	ip, [pc, #88]	; 562658 <_Z13InitAllInOnesv+0x88>
  5625fc:	e1a04000 	mov	r4, r0
  562600:	e7931001 	ldr	r1, [r3, r1]
  562604:	e793300c 	ldr	r3, [r3, ip]
  562608:	e5911000 	ldr	r1, [r1]
  56260c:	e1a05003 	mov	r5, r3
  562610:	e591c0a8 	ldr	ip, [r1, #168]
  562614:	e583c008 	str	ip, [r3, #8]
  562618:	e591c0a4 	ldr	ip, [r1, #164]
  56261c:	e583c048 	str	ip, [r3, #72]
  562620:	e591c088 	ldr	ip, [r1, #136]
  562624:	e583c00c 	str	ip, [r3, #12]
  562628:	e5911084 	ldr	r1, [r1, #132]
  56262c:	e5c20000 	strb	r0, [r2]
  562630:	e583104c 	str	r1, [r3, #76]
  562634:	e0850304 	add	r0, r5, r4, lsl #6
  562638:	e2844001 	add	r4, r4, #1	; 0x1
  56263c:	ebfffd10 	bl	561a84 <_ZN18AllInOneDefinition4InitEv>
  562640:	e3540010 	cmp	r4, #16	; 0x10
  562644:	1afffffa 	bne	562634 <_Z13InitAllInOnesv+0x64>
  562648:	e8bd8070 	pop	{r4, r5, r6, pc}
  56264c:	00922ecc 	.word	0x00922ecc
  562650:	00003aec 	.word	0x00003aec
  562654:	000019f8 	.word	0x000019f8
  562658:	00003170 	.word	0x00003170
