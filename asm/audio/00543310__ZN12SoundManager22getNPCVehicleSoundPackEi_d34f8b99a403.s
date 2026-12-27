/* _ZN12SoundManager22getNPCVehicleSoundPackEi
 * SoundManager::getNPCVehicleSoundPack(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11810
 * Address: 0x00543310  Size: 0x74
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager; source candidate from embedded path
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Alias symbol indices: 11810
 * Status: analysis listing
 */

00543310 <_ZN12SoundManager22getNPCVehicleSoundPackEi>:
  543310:	e59f3064 	ldr	r3, [pc, #100]	; 54337c <_ZN12SoundManager22getNPCVehicleSoundPackEi+0x6c>
  543314:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  543318:	e79f3003 	ldr	r3, [pc, r3]
  54331c:	e5934000 	ldr	r4, [r3]
  543320:	e3540000 	cmp	r4, #0	; 0x0
  543324:	da00000f 	ble	543368 <_ZN12SoundManager22getNPCVehicleSoundPackEi+0x58>
  543328:	e59f3050 	ldr	r3, [pc, #80]	; 543380 <_ZN12SoundManager22getNPCVehicleSoundPackEi+0x70>
  54332c:	e79f3003 	ldr	r3, [pc, r3]
  543330:	e5932000 	ldr	r2, [r3]
  543334:	e5921000 	ldr	r1, [r2]
  543338:	e5913004 	ldr	r3, [r1, #4]
  54333c:	e1530000 	cmp	r3, r0
  543340:	13a03000 	movne	r3, #0	; 0x0
  543344:	1a000004 	bne	54335c <_ZN12SoundManager22getNPCVehicleSoundPackEi+0x4c>
  543348:	ea000009 	b	543374 <_ZN12SoundManager22getNPCVehicleSoundPackEi+0x64>
  54334c:	e5b21004 	ldr	r1, [r2, #4]!
  543350:	e591c004 	ldr	ip, [r1, #4]
  543354:	e15c0000 	cmp	ip, r0
  543358:	0a000005 	beq	543374 <_ZN12SoundManager22getNPCVehicleSoundPackEi+0x64>
  54335c:	e2833001 	add	r3, r3, #1	; 0x1
  543360:	e1530004 	cmp	r3, r4
  543364:	1afffff8 	bne	54334c <_ZN12SoundManager22getNPCVehicleSoundPackEi+0x3c>
  543368:	e3a00000 	mov	r0, #0	; 0x0
  54336c:	e8bd0010 	pop	{r4}
  543370:	e12fff1e 	bx	lr
  543374:	e1a00001 	mov	r0, r1
  543378:	eafffffb 	b	54336c <_ZN12SoundManager22getNPCVehicleSoundPackEi+0x5c>
  54337c:	009452c8 	.word	0x009452c8
  543380:	0094316c 	.word	0x0094316c
