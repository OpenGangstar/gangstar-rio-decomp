/* _ZN4Data14PlayerSetLevel4readEP11IStreamBase
 * Data::PlayerSetLevel::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7546
 * Address: 0x005f5fa8  Size: 0xac
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::PlayerSetLevel
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 7546
 * Status: analysis listing
 */

005f5fa8 <_ZN4Data14PlayerSetLevel4readEP11IStreamBase>:
  5f5fa8:	e92d4030 	push	{r4, r5, lr}
  5f5fac:	e1a04001 	mov	r4, r1
  5f5fb0:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5f5fb4:	e2801004 	add	r1, r0, #4	; 0x4
  5f5fb8:	e3a03000 	mov	r3, #0	; 0x0
  5f5fbc:	e1a05000 	mov	r5, r0
  5f5fc0:	e594c000 	ldr	ip, [r4]
  5f5fc4:	e1a00004 	mov	r0, r4
  5f5fc8:	e3a02004 	mov	r2, #4	; 0x4
  5f5fcc:	e1a0e00f 	mov	lr, pc
  5f5fd0:	e59cf014 	ldr	pc, [ip, #20]
  5f5fd4:	e3a03001 	mov	r3, #1	; 0x1
  5f5fd8:	e3530000 	cmp	r3, #0	; 0x0
  5f5fdc:	e58d3004 	str	r3, [sp, #4]
  5f5fe0:	1a00000f 	bne	5f6024 <_ZN4Data14PlayerSetLevel4readEP11IStreamBase+0x7c>
  5f5fe4:	e2853005 	add	r3, r5, #5	; 0x5
  5f5fe8:	e2852006 	add	r2, r5, #6	; 0x6
  5f5fec:	e5d20001 	ldrb	r0, [r2, #1]
  5f5ff0:	e1530002 	cmp	r3, r2
  5f5ff4:	e5531001 	ldrb	r1, [r3, #-1]
  5f5ff8:	e0201001 	eor	r1, r0, r1
  5f5ffc:	e5431001 	strb	r1, [r3, #-1]
  5f6000:	e5d20001 	ldrb	r0, [r2, #1]
  5f6004:	e0211000 	eor	r1, r1, r0
  5f6008:	e5c21001 	strb	r1, [r2, #1]
  5f600c:	e5530001 	ldrb	r0, [r3, #-1]
  5f6010:	e2422001 	sub	r2, r2, #1	; 0x1
  5f6014:	e0211000 	eor	r1, r1, r0
  5f6018:	e5431001 	strb	r1, [r3, #-1]
  5f601c:	e2833001 	add	r3, r3, #1	; 0x1
  5f6020:	3afffff1 	bcc	5f5fec <_ZN4Data14PlayerSetLevel4readEP11IStreamBase+0x44>
  5f6024:	e2855008 	add	r5, r5, #8	; 0x8
  5f6028:	e1a00004 	mov	r0, r4
  5f602c:	e594c000 	ldr	ip, [r4]
  5f6030:	e1a01005 	mov	r1, r5
  5f6034:	e3a02004 	mov	r2, #4	; 0x4
  5f6038:	e3a03000 	mov	r3, #0	; 0x0
  5f603c:	e1a0e00f 	mov	lr, pc
  5f6040:	e59cf014 	ldr	pc, [ip, #20]
  5f6044:	e1a00005 	mov	r0, r5
  5f6048:	ebfd47de 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f604c:	e28dd00c 	add	sp, sp, #12	; 0xc
  5f6050:	e8bd8030 	pop	{r4, r5, pc}
