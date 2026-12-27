/* _ZN4Data12TutorialShow4readEP11IStreamBase
 * Data::TutorialShow::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18749
 * Address: 0x005f9a3c  Size: 0xd4
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::TutorialShow
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 18749
 * Status: analysis listing
 */

005f9a3c <_ZN4Data12TutorialShow4readEP11IStreamBase>:
  5f9a3c:	e92d4070 	push	{r4, r5, r6, lr}
  5f9a40:	e1a04001 	mov	r4, r1
  5f9a44:	e24dd008 	sub	sp, sp, #8	; 0x8
  5f9a48:	e2801004 	add	r1, r0, #4	; 0x4
  5f9a4c:	e3a03000 	mov	r3, #0	; 0x0
  5f9a50:	e1a05000 	mov	r5, r0
  5f9a54:	e594c000 	ldr	ip, [r4]
  5f9a58:	e1a00004 	mov	r0, r4
  5f9a5c:	e3a02004 	mov	r2, #4	; 0x4
  5f9a60:	e1a0e00f 	mov	lr, pc
  5f9a64:	e59cf014 	ldr	pc, [ip, #20]
  5f9a68:	e3a03001 	mov	r3, #1	; 0x1
  5f9a6c:	e3530000 	cmp	r3, #0	; 0x0
  5f9a70:	e58d3004 	str	r3, [sp, #4]
  5f9a74:	1a00000f 	bne	5f9ab8 <_ZN4Data12TutorialShow4readEP11IStreamBase+0x7c>
  5f9a78:	e2853005 	add	r3, r5, #5	; 0x5
  5f9a7c:	e2852006 	add	r2, r5, #6	; 0x6
  5f9a80:	e5d20001 	ldrb	r0, [r2, #1]
  5f9a84:	e1530002 	cmp	r3, r2
  5f9a88:	e5531001 	ldrb	r1, [r3, #-1]
  5f9a8c:	e0201001 	eor	r1, r0, r1
  5f9a90:	e5431001 	strb	r1, [r3, #-1]
  5f9a94:	e5d20001 	ldrb	r0, [r2, #1]
  5f9a98:	e0211000 	eor	r1, r1, r0
  5f9a9c:	e5c21001 	strb	r1, [r2, #1]
  5f9aa0:	e5530001 	ldrb	r0, [r3, #-1]
  5f9aa4:	e2422001 	sub	r2, r2, #1	; 0x1
  5f9aa8:	e0211000 	eor	r1, r1, r0
  5f9aac:	e5431001 	strb	r1, [r3, #-1]
  5f9ab0:	e2833001 	add	r3, r3, #1	; 0x1
  5f9ab4:	3afffff1 	bcc	5f9a80 <_ZN4Data12TutorialShow4readEP11IStreamBase+0x44>
  5f9ab8:	e2856008 	add	r6, r5, #8	; 0x8
  5f9abc:	e594c000 	ldr	ip, [r4]
  5f9ac0:	e3a02004 	mov	r2, #4	; 0x4
  5f9ac4:	e3a03000 	mov	r3, #0	; 0x0
  5f9ac8:	e1a00004 	mov	r0, r4
  5f9acc:	e1a01006 	mov	r1, r6
  5f9ad0:	e1a0e00f 	mov	lr, pc
  5f9ad4:	e59cf014 	ldr	pc, [ip, #20]
  5f9ad8:	e285500c 	add	r5, r5, #12	; 0xc
  5f9adc:	e1a00006 	mov	r0, r6
  5f9ae0:	ebfd3938 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f9ae4:	e1a00004 	mov	r0, r4
  5f9ae8:	e594c000 	ldr	ip, [r4]
  5f9aec:	e1a01005 	mov	r1, r5
  5f9af0:	e3a02004 	mov	r2, #4	; 0x4
  5f9af4:	e3a03000 	mov	r3, #0	; 0x0
  5f9af8:	e1a0e00f 	mov	lr, pc
  5f9afc:	e59cf014 	ldr	pc, [ip, #20]
  5f9b00:	e1a00005 	mov	r0, r5
  5f9b04:	ebfd392f 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f9b08:	e28dd008 	add	sp, sp, #8	; 0x8
  5f9b0c:	e8bd8070 	pop	{r4, r5, r6, pc}
