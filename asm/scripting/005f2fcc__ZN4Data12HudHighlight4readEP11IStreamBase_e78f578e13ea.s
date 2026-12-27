/* _ZN4Data12HudHighlight4readEP11IStreamBase
 * Data::HudHighlight::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34471
 * Address: 0x005f2fcc  Size: 0xac
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::HudHighlight
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 34471
 * Status: analysis listing
 */

005f2fcc <_ZN4Data12HudHighlight4readEP11IStreamBase>:
  5f2fcc:	e92d4030 	push	{r4, r5, lr}
  5f2fd0:	e1a04001 	mov	r4, r1
  5f2fd4:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5f2fd8:	e2801004 	add	r1, r0, #4	; 0x4
  5f2fdc:	e3a03000 	mov	r3, #0	; 0x0
  5f2fe0:	e1a05000 	mov	r5, r0
  5f2fe4:	e594c000 	ldr	ip, [r4]
  5f2fe8:	e1a00004 	mov	r0, r4
  5f2fec:	e3a02004 	mov	r2, #4	; 0x4
  5f2ff0:	e1a0e00f 	mov	lr, pc
  5f2ff4:	e59cf014 	ldr	pc, [ip, #20]
  5f2ff8:	e3a03001 	mov	r3, #1	; 0x1
  5f2ffc:	e3530000 	cmp	r3, #0	; 0x0
  5f3000:	e58d3004 	str	r3, [sp, #4]
  5f3004:	1a00000f 	bne	5f3048 <_ZN4Data12HudHighlight4readEP11IStreamBase+0x7c>
  5f3008:	e2853005 	add	r3, r5, #5	; 0x5
  5f300c:	e2852006 	add	r2, r5, #6	; 0x6
  5f3010:	e5d20001 	ldrb	r0, [r2, #1]
  5f3014:	e1530002 	cmp	r3, r2
  5f3018:	e5531001 	ldrb	r1, [r3, #-1]
  5f301c:	e0201001 	eor	r1, r0, r1
  5f3020:	e5431001 	strb	r1, [r3, #-1]
  5f3024:	e5d20001 	ldrb	r0, [r2, #1]
  5f3028:	e0211000 	eor	r1, r1, r0
  5f302c:	e5c21001 	strb	r1, [r2, #1]
  5f3030:	e5530001 	ldrb	r0, [r3, #-1]
  5f3034:	e2422001 	sub	r2, r2, #1	; 0x1
  5f3038:	e0211000 	eor	r1, r1, r0
  5f303c:	e5431001 	strb	r1, [r3, #-1]
  5f3040:	e2833001 	add	r3, r3, #1	; 0x1
  5f3044:	3afffff1 	bcc	5f3010 <_ZN4Data12HudHighlight4readEP11IStreamBase+0x44>
  5f3048:	e2855008 	add	r5, r5, #8	; 0x8
  5f304c:	e1a00004 	mov	r0, r4
  5f3050:	e594c000 	ldr	ip, [r4]
  5f3054:	e1a01005 	mov	r1, r5
  5f3058:	e3a02004 	mov	r2, #4	; 0x4
  5f305c:	e3a03000 	mov	r3, #0	; 0x0
  5f3060:	e1a0e00f 	mov	lr, pc
  5f3064:	e59cf014 	ldr	pc, [ip, #20]
  5f3068:	e1a00005 	mov	r0, r5
  5f306c:	ebfd53d5 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f3070:	e28dd00c 	add	sp, sp, #12	; 0xc
  5f3074:	e8bd8030 	pop	{r4, r5, pc}
