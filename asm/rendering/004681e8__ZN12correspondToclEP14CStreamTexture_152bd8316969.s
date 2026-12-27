/* _ZN12correspondToclEP14CStreamTexture
 * correspondTo::operator()(CStreamTexture*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29689
 * Address: 0x004681e8  Size: 0x16c
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:correspondTo
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 29689
 * Status: analysis listing
 */

004681e8 <_ZN12correspondToclEP14CStreamTexture>:
  4681e8:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  4681ec:	e5902000 	ldr	r2, [r0]
  4681f0:	e5913098 	ldr	r3, [r1, #152]
  4681f4:	e1520003 	cmp	r2, r3
  4681f8:	0a00003f 	beq	4682fc <_ZN12correspondToclEP14CStreamTexture+0x114>
  4681fc:	e591309c 	ldr	r3, [r1, #156]
  468200:	e1520003 	cmp	r2, r3
  468204:	0a00003c 	beq	4682fc <_ZN12correspondToclEP14CStreamTexture+0x114>
  468208:	e5d130cc 	ldrb	r3, [r1, #204]
  46820c:	e3530000 	cmp	r3, #0	; 0x0
  468210:	01a00003 	moveq	r0, r3
  468214:	0a000031 	beq	4682e0 <_ZN12correspondToclEP14CStreamTexture+0xf8>
  468218:	e59100a8 	ldr	r0, [r1, #168]
  46821c:	e59130a4 	ldr	r3, [r1, #164]
  468220:	e063c000 	rsb	ip, r3, r0
  468224:	e1a0124c 	asr	r1, ip, #4
  468228:	e1a0c14c 	asr	ip, ip, #2
  46822c:	e3510000 	cmp	r1, #0	; 0x0
  468230:	da000021 	ble	4682bc <_ZN12correspondToclEP14CStreamTexture+0xd4>
  468234:	e593c000 	ldr	ip, [r3]
  468238:	e152000c 	cmp	r2, ip
  46823c:	0a000025 	beq	4682d8 <_ZN12correspondToclEP14CStreamTexture+0xf0>
  468240:	e5934004 	ldr	r4, [r3, #4]
  468244:	e283c004 	add	ip, r3, #4	; 0x4
  468248:	e1520004 	cmp	r2, r4
  46824c:	0a000026 	beq	4682ec <_ZN12correspondToclEP14CStreamTexture+0x104>
  468250:	e59c4004 	ldr	r4, [ip, #4]
  468254:	e28cc004 	add	ip, ip, #4	; 0x4
  468258:	e1520004 	cmp	r2, r4
  46825c:	0a000022 	beq	4682ec <_ZN12correspondToclEP14CStreamTexture+0x104>
  468260:	e59c4004 	ldr	r4, [ip, #4]
  468264:	e28cc004 	add	ip, ip, #4	; 0x4
  468268:	e1520004 	cmp	r2, r4
  46826c:	1a00000d 	bne	4682a8 <_ZN12correspondToclEP14CStreamTexture+0xc0>
  468270:	ea00001d 	b	4682ec <_ZN12correspondToclEP14CStreamTexture+0x104>
  468274:	e593c010 	ldr	ip, [r3, #16]
  468278:	e152000c 	cmp	r2, ip
  46827c:	0a000020 	beq	468304 <_ZN12correspondToclEP14CStreamTexture+0x11c>
  468280:	e593c014 	ldr	ip, [r3, #20]
  468284:	e152000c 	cmp	r2, ip
  468288:	0a00001f 	beq	46830c <_ZN12correspondToclEP14CStreamTexture+0x124>
  46828c:	e593c018 	ldr	ip, [r3, #24]
  468290:	e152000c 	cmp	r2, ip
  468294:	0a00001f 	beq	468318 <_ZN12correspondToclEP14CStreamTexture+0x130>
  468298:	e2833010 	add	r3, r3, #16	; 0x10
  46829c:	e593c00c 	ldr	ip, [r3, #12]
  4682a0:	e152000c 	cmp	r2, ip
  4682a4:	0a00000f 	beq	4682e8 <_ZN12correspondToclEP14CStreamTexture+0x100>
  4682a8:	e2511001 	subs	r1, r1, #1	; 0x1
  4682ac:	1afffff0 	bne	468274 <_ZN12correspondToclEP14CStreamTexture+0x8c>
  4682b0:	e2833010 	add	r3, r3, #16	; 0x10
  4682b4:	e063c000 	rsb	ip, r3, r0
  4682b8:	e1a0c14c 	asr	ip, ip, #2
  4682bc:	e35c0002 	cmp	ip, #2	; 0x2
  4682c0:	0a00001b 	beq	468334 <_ZN12correspondToclEP14CStreamTexture+0x14c>
  4682c4:	e35c0003 	cmp	ip, #3	; 0x3
  4682c8:	0a000015 	beq	468324 <_ZN12correspondToclEP14CStreamTexture+0x13c>
  4682cc:	e35c0001 	cmp	ip, #1	; 0x1
  4682d0:	0a00001b 	beq	468344 <_ZN12correspondToclEP14CStreamTexture+0x15c>
  4682d4:	e1a03000 	mov	r3, r0
  4682d8:	e0500003 	subs	r0, r0, r3
  4682dc:	13a00001 	movne	r0, #1	; 0x1
  4682e0:	e8bd0010 	pop	{r4}
  4682e4:	e12fff1e 	bx	lr
  4682e8:	e283c00c 	add	ip, r3, #12	; 0xc
  4682ec:	e1a0300c 	mov	r3, ip
  4682f0:	e0500003 	subs	r0, r0, r3
  4682f4:	13a00001 	movne	r0, #1	; 0x1
  4682f8:	eafffff8 	b	4682e0 <_ZN12correspondToclEP14CStreamTexture+0xf8>
  4682fc:	e3a00001 	mov	r0, #1	; 0x1
  468300:	eafffff6 	b	4682e0 <_ZN12correspondToclEP14CStreamTexture+0xf8>
  468304:	e2833010 	add	r3, r3, #16	; 0x10
  468308:	eafffff2 	b	4682d8 <_ZN12correspondToclEP14CStreamTexture+0xf0>
  46830c:	e283c014 	add	ip, r3, #20	; 0x14
  468310:	e1a0300c 	mov	r3, ip
  468314:	eafffff5 	b	4682f0 <_ZN12correspondToclEP14CStreamTexture+0x108>
  468318:	e283c018 	add	ip, r3, #24	; 0x18
  46831c:	e1a0300c 	mov	r3, ip
  468320:	eafffff2 	b	4682f0 <_ZN12correspondToclEP14CStreamTexture+0x108>
  468324:	e5931000 	ldr	r1, [r3]
  468328:	e1520001 	cmp	r2, r1
  46832c:	0affffe9 	beq	4682d8 <_ZN12correspondToclEP14CStreamTexture+0xf0>
  468330:	e2833004 	add	r3, r3, #4	; 0x4
  468334:	e5931000 	ldr	r1, [r3]
  468338:	e1520001 	cmp	r2, r1
  46833c:	0affffe5 	beq	4682d8 <_ZN12correspondToclEP14CStreamTexture+0xf0>
  468340:	e2833004 	add	r3, r3, #4	; 0x4
  468344:	e5931000 	ldr	r1, [r3]
  468348:	e1520001 	cmp	r2, r1
  46834c:	11a03000 	movne	r3, r0
  468350:	eaffffe0 	b	4682d8 <_ZN12correspondToclEP14CStreamTexture+0xf0>
