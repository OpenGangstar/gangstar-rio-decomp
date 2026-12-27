/* _ZN8SpawnMgr6RemoveEP11LevelObject
 * SpawnMgr::Remove(LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22219
 * Address: 0x004bccb4  Size: 0x2c8
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnMgr
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 22219
 * Status: analysis listing
 */

004bccb4 <_ZN8SpawnMgr6RemoveEP11LevelObject>:
  4bccb4:	e30e30a0 	movw	r3, #57504	; 0xe0a0
  4bccb8:	e92d4070 	push	{r4, r5, r6, lr}
  4bccbc:	e1a04000 	mov	r4, r0
  4bccc0:	e7900003 	ldr	r0, [r0, r3]
  4bccc4:	e30e30a4 	movw	r3, #57508	; 0xe0a4
  4bccc8:	e7942003 	ldr	r2, [r4, r3]
  4bcccc:	e060c002 	rsb	ip, r0, r2
  4bccd0:	e1a0324c 	asr	r3, ip, #4
  4bccd4:	e1a0c14c 	asr	ip, ip, #2
  4bccd8:	e3530000 	cmp	r3, #0	; 0x0
  4bccdc:	da000021 	ble	4bcd68 <_ZN8SpawnMgr6RemoveEP11LevelObject+0xb4>
  4bcce0:	e590c000 	ldr	ip, [r0]
  4bcce4:	e15c0001 	cmp	ip, r1
  4bcce8:	0a000025 	beq	4bcd84 <_ZN8SpawnMgr6RemoveEP11LevelObject+0xd0>
  4bccec:	e5905004 	ldr	r5, [r0, #4]
  4bccf0:	e280c004 	add	ip, r0, #4	; 0x4
  4bccf4:	e1550001 	cmp	r5, r1
  4bccf8:	0a000030 	beq	4bcdc0 <_ZN8SpawnMgr6RemoveEP11LevelObject+0x10c>
  4bccfc:	e59c5004 	ldr	r5, [ip, #4]
  4bcd00:	e28cc004 	add	ip, ip, #4	; 0x4
  4bcd04:	e1550001 	cmp	r5, r1
  4bcd08:	0a00002c 	beq	4bcdc0 <_ZN8SpawnMgr6RemoveEP11LevelObject+0x10c>
  4bcd0c:	e59c5004 	ldr	r5, [ip, #4]
  4bcd10:	e28cc004 	add	ip, ip, #4	; 0x4
  4bcd14:	e1550001 	cmp	r5, r1
  4bcd18:	1a00000d 	bne	4bcd54 <_ZN8SpawnMgr6RemoveEP11LevelObject+0xa0>
  4bcd1c:	ea000027 	b	4bcdc0 <_ZN8SpawnMgr6RemoveEP11LevelObject+0x10c>
  4bcd20:	e590c010 	ldr	ip, [r0, #16]
  4bcd24:	e15c0001 	cmp	ip, r1
  4bcd28:	0a000077 	beq	4bcf0c <_ZN8SpawnMgr6RemoveEP11LevelObject+0x258>
  4bcd2c:	e590c014 	ldr	ip, [r0, #20]
  4bcd30:	e15c0001 	cmp	ip, r1
  4bcd34:	0a000076 	beq	4bcf14 <_ZN8SpawnMgr6RemoveEP11LevelObject+0x260>
  4bcd38:	e590c018 	ldr	ip, [r0, #24]
  4bcd3c:	e15c0001 	cmp	ip, r1
  4bcd40:	0a000076 	beq	4bcf20 <_ZN8SpawnMgr6RemoveEP11LevelObject+0x26c>
  4bcd44:	e590c01c 	ldr	ip, [r0, #28]
  4bcd48:	e2800010 	add	r0, r0, #16	; 0x10
  4bcd4c:	e15c0001 	cmp	ip, r1
  4bcd50:	0a000019 	beq	4bcdbc <_ZN8SpawnMgr6RemoveEP11LevelObject+0x108>
  4bcd54:	e2533001 	subs	r3, r3, #1	; 0x1
  4bcd58:	1afffff0 	bne	4bcd20 <_ZN8SpawnMgr6RemoveEP11LevelObject+0x6c>
  4bcd5c:	e2800010 	add	r0, r0, #16	; 0x10
  4bcd60:	e060c002 	rsb	ip, r0, r2
  4bcd64:	e1a0c14c 	asr	ip, ip, #2
  4bcd68:	e35c0002 	cmp	ip, #2	; 0x2
  4bcd6c:	0a00005e 	beq	4bceec <_ZN8SpawnMgr6RemoveEP11LevelObject+0x238>
  4bcd70:	e35c0003 	cmp	ip, #3	; 0x3
  4bcd74:	0a000058 	beq	4bcedc <_ZN8SpawnMgr6RemoveEP11LevelObject+0x228>
  4bcd78:	e35c0001 	cmp	ip, #1	; 0x1
  4bcd7c:	0a00005e 	beq	4bcefc <_ZN8SpawnMgr6RemoveEP11LevelObject+0x248>
  4bcd80:	e1a00002 	mov	r0, r2
  4bcd84:	e1520000 	cmp	r2, r0
  4bcd88:	0a00000f 	beq	4bcdcc <_ZN8SpawnMgr6RemoveEP11LevelObject+0x118>
  4bcd8c:	e2801004 	add	r1, r0, #4	; 0x4
  4bcd90:	e1520001 	cmp	r2, r1
  4bcd94:	0a000004 	beq	4bcdac <_ZN8SpawnMgr6RemoveEP11LevelObject+0xf8>
  4bcd98:	e0612002 	rsb	r2, r1, r2
  4bcd9c:	e3c22003 	bic	r2, r2, #3	; 0x3
  4bcda0:	ebface22 	bl	370630 <_ZN3glf11GlobalsBaseD1Ev-0xf18>
  4bcda4:	e30e30a4 	movw	r3, #57508	; 0xe0a4
  4bcda8:	e7941003 	ldr	r1, [r4, r3]
  4bcdac:	e30e30a4 	movw	r3, #57508	; 0xe0a4
  4bcdb0:	e2411004 	sub	r1, r1, #4	; 0x4
  4bcdb4:	e7841003 	str	r1, [r4, r3]
  4bcdb8:	e8bd8070 	pop	{r4, r5, r6, pc}
  4bcdbc:	e280c00c 	add	ip, r0, #12	; 0xc
  4bcdc0:	e1a0000c 	mov	r0, ip
  4bcdc4:	e1520000 	cmp	r2, r0
  4bcdc8:	1affffef 	bne	4bcd8c <_ZN8SpawnMgr6RemoveEP11LevelObject+0xd8>
  4bcdcc:	e30e30ac 	movw	r3, #57516	; 0xe0ac
  4bcdd0:	e7940003 	ldr	r0, [r4, r3]
  4bcdd4:	e30e30b0 	movw	r3, #57520	; 0xe0b0
  4bcdd8:	e7942003 	ldr	r2, [r4, r3]
  4bcddc:	e060c002 	rsb	ip, r0, r2
  4bcde0:	e1a0324c 	asr	r3, ip, #4
  4bcde4:	e3530000 	cmp	r3, #0	; 0x0
  4bcde8:	da000020 	ble	4bce70 <_ZN8SpawnMgr6RemoveEP11LevelObject+0x1bc>
  4bcdec:	e590c000 	ldr	ip, [r0]
  4bcdf0:	e15c0001 	cmp	ip, r1
  4bcdf4:	0a000025 	beq	4bce90 <_ZN8SpawnMgr6RemoveEP11LevelObject+0x1dc>
  4bcdf8:	e5905004 	ldr	r5, [r0, #4]
  4bcdfc:	e280c004 	add	ip, r0, #4	; 0x4
  4bce00:	e1550001 	cmp	r5, r1
  4bce04:	0a000030 	beq	4bcecc <_ZN8SpawnMgr6RemoveEP11LevelObject+0x218>
  4bce08:	e59c5004 	ldr	r5, [ip, #4]
  4bce0c:	e28cc004 	add	ip, ip, #4	; 0x4
  4bce10:	e1550001 	cmp	r5, r1
  4bce14:	0a00002c 	beq	4bcecc <_ZN8SpawnMgr6RemoveEP11LevelObject+0x218>
  4bce18:	e59c5004 	ldr	r5, [ip, #4]
  4bce1c:	e28cc004 	add	ip, ip, #4	; 0x4
  4bce20:	e1550001 	cmp	r5, r1
  4bce24:	1a00000d 	bne	4bce60 <_ZN8SpawnMgr6RemoveEP11LevelObject+0x1ac>
  4bce28:	ea000027 	b	4bcecc <_ZN8SpawnMgr6RemoveEP11LevelObject+0x218>
  4bce2c:	e590c010 	ldr	ip, [r0, #16]
  4bce30:	e15c0001 	cmp	ip, r1
  4bce34:	0a00003c 	beq	4bcf2c <_ZN8SpawnMgr6RemoveEP11LevelObject+0x278>
  4bce38:	e590c014 	ldr	ip, [r0, #20]
  4bce3c:	e15c0001 	cmp	ip, r1
  4bce40:	0a00003b 	beq	4bcf34 <_ZN8SpawnMgr6RemoveEP11LevelObject+0x280>
  4bce44:	e590c018 	ldr	ip, [r0, #24]
  4bce48:	e15c0001 	cmp	ip, r1
  4bce4c:	0a00003b 	beq	4bcf40 <_ZN8SpawnMgr6RemoveEP11LevelObject+0x28c>
  4bce50:	e590c01c 	ldr	ip, [r0, #28]
  4bce54:	e2800010 	add	r0, r0, #16	; 0x10
  4bce58:	e15c0001 	cmp	ip, r1
  4bce5c:	0a000019 	beq	4bcec8 <_ZN8SpawnMgr6RemoveEP11LevelObject+0x214>
  4bce60:	e2533001 	subs	r3, r3, #1	; 0x1
  4bce64:	1afffff0 	bne	4bce2c <_ZN8SpawnMgr6RemoveEP11LevelObject+0x178>
  4bce68:	e2800010 	add	r0, r0, #16	; 0x10
  4bce6c:	e060c002 	rsb	ip, r0, r2
  4bce70:	e1a0c14c 	asr	ip, ip, #2
  4bce74:	e35c0002 	cmp	ip, #2	; 0x2
  4bce78:	0a000037 	beq	4bcf5c <_ZN8SpawnMgr6RemoveEP11LevelObject+0x2a8>
  4bce7c:	e35c0003 	cmp	ip, #3	; 0x3
  4bce80:	0a000031 	beq	4bcf4c <_ZN8SpawnMgr6RemoveEP11LevelObject+0x298>
  4bce84:	e35c0001 	cmp	ip, #1	; 0x1
  4bce88:	0a000037 	beq	4bcf6c <_ZN8SpawnMgr6RemoveEP11LevelObject+0x2b8>
  4bce8c:	e1a00002 	mov	r0, r2
  4bce90:	e1520000 	cmp	r2, r0
  4bce94:	08bd8070 	popeq	{r4, r5, r6, pc}
  4bce98:	e2801004 	add	r1, r0, #4	; 0x4
  4bce9c:	e1520001 	cmp	r2, r1
  4bcea0:	0a000004 	beq	4bceb8 <_ZN8SpawnMgr6RemoveEP11LevelObject+0x204>
  4bcea4:	e0612002 	rsb	r2, r1, r2
  4bcea8:	e3c22003 	bic	r2, r2, #3	; 0x3
  4bceac:	ebfacddf 	bl	370630 <_ZN3glf11GlobalsBaseD1Ev-0xf18>
  4bceb0:	e30e30b0 	movw	r3, #57520	; 0xe0b0
  4bceb4:	e7941003 	ldr	r1, [r4, r3]
  4bceb8:	e30e30b0 	movw	r3, #57520	; 0xe0b0
  4bcebc:	e2411004 	sub	r1, r1, #4	; 0x4
  4bcec0:	e7841003 	str	r1, [r4, r3]
  4bcec4:	e8bd8070 	pop	{r4, r5, r6, pc}
  4bcec8:	e280c00c 	add	ip, r0, #12	; 0xc
  4bcecc:	e1a0000c 	mov	r0, ip
  4bced0:	e1520000 	cmp	r2, r0
  4bced4:	1affffef 	bne	4bce98 <_ZN8SpawnMgr6RemoveEP11LevelObject+0x1e4>
  4bced8:	e8bd8070 	pop	{r4, r5, r6, pc}
  4bcedc:	e5903000 	ldr	r3, [r0]
  4bcee0:	e1530001 	cmp	r3, r1
  4bcee4:	0affffa6 	beq	4bcd84 <_ZN8SpawnMgr6RemoveEP11LevelObject+0xd0>
  4bcee8:	e2800004 	add	r0, r0, #4	; 0x4
  4bceec:	e5903000 	ldr	r3, [r0]
  4bcef0:	e1530001 	cmp	r3, r1
  4bcef4:	0affffa2 	beq	4bcd84 <_ZN8SpawnMgr6RemoveEP11LevelObject+0xd0>
  4bcef8:	e2800004 	add	r0, r0, #4	; 0x4
  4bcefc:	e5903000 	ldr	r3, [r0]
  4bcf00:	e1530001 	cmp	r3, r1
  4bcf04:	11a00002 	movne	r0, r2
  4bcf08:	eaffff9d 	b	4bcd84 <_ZN8SpawnMgr6RemoveEP11LevelObject+0xd0>
  4bcf0c:	e2800010 	add	r0, r0, #16	; 0x10
  4bcf10:	eaffff9b 	b	4bcd84 <_ZN8SpawnMgr6RemoveEP11LevelObject+0xd0>
  4bcf14:	e280c014 	add	ip, r0, #20	; 0x14
  4bcf18:	e1a0000c 	mov	r0, ip
  4bcf1c:	eaffffa8 	b	4bcdc4 <_ZN8SpawnMgr6RemoveEP11LevelObject+0x110>
  4bcf20:	e280c018 	add	ip, r0, #24	; 0x18
  4bcf24:	e1a0000c 	mov	r0, ip
  4bcf28:	eaffffa5 	b	4bcdc4 <_ZN8SpawnMgr6RemoveEP11LevelObject+0x110>
  4bcf2c:	e2800010 	add	r0, r0, #16	; 0x10
  4bcf30:	eaffffd6 	b	4bce90 <_ZN8SpawnMgr6RemoveEP11LevelObject+0x1dc>
  4bcf34:	e280c014 	add	ip, r0, #20	; 0x14
  4bcf38:	e1a0000c 	mov	r0, ip
  4bcf3c:	eaffffe3 	b	4bced0 <_ZN8SpawnMgr6RemoveEP11LevelObject+0x21c>
  4bcf40:	e280c018 	add	ip, r0, #24	; 0x18
  4bcf44:	e1a0000c 	mov	r0, ip
  4bcf48:	eaffffe0 	b	4bced0 <_ZN8SpawnMgr6RemoveEP11LevelObject+0x21c>
  4bcf4c:	e5903000 	ldr	r3, [r0]
  4bcf50:	e1530001 	cmp	r3, r1
  4bcf54:	0affffcd 	beq	4bce90 <_ZN8SpawnMgr6RemoveEP11LevelObject+0x1dc>
  4bcf58:	e2800004 	add	r0, r0, #4	; 0x4
  4bcf5c:	e5903000 	ldr	r3, [r0]
  4bcf60:	e1530001 	cmp	r3, r1
  4bcf64:	0affffc9 	beq	4bce90 <_ZN8SpawnMgr6RemoveEP11LevelObject+0x1dc>
  4bcf68:	e2800004 	add	r0, r0, #4	; 0x4
  4bcf6c:	e5903000 	ldr	r3, [r0]
  4bcf70:	e1530001 	cmp	r3, r1
  4bcf74:	11a00002 	movne	r0, r2
  4bcf78:	eaffffc4 	b	4bce90 <_ZN8SpawnMgr6RemoveEP11LevelObject+0x1dc>
