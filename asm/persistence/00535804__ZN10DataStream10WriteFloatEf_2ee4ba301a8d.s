/* _ZN10DataStream10WriteFloatEf
 * DataStream::WriteFloat(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3241
 * Address: 0x00535804  Size: 0x5c
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:DataStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 3241
 * Status: analysis listing
 */

00535804 <_ZN10DataStream10WriteFloatEf>:
  535804:	e52de004 	push	{lr}		; (str lr, [sp, #-4]!)
  535808:	e24dd00c 	sub	sp, sp, #12	; 0xc
  53580c:	e1a03000 	mov	r3, r0
  535810:	e58d1004 	str	r1, [sp, #4]
  535814:	e5d0200c 	ldrb	r2, [r0, #12]
  535818:	e3520000 	cmp	r2, #0	; 0x0
  53581c:	159d2004 	ldrne	r2, [sp, #4]
  535820:	059dc004 	ldreq	ip, [sp, #4]
  535824:	120218ff 	andne	r1, r2, #16711680	; 0xff0000
  535828:	1202ccff 	andne	ip, r2, #65280	; 0xff00
  53582c:	11a00c22 	lsrne	r0, r2, #24
  535830:	11802c02 	orrne	r2, r0, r2, lsl #24
  535834:	e1a00003 	mov	r0, r3
  535838:	11822421 	orrne	r2, r2, r1, lsr #8
  53583c:	e28d1008 	add	r1, sp, #8	; 0x8
  535840:	1182c40c 	orrne	ip, r2, ip, lsl #8
  535844:	e5933000 	ldr	r3, [r3]
  535848:	e3a02004 	mov	r2, #4	; 0x4
  53584c:	e521c004 	str	ip, [r1, #-4]!
  535850:	e1a0e00f 	mov	lr, pc
  535854:	e593f010 	ldr	pc, [r3, #16]
  535858:	e28dd00c 	add	sp, sp, #12	; 0xc
  53585c:	e8bd8000 	pop	{pc}
