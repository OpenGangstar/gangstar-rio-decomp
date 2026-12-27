/* _Z7EncryptPciiPh
 * Encrypt(char*, int, int, unsigned char*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 36077
 * Address: 0x005320e4  Size: 0x12c
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:Encrypt
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 36077
 * Status: analysis listing
 */

005320e4 <_Z7EncryptPciiPh>:
  5320e4:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5320e8:	e59f2118 	ldr	r2, [pc, #280]	; 532208 <_Z7EncryptPciiPh+0x124>
  5320ec:	e24dd02c 	sub	sp, sp, #44	; 0x2c
  5320f0:	e59fc114 	ldr	ip, [pc, #276]	; 53220c <_Z7EncryptPciiPh+0x128>
  5320f4:	e08f2002 	add	r2, pc, r2
  5320f8:	e1a0a001 	mov	sl, r1
  5320fc:	e58d2000 	str	r2, [sp]
  532100:	e1a01003 	mov	r1, r3
  532104:	e59de000 	ldr	lr, [sp]
  532108:	e1a09000 	mov	r9, r0
  53210c:	e3a02010 	mov	r2, #16	; 0x10
  532110:	e28d0014 	add	r0, sp, #20	; 0x14
  532114:	e58dc004 	str	ip, [sp, #4]
  532118:	e79e300c 	ldr	r3, [lr, ip]
  53211c:	e5933000 	ldr	r3, [r3]
  532120:	e58d3024 	str	r3, [sp, #36]
  532124:	ebf8fba2 	bl	370fb4 <memcpy@plt>
  532128:	e35a0000 	cmp	sl, #0	; 0x0
  53212c:	da00002b 	ble	5321e0 <_Z7EncryptPciiPh+0xfc>
  532130:	e3034720 	movw	r4, #14112	; 0x3720
  532134:	e59d8014 	ldr	r8, [sp, #20]
  532138:	e59d7018 	ldr	r7, [sp, #24]
  53213c:	e34c46ef 	movt	r4, #50927	; 0xc6ef
  532140:	e59d601c 	ldr	r6, [sp, #28]
  532144:	e28db00c 	add	fp, sp, #12	; 0xc
  532148:	e59d5020 	ldr	r5, [sp, #32]
  53214c:	e35a0008 	cmp	sl, #8	; 0x8
  532150:	b1a0200a 	movlt	r2, sl
  532154:	a3a02008 	movge	r2, #8	; 0x8
  532158:	e1a0000b 	mov	r0, fp
  53215c:	e1a01009 	mov	r1, r9
  532160:	e24aa008 	sub	sl, sl, #8	; 0x8
  532164:	ebf8fb92 	bl	370fb4 <memcpy@plt>
  532168:	e59dc00c 	ldr	ip, [sp, #12]
  53216c:	e59d3010 	ldr	r3, [sp, #16]
  532170:	e3a02000 	mov	r2, #0	; 0x0
  532174:	e282249f 	add	r2, r2, #-1627389952	; 0x9f000000
  532178:	e0880203 	add	r0, r8, r3, lsl #4
  53217c:	e2422732 	sub	r2, r2, #13107200	; 0xc80000
  532180:	e08712a3 	add	r1, r7, r3, lsr #5
  532184:	e2422c86 	sub	r2, r2, #34304	; 0x8600
  532188:	e2422047 	sub	r2, r2, #71	; 0x47
  53218c:	e082e003 	add	lr, r2, r3
  532190:	e1520004 	cmp	r2, r4
  532194:	e02e0000 	eor	r0, lr, r0
  532198:	e0200001 	eor	r0, r0, r1
  53219c:	e08cc000 	add	ip, ip, r0
  5321a0:	e08c1002 	add	r1, ip, r2
  5321a4:	e086e20c 	add	lr, r6, ip, lsl #4
  5321a8:	e08502ac 	add	r0, r5, ip, lsr #5
  5321ac:	e02e0000 	eor	r0, lr, r0
  5321b0:	e0200001 	eor	r0, r0, r1
  5321b4:	e0833000 	add	r3, r3, r0
  5321b8:	1affffed 	bne	532174 <_Z7EncryptPciiPh+0x90>
  5321bc:	e1a00009 	mov	r0, r9
  5321c0:	e1a0100b 	mov	r1, fp
  5321c4:	e3a02008 	mov	r2, #8	; 0x8
  5321c8:	e58dc00c 	str	ip, [sp, #12]
  5321cc:	e58d3010 	str	r3, [sp, #16]
  5321d0:	ebf8fb77 	bl	370fb4 <memcpy@plt>
  5321d4:	e35a0000 	cmp	sl, #0	; 0x0
  5321d8:	c2899008 	addgt	r9, r9, #8	; 0x8
  5321dc:	caffffda 	bgt	53214c <_Z7EncryptPciiPh+0x68>
  5321e0:	e59d2000 	ldr	r2, [sp]
  5321e4:	e59d1004 	ldr	r1, [sp, #4]
  5321e8:	e7923001 	ldr	r3, [r2, r1]
  5321ec:	e59d2024 	ldr	r2, [sp, #36]
  5321f0:	e5933000 	ldr	r3, [r3]
  5321f4:	e1520003 	cmp	r2, r3
  5321f8:	1a000001 	bne	532204 <_Z7EncryptPciiPh+0x120>
  5321fc:	e28dd02c 	add	sp, sp, #44	; 0x2c
  532200:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  532204:	ebf8fa08 	bl	370a2c <__stack_chk_fail@plt>
  532208:	009533b0 	.word	0x009533b0
  53220c:	00004038 	.word	0x00004038
