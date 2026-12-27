/* _ZN4Data14SystemPushMenu4readEP11IStreamBase
 * Data::SystemPushMenu::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22676
 * Address: 0x005f8e74  Size: 0xac
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::SystemPushMenu
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 22676
 * Status: analysis listing
 */

005f8e74 <_ZN4Data14SystemPushMenu4readEP11IStreamBase>:
  5f8e74:	e92d4030 	push	{r4, r5, lr}
  5f8e78:	e1a04001 	mov	r4, r1
  5f8e7c:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5f8e80:	e2801004 	add	r1, r0, #4	; 0x4
  5f8e84:	e3a03000 	mov	r3, #0	; 0x0
  5f8e88:	e1a05000 	mov	r5, r0
  5f8e8c:	e594c000 	ldr	ip, [r4]
  5f8e90:	e1a00004 	mov	r0, r4
  5f8e94:	e3a02004 	mov	r2, #4	; 0x4
  5f8e98:	e1a0e00f 	mov	lr, pc
  5f8e9c:	e59cf014 	ldr	pc, [ip, #20]
  5f8ea0:	e3a03001 	mov	r3, #1	; 0x1
  5f8ea4:	e3530000 	cmp	r3, #0	; 0x0
  5f8ea8:	e58d3004 	str	r3, [sp, #4]
  5f8eac:	1a00000f 	bne	5f8ef0 <_ZN4Data14SystemPushMenu4readEP11IStreamBase+0x7c>
  5f8eb0:	e2853005 	add	r3, r5, #5	; 0x5
  5f8eb4:	e2852006 	add	r2, r5, #6	; 0x6
  5f8eb8:	e5d20001 	ldrb	r0, [r2, #1]
  5f8ebc:	e1530002 	cmp	r3, r2
  5f8ec0:	e5531001 	ldrb	r1, [r3, #-1]
  5f8ec4:	e0201001 	eor	r1, r0, r1
  5f8ec8:	e5431001 	strb	r1, [r3, #-1]
  5f8ecc:	e5d20001 	ldrb	r0, [r2, #1]
  5f8ed0:	e0211000 	eor	r1, r1, r0
  5f8ed4:	e5c21001 	strb	r1, [r2, #1]
  5f8ed8:	e5530001 	ldrb	r0, [r3, #-1]
  5f8edc:	e2422001 	sub	r2, r2, #1	; 0x1
  5f8ee0:	e0211000 	eor	r1, r1, r0
  5f8ee4:	e5431001 	strb	r1, [r3, #-1]
  5f8ee8:	e2833001 	add	r3, r3, #1	; 0x1
  5f8eec:	3afffff1 	bcc	5f8eb8 <_ZN4Data14SystemPushMenu4readEP11IStreamBase+0x44>
  5f8ef0:	e2855008 	add	r5, r5, #8	; 0x8
  5f8ef4:	e1a00004 	mov	r0, r4
  5f8ef8:	e594c000 	ldr	ip, [r4]
  5f8efc:	e1a01005 	mov	r1, r5
  5f8f00:	e3a02004 	mov	r2, #4	; 0x4
  5f8f04:	e3a03000 	mov	r3, #0	; 0x0
  5f8f08:	e1a0e00f 	mov	lr, pc
  5f8f0c:	e59cf014 	ldr	pc, [ip, #20]
  5f8f10:	e1a00005 	mov	r0, r5
  5f8f14:	ebfd3c2b 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f8f18:	e28dd00c 	add	sp, sp, #12	; 0xc
  5f8f1c:	e8bd8030 	pop	{r4, r5, pc}
