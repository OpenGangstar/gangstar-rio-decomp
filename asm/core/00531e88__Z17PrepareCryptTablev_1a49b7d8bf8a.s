/* _Z17PrepareCryptTablev
 * PrepareCryptTable()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34558
 * Address: 0x00531e88  Size: 0x1e4
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:PrepareCryptTable
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 34558
 * Status: analysis listing
 */

00531e88 <_Z17PrepareCryptTablev>:
  531e88:	e92d0ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp}
  531e8c:	e59fb1cc 	ldr	fp, [pc, #460]	; 532060 <_Z17PrepareCryptTablev+0x1d8>
  531e90:	e59f21cc 	ldr	r2, [pc, #460]	; 532064 <_Z17PrepareCryptTablev+0x1dc>
  531e94:	e24dd008 	sub	sp, sp, #8	; 0x8
  531e98:	e08fb00b 	add	fp, pc, fp
  531e9c:	e79b3002 	ldr	r3, [fp, r2]
  531ea0:	e58d2004 	str	r2, [sp, #4]
  531ea4:	e5d30000 	ldrb	r0, [r3]
  531ea8:	e3500000 	cmp	r0, #0	; 0x0
  531eac:	1a000068 	bne	532054 <_Z17PrepareCryptTablev+0x1cc>
  531eb0:	e59f11b0 	ldr	r1, [pc, #432]	; 532068 <_Z17PrepareCryptTablev+0x1e0>
  531eb4:	e3008001 	movw	r8, #1	; 0x1
  531eb8:	e30f2d01 	movw	r2, #64769	; 0xfd01
  531ebc:	e30a3aab 	movw	r3, #43691	; 0xaaab
  531ec0:	e3408010 	movt	r8, #16	; 0x10
  531ec4:	e3472fff 	movt	r2, #32767	; 0x7fff
  531ec8:	e79b4001 	ldr	r4, [fp, r1]
  531ecc:	e340302a 	movt	r3, #42	; 0x2a
  531ed0:	e3a0107d 	mov	r1, #125	; 0x7d
  531ed4:	e1a06004 	mov	r6, r4
  531ed8:	e0080891 	mul	r8, r1, r8
  531edc:	e0805006 	add	r5, r0, r6
  531ee0:	e2857a01 	add	r7, r5, #4096	; 0x1000
  531ee4:	e2888003 	add	r8, r8, #3	; 0x3
  531ee8:	e08c9892 	umull	r9, ip, r2, r8
  531eec:	e06ca008 	rsb	sl, ip, r8
  531ef0:	e08cc0aa 	add	ip, ip, sl, lsr #1
  531ef4:	e1a0caac 	lsr	ip, ip, #21
  531ef8:	e06c8c93 	mls	ip, r3, ip, r8
  531efc:	e0080c91 	mul	r8, r1, ip
  531f00:	e2888003 	add	r8, r8, #3	; 0x3
  531f04:	e08a9892 	umull	r9, sl, r2, r8
  531f08:	e06a9008 	rsb	r9, sl, r8
  531f0c:	e08aa0a9 	add	sl, sl, r9, lsr #1
  531f10:	e1a0aaaa 	lsr	sl, sl, #21
  531f14:	e06a8a93 	mls	sl, r3, sl, r8
  531f18:	e0080a91 	mul	r8, r1, sl
  531f1c:	e6ffa07a 	uxth	sl, sl
  531f20:	e18aa80c 	orr	sl, sl, ip, lsl #16
  531f24:	e780a006 	str	sl, [r0, r6]
  531f28:	e2800004 	add	r0, r0, #4	; 0x4
  531f2c:	e2888003 	add	r8, r8, #3	; 0x3
  531f30:	e3500b01 	cmp	r0, #1024	; 0x400
  531f34:	e08ca892 	umull	sl, ip, r2, r8
  531f38:	e06ca008 	rsb	sl, ip, r8
  531f3c:	e08cc0aa 	add	ip, ip, sl, lsr #1
  531f40:	e1a0caac 	lsr	ip, ip, #21
  531f44:	e06c8c93 	mls	ip, r3, ip, r8
  531f48:	e0080c91 	mul	r8, r1, ip
  531f4c:	e2888003 	add	r8, r8, #3	; 0x3
  531f50:	e08a9892 	umull	r9, sl, r2, r8
  531f54:	e06a9008 	rsb	r9, sl, r8
  531f58:	e08aa0a9 	add	sl, sl, r9, lsr #1
  531f5c:	e1a0aaaa 	lsr	sl, sl, #21
  531f60:	e06a8a93 	mls	sl, r3, sl, r8
  531f64:	e0080a91 	mul	r8, r1, sl
  531f68:	e6ffa07a 	uxth	sl, sl
  531f6c:	e18aa80c 	orr	sl, sl, ip, lsl #16
  531f70:	e584a400 	str	sl, [r4, #1024]
  531f74:	e2888003 	add	r8, r8, #3	; 0x3
  531f78:	e08ca892 	umull	sl, ip, r2, r8
  531f7c:	e06ca008 	rsb	sl, ip, r8
  531f80:	e08cc0aa 	add	ip, ip, sl, lsr #1
  531f84:	e1a0caac 	lsr	ip, ip, #21
  531f88:	e06c8c93 	mls	ip, r3, ip, r8
  531f8c:	e0080c91 	mul	r8, r1, ip
  531f90:	e2888003 	add	r8, r8, #3	; 0x3
  531f94:	e08a9892 	umull	r9, sl, r2, r8
  531f98:	e06a9008 	rsb	r9, sl, r8
  531f9c:	e08aa0a9 	add	sl, sl, r9, lsr #1
  531fa0:	e1a0aaaa 	lsr	sl, sl, #21
  531fa4:	e06a8a93 	mls	sl, r3, sl, r8
  531fa8:	e0080a91 	mul	r8, r1, sl
  531fac:	e6ffa07a 	uxth	sl, sl
  531fb0:	e18aa80c 	orr	sl, sl, ip, lsl #16
  531fb4:	e584a800 	str	sl, [r4, #2048]
  531fb8:	e2844004 	add	r4, r4, #4	; 0x4
  531fbc:	e2888003 	add	r8, r8, #3	; 0x3
  531fc0:	e08ca892 	umull	sl, ip, r2, r8
  531fc4:	e06ca008 	rsb	sl, ip, r8
  531fc8:	e08cc0aa 	add	ip, ip, sl, lsr #1
  531fcc:	e1a0caac 	lsr	ip, ip, #21
  531fd0:	e06c8c93 	mls	ip, r3, ip, r8
  531fd4:	e0080c91 	mul	r8, r1, ip
  531fd8:	e2888003 	add	r8, r8, #3	; 0x3
  531fdc:	e08a9892 	umull	r9, sl, r2, r8
  531fe0:	e06a9008 	rsb	r9, sl, r8
  531fe4:	e08aa0a9 	add	sl, sl, r9, lsr #1
  531fe8:	e1a0aaaa 	lsr	sl, sl, #21
  531fec:	e06a8a93 	mls	sl, r3, sl, r8
  531ff0:	e0080a91 	mul	r8, r1, sl
  531ff4:	e6ffa07a 	uxth	sl, sl
  531ff8:	e18aa80c 	orr	sl, sl, ip, lsl #16
  531ffc:	e585ac00 	str	sl, [r5, #3072]
  532000:	e2888003 	add	r8, r8, #3	; 0x3
  532004:	e08ca892 	umull	sl, ip, r2, r8
  532008:	e06c5008 	rsb	r5, ip, r8
  53200c:	e08cc0a5 	add	ip, ip, r5, lsr #1
  532010:	e1a0caac 	lsr	ip, ip, #21
  532014:	e06c8c93 	mls	ip, r3, ip, r8
  532018:	e0050c91 	mul	r5, r1, ip
  53201c:	e2855003 	add	r5, r5, #3	; 0x3
  532020:	e0889592 	umull	r9, r8, r2, r5
  532024:	e068a005 	rsb	sl, r8, r5
  532028:	e08880aa 	add	r8, r8, sl, lsr #1
  53202c:	e1a08aa8 	lsr	r8, r8, #21
  532030:	e0685893 	mls	r8, r3, r8, r5
  532034:	e6ff5078 	uxth	r5, r8
  532038:	e185c80c 	orr	ip, r5, ip, lsl #16
  53203c:	e587c000 	str	ip, [r7]
  532040:	1affffa4 	bne	531ed8 <_Z17PrepareCryptTablev+0x50>
  532044:	e59da004 	ldr	sl, [sp, #4]
  532048:	e3a02001 	mov	r2, #1	; 0x1
  53204c:	e79b300a 	ldr	r3, [fp, sl]
  532050:	e5c32000 	strb	r2, [r3]
  532054:	e28dd008 	add	sp, sp, #8	; 0x8
  532058:	e8bd0ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp}
  53205c:	e12fff1e 	bx	lr
  532060:	0095360c 	.word	0x0095360c
  532064:	00003f74 	.word	0x00003f74
  532068:	000038e8 	.word	0x000038e8
