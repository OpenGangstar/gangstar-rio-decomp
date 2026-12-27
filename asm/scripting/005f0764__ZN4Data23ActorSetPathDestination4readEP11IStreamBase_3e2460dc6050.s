/* _ZN4Data23ActorSetPathDestination4readEP11IStreamBase
 * Data::ActorSetPathDestination::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5058
 * Address: 0x005f0764  Size: 0xa0
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ActorSetPathDestination
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 5058
 * Status: analysis listing
 */

005f0764 <_ZN4Data23ActorSetPathDestination4readEP11IStreamBase>:
  5f0764:	e92d4030 	push	{r4, r5, lr}
  5f0768:	e1a04001 	mov	r4, r1
  5f076c:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5f0770:	e2801004 	add	r1, r0, #4	; 0x4
  5f0774:	e3a03000 	mov	r3, #0	; 0x0
  5f0778:	e1a05000 	mov	r5, r0
  5f077c:	e594c000 	ldr	ip, [r4]
  5f0780:	e1a00004 	mov	r0, r4
  5f0784:	e3a02004 	mov	r2, #4	; 0x4
  5f0788:	e1a0e00f 	mov	lr, pc
  5f078c:	e59cf014 	ldr	pc, [ip, #20]
  5f0790:	e3a03001 	mov	r3, #1	; 0x1
  5f0794:	e3530000 	cmp	r3, #0	; 0x0
  5f0798:	e58d3004 	str	r3, [sp, #4]
  5f079c:	1a00000f 	bne	5f07e0 <_ZN4Data23ActorSetPathDestination4readEP11IStreamBase+0x7c>
  5f07a0:	e2853005 	add	r3, r5, #5	; 0x5
  5f07a4:	e2852006 	add	r2, r5, #6	; 0x6
  5f07a8:	e5d20001 	ldrb	r0, [r2, #1]
  5f07ac:	e1520003 	cmp	r2, r3
  5f07b0:	e5531001 	ldrb	r1, [r3, #-1]
  5f07b4:	e0201001 	eor	r1, r0, r1
  5f07b8:	e5431001 	strb	r1, [r3, #-1]
  5f07bc:	e5d20001 	ldrb	r0, [r2, #1]
  5f07c0:	e0211000 	eor	r1, r1, r0
  5f07c4:	e5c21001 	strb	r1, [r2, #1]
  5f07c8:	e5530001 	ldrb	r0, [r3, #-1]
  5f07cc:	e2422001 	sub	r2, r2, #1	; 0x1
  5f07d0:	e0211000 	eor	r1, r1, r0
  5f07d4:	e5431001 	strb	r1, [r3, #-1]
  5f07d8:	e2833001 	add	r3, r3, #1	; 0x1
  5f07dc:	8afffff1 	bhi	5f07a8 <_ZN4Data23ActorSetPathDestination4readEP11IStreamBase+0x44>
  5f07e0:	e1a00004 	mov	r0, r4
  5f07e4:	e2851008 	add	r1, r5, #8	; 0x8
  5f07e8:	e594c000 	ldr	ip, [r4]
  5f07ec:	e3a02001 	mov	r2, #1	; 0x1
  5f07f0:	e3a03000 	mov	r3, #0	; 0x0
  5f07f4:	e1a0e00f 	mov	lr, pc
  5f07f8:	e59cf014 	ldr	pc, [ip, #20]
  5f07fc:	e28dd00c 	add	sp, sp, #12	; 0xc
  5f0800:	e8bd8030 	pop	{r4, r5, pc}
