/* _ZN4Data19SystemActivateSpawn4readEP11IStreamBase
 * Data::SystemActivateSpawn::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9769
 * Address: 0x005f875c  Size: 0xa0
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::SystemActivateSpawn
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 9769
 * Status: analysis listing
 */

005f875c <_ZN4Data19SystemActivateSpawn4readEP11IStreamBase>:
  5f875c:	e92d4030 	push	{r4, r5, lr}
  5f8760:	e1a04001 	mov	r4, r1
  5f8764:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5f8768:	e2801004 	add	r1, r0, #4	; 0x4
  5f876c:	e3a03000 	mov	r3, #0	; 0x0
  5f8770:	e1a05000 	mov	r5, r0
  5f8774:	e594c000 	ldr	ip, [r4]
  5f8778:	e1a00004 	mov	r0, r4
  5f877c:	e3a02004 	mov	r2, #4	; 0x4
  5f8780:	e1a0e00f 	mov	lr, pc
  5f8784:	e59cf014 	ldr	pc, [ip, #20]
  5f8788:	e3a03001 	mov	r3, #1	; 0x1
  5f878c:	e3530000 	cmp	r3, #0	; 0x0
  5f8790:	e58d3004 	str	r3, [sp, #4]
  5f8794:	1a00000f 	bne	5f87d8 <_ZN4Data19SystemActivateSpawn4readEP11IStreamBase+0x7c>
  5f8798:	e2853005 	add	r3, r5, #5	; 0x5
  5f879c:	e2852006 	add	r2, r5, #6	; 0x6
  5f87a0:	e5d20001 	ldrb	r0, [r2, #1]
  5f87a4:	e1520003 	cmp	r2, r3
  5f87a8:	e5531001 	ldrb	r1, [r3, #-1]
  5f87ac:	e0201001 	eor	r1, r0, r1
  5f87b0:	e5431001 	strb	r1, [r3, #-1]
  5f87b4:	e5d20001 	ldrb	r0, [r2, #1]
  5f87b8:	e0211000 	eor	r1, r1, r0
  5f87bc:	e5c21001 	strb	r1, [r2, #1]
  5f87c0:	e5530001 	ldrb	r0, [r3, #-1]
  5f87c4:	e2422001 	sub	r2, r2, #1	; 0x1
  5f87c8:	e0211000 	eor	r1, r1, r0
  5f87cc:	e5431001 	strb	r1, [r3, #-1]
  5f87d0:	e2833001 	add	r3, r3, #1	; 0x1
  5f87d4:	8afffff1 	bhi	5f87a0 <_ZN4Data19SystemActivateSpawn4readEP11IStreamBase+0x44>
  5f87d8:	e1a00004 	mov	r0, r4
  5f87dc:	e2851008 	add	r1, r5, #8	; 0x8
  5f87e0:	e594c000 	ldr	ip, [r4]
  5f87e4:	e3a02001 	mov	r2, #1	; 0x1
  5f87e8:	e3a03000 	mov	r3, #0	; 0x0
  5f87ec:	e1a0e00f 	mov	lr, pc
  5f87f0:	e59cf014 	ldr	pc, [ip, #20]
  5f87f4:	e28dd00c 	add	sp, sp, #12	; 0xc
  5f87f8:	e8bd8030 	pop	{r4, r5, pc}
