/* _ZN4Data16ActorMoveCovered4readEP11IStreamBase
 * Data::ActorMoveCovered::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28172
 * Address: 0x005ef120  Size: 0x15c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ActorMoveCovered
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 28172
 * Status: analysis listing
 */

005ef120 <_ZN4Data16ActorMoveCovered4readEP11IStreamBase>:
  5ef120:	e92d4030 	push	{r4, r5, lr}
  5ef124:	e1a05001 	mov	r5, r1
  5ef128:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5ef12c:	e2801004 	add	r1, r0, #4	; 0x4
  5ef130:	e3a03000 	mov	r3, #0	; 0x0
  5ef134:	e1a04000 	mov	r4, r0
  5ef138:	e595c000 	ldr	ip, [r5]
  5ef13c:	e1a00005 	mov	r0, r5
  5ef140:	e3a02004 	mov	r2, #4	; 0x4
  5ef144:	e1a0e00f 	mov	lr, pc
  5ef148:	e59cf014 	ldr	pc, [ip, #20]
  5ef14c:	e3a03001 	mov	r3, #1	; 0x1
  5ef150:	e3530000 	cmp	r3, #0	; 0x0
  5ef154:	e58d3004 	str	r3, [sp, #4]
  5ef158:	1a00000f 	bne	5ef19c <_ZN4Data16ActorMoveCovered4readEP11IStreamBase+0x7c>
  5ef15c:	e2843005 	add	r3, r4, #5	; 0x5
  5ef160:	e2842006 	add	r2, r4, #6	; 0x6
  5ef164:	e5d20001 	ldrb	r0, [r2, #1]
  5ef168:	e1530002 	cmp	r3, r2
  5ef16c:	e5531001 	ldrb	r1, [r3, #-1]
  5ef170:	e0201001 	eor	r1, r0, r1
  5ef174:	e5431001 	strb	r1, [r3, #-1]
  5ef178:	e5d20001 	ldrb	r0, [r2, #1]
  5ef17c:	e0211000 	eor	r1, r1, r0
  5ef180:	e5c21001 	strb	r1, [r2, #1]
  5ef184:	e5530001 	ldrb	r0, [r3, #-1]
  5ef188:	e2422001 	sub	r2, r2, #1	; 0x1
  5ef18c:	e0211000 	eor	r1, r1, r0
  5ef190:	e5431001 	strb	r1, [r3, #-1]
  5ef194:	e2833001 	add	r3, r3, #1	; 0x1
  5ef198:	3afffff1 	bcc	5ef164 <_ZN4Data16ActorMoveCovered4readEP11IStreamBase+0x44>
  5ef19c:	e3a03000 	mov	r3, #0	; 0x0
  5ef1a0:	e595c000 	ldr	ip, [r5]
  5ef1a4:	e1a00005 	mov	r0, r5
  5ef1a8:	e2841008 	add	r1, r4, #8	; 0x8
  5ef1ac:	e3a02004 	mov	r2, #4	; 0x4
  5ef1b0:	e1a0e00f 	mov	lr, pc
  5ef1b4:	e59cf014 	ldr	pc, [ip, #20]
  5ef1b8:	e3a03001 	mov	r3, #1	; 0x1
  5ef1bc:	e3530000 	cmp	r3, #0	; 0x0
  5ef1c0:	e58d3004 	str	r3, [sp, #4]
  5ef1c4:	1a00000f 	bne	5ef208 <_ZN4Data16ActorMoveCovered4readEP11IStreamBase+0xe8>
  5ef1c8:	e2843009 	add	r3, r4, #9	; 0x9
  5ef1cc:	e284200a 	add	r2, r4, #10	; 0xa
  5ef1d0:	e5d20001 	ldrb	r0, [r2, #1]
  5ef1d4:	e1530002 	cmp	r3, r2
  5ef1d8:	e5531001 	ldrb	r1, [r3, #-1]
  5ef1dc:	e0201001 	eor	r1, r0, r1
  5ef1e0:	e5431001 	strb	r1, [r3, #-1]
  5ef1e4:	e5d20001 	ldrb	r0, [r2, #1]
  5ef1e8:	e0211000 	eor	r1, r1, r0
  5ef1ec:	e5c21001 	strb	r1, [r2, #1]
  5ef1f0:	e5530001 	ldrb	r0, [r3, #-1]
  5ef1f4:	e2422001 	sub	r2, r2, #1	; 0x1
  5ef1f8:	e0211000 	eor	r1, r1, r0
  5ef1fc:	e5431001 	strb	r1, [r3, #-1]
  5ef200:	e2833001 	add	r3, r3, #1	; 0x1
  5ef204:	3afffff1 	bcc	5ef1d0 <_ZN4Data16ActorMoveCovered4readEP11IStreamBase+0xb0>
  5ef208:	e3a03000 	mov	r3, #0	; 0x0
  5ef20c:	e1a00005 	mov	r0, r5
  5ef210:	e595c000 	ldr	ip, [r5]
  5ef214:	e284100c 	add	r1, r4, #12	; 0xc
  5ef218:	e3a02004 	mov	r2, #4	; 0x4
  5ef21c:	e1a0e00f 	mov	lr, pc
  5ef220:	e59cf014 	ldr	pc, [ip, #20]
  5ef224:	e3a03001 	mov	r3, #1	; 0x1
  5ef228:	e3530000 	cmp	r3, #0	; 0x0
  5ef22c:	e58d3004 	str	r3, [sp, #4]
  5ef230:	1a00000f 	bne	5ef274 <_ZN4Data16ActorMoveCovered4readEP11IStreamBase+0x154>
  5ef234:	e284300e 	add	r3, r4, #14	; 0xe
  5ef238:	e284400d 	add	r4, r4, #13	; 0xd
  5ef23c:	e5d31001 	ldrb	r1, [r3, #1]
  5ef240:	e1540003 	cmp	r4, r3
  5ef244:	e5542001 	ldrb	r2, [r4, #-1]
  5ef248:	e0212002 	eor	r2, r1, r2
  5ef24c:	e5442001 	strb	r2, [r4, #-1]
  5ef250:	e5d31001 	ldrb	r1, [r3, #1]
  5ef254:	e0222001 	eor	r2, r2, r1
  5ef258:	e5c32001 	strb	r2, [r3, #1]
  5ef25c:	e5541001 	ldrb	r1, [r4, #-1]
  5ef260:	e2433001 	sub	r3, r3, #1	; 0x1
  5ef264:	e0222001 	eor	r2, r2, r1
  5ef268:	e5442001 	strb	r2, [r4, #-1]
  5ef26c:	e2844001 	add	r4, r4, #1	; 0x1
  5ef270:	3afffff1 	bcc	5ef23c <_ZN4Data16ActorMoveCovered4readEP11IStreamBase+0x11c>
  5ef274:	e28dd00c 	add	sp, sp, #12	; 0xc
  5ef278:	e8bd8030 	pop	{r4, r5, pc}
