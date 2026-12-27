/* _ZN4Data16IngameTextSetVar4readEP11IStreamBase
 * Data::IngameTextSetVar::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14503
 * Address: 0x005f3124  Size: 0xd4
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::IngameTextSetVar
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 14503
 * Status: analysis listing
 */

005f3124 <_ZN4Data16IngameTextSetVar4readEP11IStreamBase>:
  5f3124:	e92d4070 	push	{r4, r5, r6, lr}
  5f3128:	e1a04001 	mov	r4, r1
  5f312c:	e24dd008 	sub	sp, sp, #8	; 0x8
  5f3130:	e2801004 	add	r1, r0, #4	; 0x4
  5f3134:	e3a03000 	mov	r3, #0	; 0x0
  5f3138:	e1a05000 	mov	r5, r0
  5f313c:	e594c000 	ldr	ip, [r4]
  5f3140:	e1a00004 	mov	r0, r4
  5f3144:	e3a02004 	mov	r2, #4	; 0x4
  5f3148:	e1a0e00f 	mov	lr, pc
  5f314c:	e59cf014 	ldr	pc, [ip, #20]
  5f3150:	e3a03001 	mov	r3, #1	; 0x1
  5f3154:	e3530000 	cmp	r3, #0	; 0x0
  5f3158:	e58d3004 	str	r3, [sp, #4]
  5f315c:	1a00000f 	bne	5f31a0 <_ZN4Data16IngameTextSetVar4readEP11IStreamBase+0x7c>
  5f3160:	e2853005 	add	r3, r5, #5	; 0x5
  5f3164:	e2852006 	add	r2, r5, #6	; 0x6
  5f3168:	e5d20001 	ldrb	r0, [r2, #1]
  5f316c:	e1530002 	cmp	r3, r2
  5f3170:	e5531001 	ldrb	r1, [r3, #-1]
  5f3174:	e0201001 	eor	r1, r0, r1
  5f3178:	e5431001 	strb	r1, [r3, #-1]
  5f317c:	e5d20001 	ldrb	r0, [r2, #1]
  5f3180:	e0211000 	eor	r1, r1, r0
  5f3184:	e5c21001 	strb	r1, [r2, #1]
  5f3188:	e5530001 	ldrb	r0, [r3, #-1]
  5f318c:	e2422001 	sub	r2, r2, #1	; 0x1
  5f3190:	e0211000 	eor	r1, r1, r0
  5f3194:	e5431001 	strb	r1, [r3, #-1]
  5f3198:	e2833001 	add	r3, r3, #1	; 0x1
  5f319c:	3afffff1 	bcc	5f3168 <_ZN4Data16IngameTextSetVar4readEP11IStreamBase+0x44>
  5f31a0:	e2856008 	add	r6, r5, #8	; 0x8
  5f31a4:	e594c000 	ldr	ip, [r4]
  5f31a8:	e3a02004 	mov	r2, #4	; 0x4
  5f31ac:	e3a03000 	mov	r3, #0	; 0x0
  5f31b0:	e1a00004 	mov	r0, r4
  5f31b4:	e1a01006 	mov	r1, r6
  5f31b8:	e1a0e00f 	mov	lr, pc
  5f31bc:	e59cf014 	ldr	pc, [ip, #20]
  5f31c0:	e285500c 	add	r5, r5, #12	; 0xc
  5f31c4:	e1a00006 	mov	r0, r6
  5f31c8:	ebfd537e 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f31cc:	e1a00004 	mov	r0, r4
  5f31d0:	e594c000 	ldr	ip, [r4]
  5f31d4:	e1a01005 	mov	r1, r5
  5f31d8:	e3a02004 	mov	r2, #4	; 0x4
  5f31dc:	e3a03000 	mov	r3, #0	; 0x0
  5f31e0:	e1a0e00f 	mov	lr, pc
  5f31e4:	e59cf014 	ldr	pc, [ip, #20]
  5f31e8:	e1a00005 	mov	r0, r5
  5f31ec:	ebfd5375 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f31f0:	e28dd008 	add	sp, sp, #8	; 0x8
  5f31f4:	e8bd8070 	pop	{r4, r5, r6, pc}
