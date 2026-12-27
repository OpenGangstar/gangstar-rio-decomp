/* _ZN4Data19AnimationDescriptor4readEP11IStreamBase
 * Data::AnimationDescriptor::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 36322
 * Address: 0x005e2fc0  Size: 0x250
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: record read by the animation manager:Data::AnimationDescriptor
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 36322
 * Status: analysis listing
 */

005e2fc0 <_ZN4Data19AnimationDescriptor4readEP11IStreamBase>:
  5e2fc0:	e92d4030 	push	{r4, r5, lr}
  5e2fc4:	e1a05001 	mov	r5, r1
  5e2fc8:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5e2fcc:	e2801004 	add	r1, r0, #4	; 0x4
  5e2fd0:	e3a03000 	mov	r3, #0	; 0x0
  5e2fd4:	e1a04000 	mov	r4, r0
  5e2fd8:	e595c000 	ldr	ip, [r5]
  5e2fdc:	e1a00005 	mov	r0, r5
  5e2fe0:	e3a02004 	mov	r2, #4	; 0x4
  5e2fe4:	e1a0e00f 	mov	lr, pc
  5e2fe8:	e59cf014 	ldr	pc, [ip, #20]
  5e2fec:	e3a03001 	mov	r3, #1	; 0x1
  5e2ff0:	e3530000 	cmp	r3, #0	; 0x0
  5e2ff4:	e58d3004 	str	r3, [sp, #4]
  5e2ff8:	1a00000f 	bne	5e303c <_ZN4Data19AnimationDescriptor4readEP11IStreamBase+0x7c>
  5e2ffc:	e2843005 	add	r3, r4, #5	; 0x5
  5e3000:	e2842006 	add	r2, r4, #6	; 0x6
  5e3004:	e5d20001 	ldrb	r0, [r2, #1]
  5e3008:	e1530002 	cmp	r3, r2
  5e300c:	e5531001 	ldrb	r1, [r3, #-1]
  5e3010:	e0201001 	eor	r1, r0, r1
  5e3014:	e5431001 	strb	r1, [r3, #-1]
  5e3018:	e5d20001 	ldrb	r0, [r2, #1]
  5e301c:	e0211000 	eor	r1, r1, r0
  5e3020:	e5c21001 	strb	r1, [r2, #1]
  5e3024:	e5530001 	ldrb	r0, [r3, #-1]
  5e3028:	e2422001 	sub	r2, r2, #1	; 0x1
  5e302c:	e0211000 	eor	r1, r1, r0
  5e3030:	e5431001 	strb	r1, [r3, #-1]
  5e3034:	e2833001 	add	r3, r3, #1	; 0x1
  5e3038:	3afffff1 	bcc	5e3004 <_ZN4Data19AnimationDescriptor4readEP11IStreamBase+0x44>
  5e303c:	e3a03000 	mov	r3, #0	; 0x0
  5e3040:	e595c000 	ldr	ip, [r5]
  5e3044:	e1a00005 	mov	r0, r5
  5e3048:	e2841008 	add	r1, r4, #8	; 0x8
  5e304c:	e3a02004 	mov	r2, #4	; 0x4
  5e3050:	e1a0e00f 	mov	lr, pc
  5e3054:	e59cf014 	ldr	pc, [ip, #20]
  5e3058:	e3a03001 	mov	r3, #1	; 0x1
  5e305c:	e3530000 	cmp	r3, #0	; 0x0
  5e3060:	e58d3004 	str	r3, [sp, #4]
  5e3064:	1a00000f 	bne	5e30a8 <_ZN4Data19AnimationDescriptor4readEP11IStreamBase+0xe8>
  5e3068:	e2843009 	add	r3, r4, #9	; 0x9
  5e306c:	e284200a 	add	r2, r4, #10	; 0xa
  5e3070:	e5d20001 	ldrb	r0, [r2, #1]
  5e3074:	e1530002 	cmp	r3, r2
  5e3078:	e5531001 	ldrb	r1, [r3, #-1]
  5e307c:	e0201001 	eor	r1, r0, r1
  5e3080:	e5431001 	strb	r1, [r3, #-1]
  5e3084:	e5d20001 	ldrb	r0, [r2, #1]
  5e3088:	e0211000 	eor	r1, r1, r0
  5e308c:	e5c21001 	strb	r1, [r2, #1]
  5e3090:	e5530001 	ldrb	r0, [r3, #-1]
  5e3094:	e2422001 	sub	r2, r2, #1	; 0x1
  5e3098:	e0211000 	eor	r1, r1, r0
  5e309c:	e5431001 	strb	r1, [r3, #-1]
  5e30a0:	e2833001 	add	r3, r3, #1	; 0x1
  5e30a4:	3afffff1 	bcc	5e3070 <_ZN4Data19AnimationDescriptor4readEP11IStreamBase+0xb0>
  5e30a8:	e3a02001 	mov	r2, #1	; 0x1
  5e30ac:	e3a03000 	mov	r3, #0	; 0x0
  5e30b0:	e595c000 	ldr	ip, [r5]
  5e30b4:	e1a00005 	mov	r0, r5
  5e30b8:	e284100c 	add	r1, r4, #12	; 0xc
  5e30bc:	e1a0e00f 	mov	lr, pc
  5e30c0:	e59cf014 	ldr	pc, [ip, #20]
  5e30c4:	e3a03000 	mov	r3, #0	; 0x0
  5e30c8:	e595c000 	ldr	ip, [r5]
  5e30cc:	e1a00005 	mov	r0, r5
  5e30d0:	e2841010 	add	r1, r4, #16	; 0x10
  5e30d4:	e3a02004 	mov	r2, #4	; 0x4
  5e30d8:	e1a0e00f 	mov	lr, pc
  5e30dc:	e59cf014 	ldr	pc, [ip, #20]
  5e30e0:	e3a03001 	mov	r3, #1	; 0x1
  5e30e4:	e3530000 	cmp	r3, #0	; 0x0
  5e30e8:	e58d3004 	str	r3, [sp, #4]
  5e30ec:	1a00000f 	bne	5e3130 <_ZN4Data19AnimationDescriptor4readEP11IStreamBase+0x170>
  5e30f0:	e2843011 	add	r3, r4, #17	; 0x11
  5e30f4:	e2842012 	add	r2, r4, #18	; 0x12
  5e30f8:	e5d20001 	ldrb	r0, [r2, #1]
  5e30fc:	e1530002 	cmp	r3, r2
  5e3100:	e5531001 	ldrb	r1, [r3, #-1]
  5e3104:	e0201001 	eor	r1, r0, r1
  5e3108:	e5431001 	strb	r1, [r3, #-1]
  5e310c:	e5d20001 	ldrb	r0, [r2, #1]
  5e3110:	e0211000 	eor	r1, r1, r0
  5e3114:	e5c21001 	strb	r1, [r2, #1]
  5e3118:	e5530001 	ldrb	r0, [r3, #-1]
  5e311c:	e2422001 	sub	r2, r2, #1	; 0x1
  5e3120:	e0211000 	eor	r1, r1, r0
  5e3124:	e5431001 	strb	r1, [r3, #-1]
  5e3128:	e2833001 	add	r3, r3, #1	; 0x1
  5e312c:	3afffff1 	bcc	5e30f8 <_ZN4Data19AnimationDescriptor4readEP11IStreamBase+0x138>
  5e3130:	e3a03000 	mov	r3, #0	; 0x0
  5e3134:	e595c000 	ldr	ip, [r5]
  5e3138:	e1a00005 	mov	r0, r5
  5e313c:	e2841014 	add	r1, r4, #20	; 0x14
  5e3140:	e3a02004 	mov	r2, #4	; 0x4
  5e3144:	e1a0e00f 	mov	lr, pc
  5e3148:	e59cf014 	ldr	pc, [ip, #20]
  5e314c:	e3a03001 	mov	r3, #1	; 0x1
  5e3150:	e3530000 	cmp	r3, #0	; 0x0
  5e3154:	e58d3004 	str	r3, [sp, #4]
  5e3158:	1a00000f 	bne	5e319c <_ZN4Data19AnimationDescriptor4readEP11IStreamBase+0x1dc>
  5e315c:	e2843015 	add	r3, r4, #21	; 0x15
  5e3160:	e2842016 	add	r2, r4, #22	; 0x16
  5e3164:	e5d20001 	ldrb	r0, [r2, #1]
  5e3168:	e1520003 	cmp	r2, r3
  5e316c:	e5531001 	ldrb	r1, [r3, #-1]
  5e3170:	e0201001 	eor	r1, r0, r1
  5e3174:	e5431001 	strb	r1, [r3, #-1]
  5e3178:	e5d20001 	ldrb	r0, [r2, #1]
  5e317c:	e0211000 	eor	r1, r1, r0
  5e3180:	e5c21001 	strb	r1, [r2, #1]
  5e3184:	e5530001 	ldrb	r0, [r3, #-1]
  5e3188:	e2422001 	sub	r2, r2, #1	; 0x1
  5e318c:	e0211000 	eor	r1, r1, r0
  5e3190:	e5431001 	strb	r1, [r3, #-1]
  5e3194:	e2833001 	add	r3, r3, #1	; 0x1
  5e3198:	8afffff1 	bhi	5e3164 <_ZN4Data19AnimationDescriptor4readEP11IStreamBase+0x1a4>
  5e319c:	e3a03000 	mov	r3, #0	; 0x0
  5e31a0:	e1a00005 	mov	r0, r5
  5e31a4:	e595c000 	ldr	ip, [r5]
  5e31a8:	e2841018 	add	r1, r4, #24	; 0x18
  5e31ac:	e3a02004 	mov	r2, #4	; 0x4
  5e31b0:	e1a0e00f 	mov	lr, pc
  5e31b4:	e59cf014 	ldr	pc, [ip, #20]
  5e31b8:	e3a03001 	mov	r3, #1	; 0x1
  5e31bc:	e3530000 	cmp	r3, #0	; 0x0
  5e31c0:	e58d3004 	str	r3, [sp, #4]
  5e31c4:	1a00000f 	bne	5e3208 <_ZN4Data19AnimationDescriptor4readEP11IStreamBase+0x248>
  5e31c8:	e284301a 	add	r3, r4, #26	; 0x1a
  5e31cc:	e2844019 	add	r4, r4, #25	; 0x19
  5e31d0:	e5d31001 	ldrb	r1, [r3, #1]
  5e31d4:	e1540003 	cmp	r4, r3
  5e31d8:	e5542001 	ldrb	r2, [r4, #-1]
  5e31dc:	e0212002 	eor	r2, r1, r2
  5e31e0:	e5442001 	strb	r2, [r4, #-1]
  5e31e4:	e5d31001 	ldrb	r1, [r3, #1]
  5e31e8:	e0222001 	eor	r2, r2, r1
  5e31ec:	e5c32001 	strb	r2, [r3, #1]
  5e31f0:	e5541001 	ldrb	r1, [r4, #-1]
  5e31f4:	e2433001 	sub	r3, r3, #1	; 0x1
  5e31f8:	e0222001 	eor	r2, r2, r1
  5e31fc:	e5442001 	strb	r2, [r4, #-1]
  5e3200:	e2844001 	add	r4, r4, #1	; 0x1
  5e3204:	3afffff1 	bcc	5e31d0 <_ZN4Data19AnimationDescriptor4readEP11IStreamBase+0x210>
  5e3208:	e28dd00c 	add	sp, sp, #12	; 0xc
  5e320c:	e8bd8030 	pop	{r4, r5, pc}
