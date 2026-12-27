/* _Z7DecryptPciiPh
 * Decrypt(char*, int, int, unsigned char*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23424
 * Address: 0x00532210  Size: 0x120
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:Decrypt
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 23424
 * Status: analysis listing
 */

00532210 <_Z7DecryptPciiPh>:
  532210:	e59f2110 	ldr	r2, [pc, #272]	; 532328 <_Z7DecryptPciiPh+0x118>
  532214:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  532218:	e24dd02c 	sub	sp, sp, #44	; 0x2c
  53221c:	e59fb108 	ldr	fp, [pc, #264]	; 53232c <_Z7DecryptPciiPh+0x11c>
  532220:	e1a0a001 	mov	sl, r1
  532224:	e58d2004 	str	r2, [sp, #4]
  532228:	e1a01003 	mov	r1, r3
  53222c:	e59dc004 	ldr	ip, [sp, #4]
  532230:	e08fb00b 	add	fp, pc, fp
  532234:	e1a04000 	mov	r4, r0
  532238:	e3a02010 	mov	r2, #16	; 0x10
  53223c:	e28d0014 	add	r0, sp, #20	; 0x14
  532240:	e79b300c 	ldr	r3, [fp, ip]
  532244:	e5933000 	ldr	r3, [r3]
  532248:	e58d3024 	str	r3, [sp, #36]
  53224c:	ebf8fb58 	bl	370fb4 <memcpy@plt>
  532250:	e35a0000 	cmp	sl, #0	; 0x0
  532254:	da00002a 	ble	532304 <_Z7DecryptPciiPh+0xf4>
  532258:	e59d801c 	ldr	r8, [sp, #28]
  53225c:	e28d900c 	add	r9, sp, #12	; 0xc
  532260:	e59d7020 	ldr	r7, [sp, #32]
  532264:	e59d6014 	ldr	r6, [sp, #20]
  532268:	e59d5018 	ldr	r5, [sp, #24]
  53226c:	e35a0008 	cmp	sl, #8	; 0x8
  532270:	b1a0200a 	movlt	r2, sl
  532274:	a3a02008 	movge	r2, #8	; 0x8
  532278:	e1a00009 	mov	r0, r9
  53227c:	e1a01004 	mov	r1, r4
  532280:	e24aa008 	sub	sl, sl, #8	; 0x8
  532284:	ebf8fb4a 	bl	370fb4 <memcpy@plt>
  532288:	e3032720 	movw	r2, #14112	; 0x3720
  53228c:	e59dc00c 	ldr	ip, [sp, #12]
  532290:	e34c26ef 	movt	r2, #50927	; 0xc6ef
  532294:	e59d3010 	ldr	r3, [sp, #16]
  532298:	e088020c 	add	r0, r8, ip, lsl #4
  53229c:	e08712ac 	add	r1, r7, ip, lsr #5
  5322a0:	e0201001 	eor	r1, r0, r1
  5322a4:	e082000c 	add	r0, r2, ip
  5322a8:	e0211000 	eor	r1, r1, r0
  5322ac:	e0613003 	rsb	r3, r1, r3
  5322b0:	e0831002 	add	r1, r3, r2
  5322b4:	e2822461 	add	r2, r2, #1627389952	; 0x61000000
  5322b8:	e2822732 	add	r2, r2, #13107200	; 0xc80000
  5322bc:	e086e203 	add	lr, r6, r3, lsl #4
  5322c0:	e2822c86 	add	r2, r2, #34304	; 0x8600
  5322c4:	e08502a3 	add	r0, r5, r3, lsr #5
  5322c8:	e2822047 	add	r2, r2, #71	; 0x47
  5322cc:	e02e0000 	eor	r0, lr, r0
  5322d0:	e3520000 	cmp	r2, #0	; 0x0
  5322d4:	e0201001 	eor	r1, r0, r1
  5322d8:	e061c00c 	rsb	ip, r1, ip
  5322dc:	1affffed 	bne	532298 <_Z7DecryptPciiPh+0x88>
  5322e0:	e1a00004 	mov	r0, r4
  5322e4:	e1a01009 	mov	r1, r9
  5322e8:	e3a02008 	mov	r2, #8	; 0x8
  5322ec:	e58dc00c 	str	ip, [sp, #12]
  5322f0:	e58d3010 	str	r3, [sp, #16]
  5322f4:	ebf8fb2e 	bl	370fb4 <memcpy@plt>
  5322f8:	e35a0000 	cmp	sl, #0	; 0x0
  5322fc:	c2844008 	addgt	r4, r4, #8	; 0x8
  532300:	caffffd9 	bgt	53226c <_Z7DecryptPciiPh+0x5c>
  532304:	e59d2004 	ldr	r2, [sp, #4]
  532308:	e79b3002 	ldr	r3, [fp, r2]
  53230c:	e59d2024 	ldr	r2, [sp, #36]
  532310:	e5933000 	ldr	r3, [r3]
  532314:	e1520003 	cmp	r2, r3
  532318:	1a000001 	bne	532324 <_Z7DecryptPciiPh+0x114>
  53231c:	e28dd02c 	add	sp, sp, #44	; 0x2c
  532320:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  532324:	ebf8f9c0 	bl	370a2c <__stack_chk_fail@plt>
  532328:	00004038 	.word	0x00004038
  53232c:	00953274 	.word	0x00953274
