/* _Z9isInRangeiRSt6vectorIi13GameAllocatorIiEE
 * isInRange(int, std::vector<int, GameAllocator<int> >&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7557
 * Address: 0x003b4fdc  Size: 0x64
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:isInRange
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 7557
 * Status: analysis listing
 */

003b4fdc <_Z9isInRangeiRSt6vectorIi13GameAllocatorIiEE>:
  3b4fdc:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  3b4fe0:	e5914004 	ldr	r4, [r1, #4]
  3b4fe4:	e591c000 	ldr	ip, [r1]
  3b4fe8:	e06c4004 	rsb	r4, ip, r4
  3b4fec:	e1a04144 	asr	r4, r4, #2
  3b4ff0:	e1a040a4 	lsr	r4, r4, #1
  3b4ff4:	e3540000 	cmp	r4, #0	; 0x0
  3b4ff8:	da00000e 	ble	3b5038 <_Z9isInRangeiRSt6vectorIi13GameAllocatorIiEE+0x5c>
  3b4ffc:	e3a02004 	mov	r2, #4	; 0x4
  3b5000:	e3a03000 	mov	r3, #0	; 0x0
  3b5004:	e79c1103 	ldr	r1, [ip, r3, lsl #2]
  3b5008:	e2833001 	add	r3, r3, #1	; 0x1
  3b500c:	e1510000 	cmp	r1, r0
  3b5010:	ca000005 	bgt	3b502c <_Z9isInRangeiRSt6vectorIi13GameAllocatorIiEE+0x50>
  3b5014:	e79c1002 	ldr	r1, [ip, r2]
  3b5018:	e1500001 	cmp	r0, r1
  3b501c:	ca000002 	bgt	3b502c <_Z9isInRangeiRSt6vectorIi13GameAllocatorIiEE+0x50>
  3b5020:	e3a00001 	mov	r0, #1	; 0x1
  3b5024:	e8bd0010 	pop	{r4}
  3b5028:	e12fff1e 	bx	lr
  3b502c:	e1540003 	cmp	r4, r3
  3b5030:	e2822008 	add	r2, r2, #8	; 0x8
  3b5034:	1afffff2 	bne	3b5004 <_Z9isInRangeiRSt6vectorIi13GameAllocatorIiEE+0x28>
  3b5038:	e3a00000 	mov	r0, #0	; 0x0
  3b503c:	eafffff8 	b	3b5024 <_Z9isInRangeiRSt6vectorIi13GameAllocatorIiEE+0x48>
