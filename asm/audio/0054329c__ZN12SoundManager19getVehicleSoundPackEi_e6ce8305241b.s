/* _ZN12SoundManager19getVehicleSoundPackEi
 * SoundManager::getVehicleSoundPack(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5997
 * Address: 0x0054329c  Size: 0x74
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager; source candidate from embedded path
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Alias symbol indices: 5997
 * Status: analysis listing
 */

0054329c <_ZN12SoundManager19getVehicleSoundPackEi>:
  54329c:	e59f3064 	ldr	r3, [pc, #100]	; 543308 <_ZN12SoundManager19getVehicleSoundPackEi+0x6c>
  5432a0:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  5432a4:	e79f3003 	ldr	r3, [pc, r3]
  5432a8:	e5934000 	ldr	r4, [r3]
  5432ac:	e3540000 	cmp	r4, #0	; 0x0
  5432b0:	da00000f 	ble	5432f4 <_ZN12SoundManager19getVehicleSoundPackEi+0x58>
  5432b4:	e59f3050 	ldr	r3, [pc, #80]	; 54330c <_ZN12SoundManager19getVehicleSoundPackEi+0x70>
  5432b8:	e79f3003 	ldr	r3, [pc, r3]
  5432bc:	e5932000 	ldr	r2, [r3]
  5432c0:	e5921000 	ldr	r1, [r2]
  5432c4:	e59130a0 	ldr	r3, [r1, #160]
  5432c8:	e1530000 	cmp	r3, r0
  5432cc:	13a03000 	movne	r3, #0	; 0x0
  5432d0:	1a000004 	bne	5432e8 <_ZN12SoundManager19getVehicleSoundPackEi+0x4c>
  5432d4:	ea000009 	b	543300 <_ZN12SoundManager19getVehicleSoundPackEi+0x64>
  5432d8:	e5b21004 	ldr	r1, [r2, #4]!
  5432dc:	e591c0a0 	ldr	ip, [r1, #160]
  5432e0:	e15c0000 	cmp	ip, r0
  5432e4:	0a000005 	beq	543300 <_ZN12SoundManager19getVehicleSoundPackEi+0x64>
  5432e8:	e2833001 	add	r3, r3, #1	; 0x1
  5432ec:	e1530004 	cmp	r3, r4
  5432f0:	1afffff8 	bne	5432d8 <_ZN12SoundManager19getVehicleSoundPackEi+0x3c>
  5432f4:	e3a00000 	mov	r0, #0	; 0x0
  5432f8:	e8bd0010 	pop	{r4}
  5432fc:	e12fff1e 	bx	lr
  543300:	e1a00001 	mov	r0, r1
  543304:	eafffffb 	b	5432f8 <_ZN12SoundManager19getVehicleSoundPackEi+0x5c>
  543308:	009466ec 	.word	0x009466ec
  54330c:	00944a38 	.word	0x00944a38
