/* _ZN4Data16StoryRaiseWanted4readEP11IStreamBase
 * Data::StoryRaiseWanted::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19987
 * Address: 0x005f71d8  Size: 0xac
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::StoryRaiseWanted
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 19987
 * Status: analysis listing
 */

005f71d8 <_ZN4Data16StoryRaiseWanted4readEP11IStreamBase>:
  5f71d8:	e92d4030 	push	{r4, r5, lr}
  5f71dc:	e1a04001 	mov	r4, r1
  5f71e0:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5f71e4:	e2801004 	add	r1, r0, #4	; 0x4
  5f71e8:	e3a03000 	mov	r3, #0	; 0x0
  5f71ec:	e1a05000 	mov	r5, r0
  5f71f0:	e594c000 	ldr	ip, [r4]
  5f71f4:	e1a00004 	mov	r0, r4
  5f71f8:	e3a02004 	mov	r2, #4	; 0x4
  5f71fc:	e1a0e00f 	mov	lr, pc
  5f7200:	e59cf014 	ldr	pc, [ip, #20]
  5f7204:	e3a03001 	mov	r3, #1	; 0x1
  5f7208:	e3530000 	cmp	r3, #0	; 0x0
  5f720c:	e58d3004 	str	r3, [sp, #4]
  5f7210:	1a00000f 	bne	5f7254 <_ZN4Data16StoryRaiseWanted4readEP11IStreamBase+0x7c>
  5f7214:	e2853005 	add	r3, r5, #5	; 0x5
  5f7218:	e2852006 	add	r2, r5, #6	; 0x6
  5f721c:	e5d20001 	ldrb	r0, [r2, #1]
  5f7220:	e1530002 	cmp	r3, r2
  5f7224:	e5531001 	ldrb	r1, [r3, #-1]
  5f7228:	e0201001 	eor	r1, r0, r1
  5f722c:	e5431001 	strb	r1, [r3, #-1]
  5f7230:	e5d20001 	ldrb	r0, [r2, #1]
  5f7234:	e0211000 	eor	r1, r1, r0
  5f7238:	e5c21001 	strb	r1, [r2, #1]
  5f723c:	e5530001 	ldrb	r0, [r3, #-1]
  5f7240:	e2422001 	sub	r2, r2, #1	; 0x1
  5f7244:	e0211000 	eor	r1, r1, r0
  5f7248:	e5431001 	strb	r1, [r3, #-1]
  5f724c:	e2833001 	add	r3, r3, #1	; 0x1
  5f7250:	3afffff1 	bcc	5f721c <_ZN4Data16StoryRaiseWanted4readEP11IStreamBase+0x44>
  5f7254:	e2855008 	add	r5, r5, #8	; 0x8
  5f7258:	e1a00004 	mov	r0, r4
  5f725c:	e594c000 	ldr	ip, [r4]
  5f7260:	e1a01005 	mov	r1, r5
  5f7264:	e3a02004 	mov	r2, #4	; 0x4
  5f7268:	e3a03000 	mov	r3, #0	; 0x0
  5f726c:	e1a0e00f 	mov	lr, pc
  5f7270:	e59cf014 	ldr	pc, [ip, #20]
  5f7274:	e1a00005 	mov	r0, r5
  5f7278:	ebfd4352 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f727c:	e28dd00c 	add	sp, sp, #12	; 0xc
  5f7280:	e8bd8030 	pop	{r4, r5, pc}
