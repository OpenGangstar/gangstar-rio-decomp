/* _ZN4Data22BehaviorUpdateTriggers4readEP11IStreamBase
 * Data::BehaviorUpdateTriggers::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35398
 * Address: 0x005f2184  Size: 0xac
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::BehaviorUpdateTriggers
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 35398
 * Status: analysis listing
 */

005f2184 <_ZN4Data22BehaviorUpdateTriggers4readEP11IStreamBase>:
  5f2184:	e92d4030 	push	{r4, r5, lr}
  5f2188:	e1a04001 	mov	r4, r1
  5f218c:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5f2190:	e2801004 	add	r1, r0, #4	; 0x4
  5f2194:	e3a03000 	mov	r3, #0	; 0x0
  5f2198:	e1a05000 	mov	r5, r0
  5f219c:	e594c000 	ldr	ip, [r4]
  5f21a0:	e1a00004 	mov	r0, r4
  5f21a4:	e3a02004 	mov	r2, #4	; 0x4
  5f21a8:	e1a0e00f 	mov	lr, pc
  5f21ac:	e59cf014 	ldr	pc, [ip, #20]
  5f21b0:	e3a03001 	mov	r3, #1	; 0x1
  5f21b4:	e3530000 	cmp	r3, #0	; 0x0
  5f21b8:	e58d3004 	str	r3, [sp, #4]
  5f21bc:	1a00000f 	bne	5f2200 <_ZN4Data22BehaviorUpdateTriggers4readEP11IStreamBase+0x7c>
  5f21c0:	e2853005 	add	r3, r5, #5	; 0x5
  5f21c4:	e2852006 	add	r2, r5, #6	; 0x6
  5f21c8:	e5d20001 	ldrb	r0, [r2, #1]
  5f21cc:	e1530002 	cmp	r3, r2
  5f21d0:	e5531001 	ldrb	r1, [r3, #-1]
  5f21d4:	e0201001 	eor	r1, r0, r1
  5f21d8:	e5431001 	strb	r1, [r3, #-1]
  5f21dc:	e5d20001 	ldrb	r0, [r2, #1]
  5f21e0:	e0211000 	eor	r1, r1, r0
  5f21e4:	e5c21001 	strb	r1, [r2, #1]
  5f21e8:	e5530001 	ldrb	r0, [r3, #-1]
  5f21ec:	e2422001 	sub	r2, r2, #1	; 0x1
  5f21f0:	e0211000 	eor	r1, r1, r0
  5f21f4:	e5431001 	strb	r1, [r3, #-1]
  5f21f8:	e2833001 	add	r3, r3, #1	; 0x1
  5f21fc:	3afffff1 	bcc	5f21c8 <_ZN4Data22BehaviorUpdateTriggers4readEP11IStreamBase+0x44>
  5f2200:	e2855008 	add	r5, r5, #8	; 0x8
  5f2204:	e1a00004 	mov	r0, r4
  5f2208:	e594c000 	ldr	ip, [r4]
  5f220c:	e1a01005 	mov	r1, r5
  5f2210:	e3a02004 	mov	r2, #4	; 0x4
  5f2214:	e3a03000 	mov	r3, #0	; 0x0
  5f2218:	e1a0e00f 	mov	lr, pc
  5f221c:	e59cf014 	ldr	pc, [ip, #20]
  5f2220:	e1a00005 	mov	r0, r5
  5f2224:	ebfd5767 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f2228:	e28dd00c 	add	sp, sp, #12	; 0xc
  5f222c:	e8bd8030 	pop	{r4, r5, pc}
