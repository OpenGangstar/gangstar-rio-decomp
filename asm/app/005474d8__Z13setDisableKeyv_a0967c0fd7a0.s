/* _Z13setDisableKeyv
 * setDisableKey()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13643
 * Address: 0x005474d8  Size: 0x108
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:setDisableKey
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 13643
 * Status: analysis listing
 */

005474d8 <_Z13setDisableKeyv>:
  5474d8:	e59f30e4 	ldr	r3, [pc, #228]	; 5475c4 <_Z13setDisableKeyv+0xec>
  5474dc:	e92d4030 	push	{r4, r5, lr}
  5474e0:	e79f4003 	ldr	r4, [pc, r3]
  5474e4:	e59f00dc 	ldr	r0, [pc, #220]	; 5475c8 <_Z13setDisableKeyv+0xf0>
  5474e8:	e24dd04c 	sub	sp, sp, #76	; 0x4c
  5474ec:	e5943000 	ldr	r3, [r4]
  5474f0:	e28d5004 	add	r5, sp, #4	; 0x4
  5474f4:	e08f0000 	add	r0, pc, r0
  5474f8:	e58d3044 	str	r3, [sp, #68]
  5474fc:	eb0ef681 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  547500:	e59f30c4 	ldr	r3, [pc, #196]	; 5475cc <_Z13setDisableKeyv+0xf4>
  547504:	e1a0100d 	mov	r1, sp
  547508:	e3a02000 	mov	r2, #0	; 0x0
  54750c:	e79f3003 	ldr	r3, [pc, r3]
  547510:	e5933000 	ldr	r3, [r3]
  547514:	e1a00003 	mov	r0, r3
  547518:	e5933000 	ldr	r3, [r3]
  54751c:	e1a0e00f 	mov	lr, pc
  547520:	e593f010 	ldr	pc, [r3, #16]
  547524:	e59f10a4 	ldr	r1, [pc, #164]	; 5475d0 <_Z13setDisableKeyv+0xf8>
  547528:	e59f20a4 	ldr	r2, [pc, #164]	; 5475d4 <_Z13setDisableKeyv+0xfc>
  54752c:	e1a00005 	mov	r0, r5
  547530:	e08f1001 	add	r1, pc, r1
  547534:	e08f2002 	add	r2, pc, r2
  547538:	ebf8a733 	bl	37120c <sprintf@plt>
  54753c:	e59d3000 	ldr	r3, [sp]
  547540:	e1a01005 	mov	r1, r5
  547544:	e1a00003 	mov	r0, r3
  547548:	e5933000 	ldr	r3, [r3]
  54754c:	e1a0e00f 	mov	lr, pc
  547550:	e593f018 	ldr	pc, [r3, #24]
  547554:	e59d3000 	ldr	r3, [sp]
  547558:	e1a01000 	mov	r1, r0
  54755c:	e1a00003 	mov	r0, r3
  547560:	e5933000 	ldr	r3, [r3]
  547564:	e1a0e00f 	mov	lr, pc
  547568:	e593f064 	ldr	pc, [r3, #100]
  54756c:	e59d3000 	ldr	r3, [sp]
  547570:	e59f2060 	ldr	r2, [pc, #96]	; 5475d8 <_Z13setDisableKeyv+0x100>
  547574:	e593c000 	ldr	ip, [r3]
  547578:	e08f2002 	add	r2, pc, r2
  54757c:	e1a01000 	mov	r1, r0
  547580:	e1a05000 	mov	r5, r0
  547584:	e1a00003 	mov	r0, r3
  547588:	e59f304c 	ldr	r3, [pc, #76]	; 5475dc <_Z13setDisableKeyv+0x104>
  54758c:	e08f3003 	add	r3, pc, r3
  547590:	e1a0e00f 	mov	lr, pc
  547594:	e59cf1c4 	ldr	pc, [ip, #452]
  547598:	e1a01005 	mov	r1, r5
  54759c:	e1a02000 	mov	r2, r0
  5475a0:	e59d0000 	ldr	r0, [sp]
  5475a4:	ebf8a89f 	bl	371828 <_ZN7_JNIEnv20CallStaticVoidMethodEP7_jclassP10_jmethodIDz>
  5475a8:	e59d2044 	ldr	r2, [sp, #68]
  5475ac:	e5943000 	ldr	r3, [r4]
  5475b0:	e1520003 	cmp	r2, r3
  5475b4:	1a000001 	bne	5475c0 <_Z13setDisableKeyv+0xe8>
  5475b8:	e28dd04c 	add	sp, sp, #76	; 0x4c
  5475bc:	e8bd8030 	pop	{r4, r5, pc}
  5475c0:	ebf8a519 	bl	370a2c <__stack_chk_fail@plt>
  5475c4:	00941ffc 	.word	0x00941ffc
  5475c8:	007ff93c 	.word	0x007ff93c
  5475cc:	0093fc94 	.word	0x0093fc94
  5475d0:	007ff624 	.word	0x007ff624
  5475d4:	007e2384 	.word	0x007e2384
  5475d8:	007ff8bc 	.word	0x007ff8bc
  5475dc:	0074831c 	.word	0x0074831c
