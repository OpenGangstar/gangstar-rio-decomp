/* _ZN4Data9StoryFail4readEP11IStreamBase
 * Data::StoryFail::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11891
 * Address: 0x005f7088  Size: 0xac
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::StoryFail
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 11891
 * Status: analysis listing
 */

005f7088 <_ZN4Data9StoryFail4readEP11IStreamBase>:
  5f7088:	e92d4030 	push	{r4, r5, lr}
  5f708c:	e1a04001 	mov	r4, r1
  5f7090:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5f7094:	e2801004 	add	r1, r0, #4	; 0x4
  5f7098:	e3a03000 	mov	r3, #0	; 0x0
  5f709c:	e1a05000 	mov	r5, r0
  5f70a0:	e594c000 	ldr	ip, [r4]
  5f70a4:	e1a00004 	mov	r0, r4
  5f70a8:	e3a02004 	mov	r2, #4	; 0x4
  5f70ac:	e1a0e00f 	mov	lr, pc
  5f70b0:	e59cf014 	ldr	pc, [ip, #20]
  5f70b4:	e3a03001 	mov	r3, #1	; 0x1
  5f70b8:	e3530000 	cmp	r3, #0	; 0x0
  5f70bc:	e58d3004 	str	r3, [sp, #4]
  5f70c0:	1a00000f 	bne	5f7104 <_ZN4Data9StoryFail4readEP11IStreamBase+0x7c>
  5f70c4:	e2853005 	add	r3, r5, #5	; 0x5
  5f70c8:	e2852006 	add	r2, r5, #6	; 0x6
  5f70cc:	e5d20001 	ldrb	r0, [r2, #1]
  5f70d0:	e1530002 	cmp	r3, r2
  5f70d4:	e5531001 	ldrb	r1, [r3, #-1]
  5f70d8:	e0201001 	eor	r1, r0, r1
  5f70dc:	e5431001 	strb	r1, [r3, #-1]
  5f70e0:	e5d20001 	ldrb	r0, [r2, #1]
  5f70e4:	e0211000 	eor	r1, r1, r0
  5f70e8:	e5c21001 	strb	r1, [r2, #1]
  5f70ec:	e5530001 	ldrb	r0, [r3, #-1]
  5f70f0:	e2422001 	sub	r2, r2, #1	; 0x1
  5f70f4:	e0211000 	eor	r1, r1, r0
  5f70f8:	e5431001 	strb	r1, [r3, #-1]
  5f70fc:	e2833001 	add	r3, r3, #1	; 0x1
  5f7100:	3afffff1 	bcc	5f70cc <_ZN4Data9StoryFail4readEP11IStreamBase+0x44>
  5f7104:	e2855008 	add	r5, r5, #8	; 0x8
  5f7108:	e1a00004 	mov	r0, r4
  5f710c:	e594c000 	ldr	ip, [r4]
  5f7110:	e1a01005 	mov	r1, r5
  5f7114:	e3a02004 	mov	r2, #4	; 0x4
  5f7118:	e3a03000 	mov	r3, #0	; 0x0
  5f711c:	e1a0e00f 	mov	lr, pc
  5f7120:	e59cf014 	ldr	pc, [ip, #20]
  5f7124:	e1a00005 	mov	r0, r5
  5f7128:	ebfd43a6 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f712c:	e28dd00c 	add	sp, sp, #12	; 0xc
  5f7130:	e8bd8030 	pop	{r4, r5, pc}
