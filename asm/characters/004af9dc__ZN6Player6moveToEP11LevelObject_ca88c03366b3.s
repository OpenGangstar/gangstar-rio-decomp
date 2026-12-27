/* _ZN6Player6moveToEP11LevelObject
 * Player::moveTo(LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20459
 * Address: 0x004af9dc  Size: 0x124
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 20459
 * Status: analysis listing
 */

004af9dc <_ZN6Player6moveToEP11LevelObject>:
  4af9dc:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  4af9e0:	e1a0a000 	mov	sl, r0
  4af9e4:	e1a07001 	mov	r7, r1
  4af9e8:	eb0318c5 	bl	575d04 <_ZN9Character6moveToEP11LevelObject>
  4af9ec:	e59f3104 	ldr	r3, [pc, #260]	; 4afaf8 <_ZN6Player6moveToEP11LevelObject+0x11c>
  4af9f0:	e28a5ec9 	add	r5, sl, #3216	; 0xc90
  4af9f4:	e3a02001 	mov	r2, #1	; 0x1
  4af9f8:	e1a0000a 	mov	r0, sl
  4af9fc:	e79f3003 	ldr	r3, [pc, r3]
  4afa00:	e285500c 	add	r5, r5, #12	; 0xc
  4afa04:	e3a08000 	mov	r8, #0	; 0x0
  4afa08:	e5c32000 	strb	r2, [r3]
  4afa0c:	eb0018e4 	bl	4b5da4 <_ZN6Player9clearGotoEv>
  4afa10:	e5153004 	ldr	r3, [r5, #-4]
  4afa14:	e5952000 	ldr	r2, [r5]
  4afa18:	e0632002 	rsb	r2, r3, r2
  4afa1c:	e1b02122 	lsrs	r2, r2, #2
  4afa20:	13a06000 	movne	r6, #0	; 0x0
  4afa24:	11a04006 	movne	r4, r6
  4afa28:	1a00000d 	bne	4afa64 <_ZN6Player6moveToEP11LevelObject+0x88>
  4afa2c:	ea000024 	b	4afac4 <_ZN6Player6moveToEP11LevelObject+0xe8>
  4afa30:	e5153004 	ldr	r3, [r5, #-4]
  4afa34:	e1a01007 	mov	r1, r7
  4afa38:	e7933006 	ldr	r3, [r3, r6]
  4afa3c:	e1a00003 	mov	r0, r3
  4afa40:	e5933000 	ldr	r3, [r3]
  4afa44:	e1a0e00f 	mov	lr, pc
  4afa48:	e593f088 	ldr	pc, [r3, #136]
  4afa4c:	e5153004 	ldr	r3, [r5, #-4]
  4afa50:	e1a06004 	mov	r6, r4
  4afa54:	e5952000 	ldr	r2, [r5]
  4afa58:	e0632002 	rsb	r2, r3, r2
  4afa5c:	e1540142 	cmp	r4, r2, asr #2
  4afa60:	2a000017 	bcs	4afac4 <_ZN6Player6moveToEP11LevelObject+0xe8>
  4afa64:	e7933106 	ldr	r3, [r3, r6, lsl #2]
  4afa68:	e2844001 	add	r4, r4, #1	; 0x1
  4afa6c:	e1a06106 	lsl	r6, r6, #2
  4afa70:	e1a00003 	mov	r0, r3
  4afa74:	e5933000 	ldr	r3, [r3]
  4afa78:	e1a0e00f 	mov	lr, pc
  4afa7c:	e593f094 	ldr	pc, [r3, #148]
  4afa80:	e3500000 	cmp	r0, #0	; 0x0
  4afa84:	dafffff0 	ble	4afa4c <_ZN6Player6moveToEP11LevelObject+0x70>
  4afa88:	e597304c 	ldr	r3, [r7, #76]
  4afa8c:	e5d33020 	ldrb	r3, [r3, #32]
  4afa90:	e3530000 	cmp	r3, #0	; 0x0
  4afa94:	0affffe5 	beq	4afa30 <_ZN6Player6moveToEP11LevelObject+0x54>
  4afa98:	e3e01000 	mvn	r1, #0	; 0x0
  4afa9c:	e1a00007 	mov	r0, r7
  4afaa0:	eb05c096 	bl	61fd00 <_ZNK7Vehicle11getFreeSeatEi>
  4afaa4:	e3700001 	cmn	r0, #1	; 0x1
  4afaa8:	1affffe0 	bne	4afa30 <_ZN6Player6moveToEP11LevelObject+0x54>
  4afaac:	e5153004 	ldr	r3, [r5, #-4]
  4afab0:	e1a06004 	mov	r6, r4
  4afab4:	e5952000 	ldr	r2, [r5]
  4afab8:	e0632002 	rsb	r2, r3, r2
  4afabc:	e1540142 	cmp	r4, r2, asr #2
  4afac0:	3affffe7 	bcc	4afa64 <_ZN6Player6moveToEP11LevelObject+0x88>
  4afac4:	e2888001 	add	r8, r8, #1	; 0x1
  4afac8:	e285500c 	add	r5, r5, #12	; 0xc
  4afacc:	e3580003 	cmp	r8, #3	; 0x3
  4afad0:	1affffce 	bne	4afa10 <_ZN6Player6moveToEP11LevelObject+0x34>
  4afad4:	e1a0000a 	mov	r0, sl
  4afad8:	eb02ec89 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  4afadc:	e3500000 	cmp	r0, #0	; 0x0
  4afae0:	08bd87f0 	popeq	{r4, r5, r6, r7, r8, r9, sl, pc}
  4afae4:	e59f3010 	ldr	r3, [pc, #16]	; 4afafc <_ZN6Player6moveToEP11LevelObject+0x120>
  4afae8:	e3a015fa 	mov	r1, #1048576000	; 0x3e800000
  4afaec:	e79f0003 	ldr	r0, [pc, r3]
  4afaf0:	e8bd47f0 	pop	{r4, r5, r6, r7, r8, r9, sl, lr}
  4afaf4:	ea00437b 	b	4c08e8 <_ZN8SpawnMgr23IgnoreIgnoreSpawnRadiusEf>
  4afaf8:	009d99ac 	.word	0x009d99ac
  4afafc:	009d83ac 	.word	0x009d83ac
