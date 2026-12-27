/* _ZN13StringManagerD2Ev
 * StringManager::~StringManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8349
 * Address: 0x0052203c  Size: 0x18c
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:StringManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 8349
 * Status: analysis listing
 */

0052203c <_ZN13StringManagerD2Ev>:
  52203c:	e59f2174 	ldr	r2, [pc, #372]	; 5221b8 <_ZN13StringManagerD2Ev+0x17c>
  522040:	e59f3174 	ldr	r3, [pc, #372]	; 5221bc <_ZN13StringManagerD2Ev+0x180>
  522044:	e08f2002 	add	r2, pc, r2
  522048:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  52204c:	e7923003 	ldr	r3, [r2, r3]
  522050:	e24dd014 	sub	sp, sp, #20	; 0x14
  522054:	e1a0b000 	mov	fp, r0
  522058:	e3a04000 	mov	r4, #0	; 0x0
  52205c:	e2833008 	add	r3, r3, #8	; 0x8
  522060:	e58d2004 	str	r2, [sp, #4]
  522064:	e5803000 	str	r3, [r0]
  522068:	e1a01004 	mov	r1, r4
  52206c:	e1a0000b 	mov	r0, fp
  522070:	e2844001 	add	r4, r4, #1	; 0x1
  522074:	eb00076b 	bl	523e28 <_ZN13StringManager10unloadPackEj>
  522078:	e354000a 	cmp	r4, #10	; 0xa
  52207c:	1afffff9 	bne	522068 <_ZN13StringManagerD2Ev+0x2c>
  522080:	e59ba010 	ldr	sl, [fp, #16]
  522084:	e59b3014 	ldr	r3, [fp, #20]
  522088:	e15a0003 	cmp	sl, r3
  52208c:	e58d3008 	str	r3, [sp, #8]
  522090:	0a000024 	beq	522128 <_ZN13StringManagerD2Ev+0xec>
  522094:	e59f2124 	ldr	r2, [pc, #292]	; 5221c0 <_ZN13StringManagerD2Ev+0x184>
  522098:	e59f3124 	ldr	r3, [pc, #292]	; 5221c4 <_ZN13StringManagerD2Ev+0x188>
  52209c:	e58d200c 	str	r2, [sp, #12]
  5220a0:	e59d2004 	ldr	r2, [sp, #4]
  5220a4:	e7927003 	ldr	r7, [r2, r3]
  5220a8:	e59a4008 	ldr	r4, [sl, #8]
  5220ac:	e28a9008 	add	r9, sl, #8	; 0x8
  5220b0:	e59a600c 	ldr	r6, [sl, #12]
  5220b4:	e1540006 	cmp	r4, r6
  5220b8:	0a00000d 	beq	5220f4 <_ZN13StringManagerD2Ev+0xb8>
  5220bc:	e59d2004 	ldr	r2, [sp, #4]
  5220c0:	e59d300c 	ldr	r3, [sp, #12]
  5220c4:	e7928003 	ldr	r8, [r2, r3]
  5220c8:	e5945004 	ldr	r5, [r4, #4]
  5220cc:	e245500c 	sub	r5, r5, #12	; 0xc
  5220d0:	e1580005 	cmp	r8, r5
  5220d4:	1a00001d 	bne	522150 <_ZN13StringManagerD2Ev+0x114>
  5220d8:	e5945000 	ldr	r5, [r4]
  5220dc:	e2844008 	add	r4, r4, #8	; 0x8
  5220e0:	e245500c 	sub	r5, r5, #12	; 0xc
  5220e4:	e1550007 	cmp	r5, r7
  5220e8:	1a000020 	bne	522170 <_ZN13StringManagerD2Ev+0x134>
  5220ec:	e1560004 	cmp	r6, r4
  5220f0:	1afffff4 	bne	5220c8 <_ZN13StringManagerD2Ev+0x8c>
  5220f4:	e5990000 	ldr	r0, [r9]
  5220f8:	e3500000 	cmp	r0, #0	; 0x0
  5220fc:	0a000001 	beq	522108 <_ZN13StringManagerD2Ev+0xcc>
  522100:	e3a01000 	mov	r1, #0	; 0x0
  522104:	ebf9a89d 	bl	38c380 <_Z10CustomFreePvi>
  522108:	e59a4004 	ldr	r4, [sl, #4]
  52210c:	e244400c 	sub	r4, r4, #12	; 0xc
  522110:	e1540007 	cmp	r4, r7
  522114:	1a00001e 	bne	522194 <_ZN13StringManagerD2Ev+0x158>
  522118:	e59d3008 	ldr	r3, [sp, #8]
  52211c:	e28aa014 	add	sl, sl, #20	; 0x14
  522120:	e153000a 	cmp	r3, sl
  522124:	1affffdf 	bne	5220a8 <_ZN13StringManagerD2Ev+0x6c>
  522128:	e59b0010 	ldr	r0, [fp, #16]
  52212c:	e3500000 	cmp	r0, #0	; 0x0
  522130:	0a000001 	beq	52213c <_ZN13StringManagerD2Ev+0x100>
  522134:	e3a01000 	mov	r1, #0	; 0x0
  522138:	ebf9a890 	bl	38c380 <_Z10CustomFreePvi>
  52213c:	e28b0004 	add	r0, fp, #4	; 0x4
  522140:	ebfb4f04 	bl	3f5d58 <_ZNSt6vectorISbIcSt11char_traitsIcE13GameAllocatorIcEES2_IS4_EED1Ev>
  522144:	e1a0000b 	mov	r0, fp
  522148:	e28dd014 	add	sp, sp, #20	; 0x14
  52214c:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  522150:	e3e01000 	mvn	r1, #0	; 0x0
  522154:	e2850008 	add	r0, r5, #8	; 0x8
  522158:	eb1d8760 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  52215c:	e3500000 	cmp	r0, #0	; 0x0
  522160:	caffffdc 	bgt	5220d8 <_ZN13StringManagerD2Ev+0x9c>
  522164:	e1a00005 	mov	r0, r5
  522168:	ebf9a93d 	bl	38c664 <_ZdlPv>
  52216c:	eaffffd9 	b	5220d8 <_ZN13StringManagerD2Ev+0x9c>
  522170:	e3e01000 	mvn	r1, #0	; 0x0
  522174:	e2850008 	add	r0, r5, #8	; 0x8
  522178:	eb1d8758 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  52217c:	e3500000 	cmp	r0, #0	; 0x0
  522180:	caffffd9 	bgt	5220ec <_ZN13StringManagerD2Ev+0xb0>
  522184:	e1a00005 	mov	r0, r5
  522188:	e3a01000 	mov	r1, #0	; 0x0
  52218c:	ebf9a87b 	bl	38c380 <_Z10CustomFreePvi>
  522190:	eaffffd5 	b	5220ec <_ZN13StringManagerD2Ev+0xb0>
  522194:	e2840008 	add	r0, r4, #8	; 0x8
  522198:	e3e01000 	mvn	r1, #0	; 0x0
  52219c:	eb1d874f 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  5221a0:	e3500000 	cmp	r0, #0	; 0x0
  5221a4:	caffffdb 	bgt	522118 <_ZN13StringManagerD2Ev+0xdc>
  5221a8:	e1a00004 	mov	r0, r4
  5221ac:	e3a01000 	mov	r1, #0	; 0x0
  5221b0:	ebf9a872 	bl	38c380 <_Z10CustomFreePvi>
  5221b4:	eaffffd7 	b	522118 <_ZN13StringManagerD2Ev+0xdc>
  5221b8:	00963460 	.word	0x00963460
  5221bc:	00000a48 	.word	0x00000a48
  5221c0:	00000918 	.word	0x00000918
  5221c4:	000041b8 	.word	0x000041b8
