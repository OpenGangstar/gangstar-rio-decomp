/* _ZN4Data22PlayerSetUnlimitedAmmo4readEP11IStreamBase
 * Data::PlayerSetUnlimitedAmmo::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 951
 * Address: 0x005f6100  Size: 0xa0
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::PlayerSetUnlimitedAmmo
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 951
 * Status: analysis listing
 */

005f6100 <_ZN4Data22PlayerSetUnlimitedAmmo4readEP11IStreamBase>:
  5f6100:	e92d4030 	push	{r4, r5, lr}
  5f6104:	e1a04001 	mov	r4, r1
  5f6108:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5f610c:	e2801004 	add	r1, r0, #4	; 0x4
  5f6110:	e3a03000 	mov	r3, #0	; 0x0
  5f6114:	e1a05000 	mov	r5, r0
  5f6118:	e594c000 	ldr	ip, [r4]
  5f611c:	e1a00004 	mov	r0, r4
  5f6120:	e3a02004 	mov	r2, #4	; 0x4
  5f6124:	e1a0e00f 	mov	lr, pc
  5f6128:	e59cf014 	ldr	pc, [ip, #20]
  5f612c:	e3a03001 	mov	r3, #1	; 0x1
  5f6130:	e3530000 	cmp	r3, #0	; 0x0
  5f6134:	e58d3004 	str	r3, [sp, #4]
  5f6138:	1a00000f 	bne	5f617c <_ZN4Data22PlayerSetUnlimitedAmmo4readEP11IStreamBase+0x7c>
  5f613c:	e2853005 	add	r3, r5, #5	; 0x5
  5f6140:	e2852006 	add	r2, r5, #6	; 0x6
  5f6144:	e5d20001 	ldrb	r0, [r2, #1]
  5f6148:	e1520003 	cmp	r2, r3
  5f614c:	e5531001 	ldrb	r1, [r3, #-1]
  5f6150:	e0201001 	eor	r1, r0, r1
  5f6154:	e5431001 	strb	r1, [r3, #-1]
  5f6158:	e5d20001 	ldrb	r0, [r2, #1]
  5f615c:	e0211000 	eor	r1, r1, r0
  5f6160:	e5c21001 	strb	r1, [r2, #1]
  5f6164:	e5530001 	ldrb	r0, [r3, #-1]
  5f6168:	e2422001 	sub	r2, r2, #1	; 0x1
  5f616c:	e0211000 	eor	r1, r1, r0
  5f6170:	e5431001 	strb	r1, [r3, #-1]
  5f6174:	e2833001 	add	r3, r3, #1	; 0x1
  5f6178:	8afffff1 	bhi	5f6144 <_ZN4Data22PlayerSetUnlimitedAmmo4readEP11IStreamBase+0x44>
  5f617c:	e1a00004 	mov	r0, r4
  5f6180:	e2851008 	add	r1, r5, #8	; 0x8
  5f6184:	e594c000 	ldr	ip, [r4]
  5f6188:	e3a02001 	mov	r2, #1	; 0x1
  5f618c:	e3a03000 	mov	r3, #0	; 0x0
  5f6190:	e1a0e00f 	mov	lr, pc
  5f6194:	e59cf014 	ldr	pc, [ip, #20]
  5f6198:	e28dd00c 	add	sp, sp, #12	; 0xc
  5f619c:	e8bd8030 	pop	{r4, r5, pc}
