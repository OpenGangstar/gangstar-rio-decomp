/* _ZrsI13Box2DUserInfoER10ReadStreamS2_RT_
 * ReadStream& operator>><Box2DUserInfo>(ReadStream&, Box2DUserInfo&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22224
 * Address: 0x0052a8e0  Size: 0x68
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: typed WriteStream or ReadStream operator
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 22224
 * Status: analysis listing
 */

0052a8e0 <_ZrsI13Box2DUserInfoER10ReadStreamS2_RT_>:
  52a8e0:	e92d4070 	push	{r4, r5, r6, lr}
  52a8e4:	e1a04001 	mov	r4, r1
  52a8e8:	e2811004 	add	r1, r1, #4	; 0x4
  52a8ec:	e1a06000 	mov	r6, r0
  52a8f0:	eb0076ad 	bl	5483ac <_ZrsIfER10ReadStreamS1_RT_>
  52a8f4:	e2841008 	add	r1, r4, #8	; 0x8
  52a8f8:	eb0076ab 	bl	5483ac <_ZrsIfER10ReadStreamS1_RT_>
  52a8fc:	e284100c 	add	r1, r4, #12	; 0xc
  52a900:	e3a02004 	mov	r2, #4	; 0x4
  52a904:	e1a05000 	mov	r5, r0
  52a908:	e5903000 	ldr	r3, [r0]
  52a90c:	e1a0e00f 	mov	lr, pc
  52a910:	e593f000 	ldr	pc, [r3]
  52a914:	e5d53008 	ldrb	r3, [r5, #8]
  52a918:	e3530000 	cmp	r3, #0	; 0x0
  52a91c:	0a000007 	beq	52a940 <_ZrsI13Box2DUserInfoER10ReadStreamS2_RT_+0x60>
  52a920:	e594300c 	ldr	r3, [r4, #12]
  52a924:	e20318ff 	and	r1, r3, #16711680	; 0xff0000
  52a928:	e2032cff 	and	r2, r3, #65280	; 0xff00
  52a92c:	e1a00c23 	lsr	r0, r3, #24
  52a930:	e1803c03 	orr	r3, r0, r3, lsl #24
  52a934:	e1833421 	orr	r3, r3, r1, lsr #8
  52a938:	e1833402 	orr	r3, r3, r2, lsl #8
  52a93c:	e584300c 	str	r3, [r4, #12]
  52a940:	e1a00006 	mov	r0, r6
  52a944:	e8bd8070 	pop	{r4, r5, r6, pc}
