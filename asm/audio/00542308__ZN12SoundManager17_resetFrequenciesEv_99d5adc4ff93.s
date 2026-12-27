/* _ZN12SoundManager17_resetFrequenciesEv
 * SoundManager::_resetFrequencies()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34597
 * Address: 0x00542308  Size: 0xd8
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager; source candidate from embedded path
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Alias symbol indices: 34597
 * Status: analysis listing
 */

00542308 <_ZN12SoundManager17_resetFrequenciesEv>:
  542308:	e59f30c8 	ldr	r3, [pc, #200]	; 5423d8 <_ZN12SoundManager17_resetFrequenciesEv+0xd0>
  54230c:	e92d00f0 	push	{r4, r5, r6, r7}
  542310:	e59f70c4 	ldr	r7, [pc, #196]	; 5423dc <_ZN12SoundManager17_resetFrequenciesEv+0xd4>
  542314:	e08f3003 	add	r3, pc, r3
  542318:	e7932007 	ldr	r2, [r3, r7]
  54231c:	e592c000 	ldr	ip, [r2]
  542320:	e35c0000 	cmp	ip, #0	; 0x0
  542324:	d3a02000 	movle	r2, #0	; 0x0
  542328:	da000007 	ble	54234c <_ZN12SoundManager17_resetFrequenciesEv+0x44>
  54232c:	e3a02000 	mov	r2, #0	; 0x0
  542330:	e1a04002 	mov	r4, r2
  542334:	e59010dc 	ldr	r1, [r0, #220]
  542338:	e7814102 	str	r4, [r1, r2, lsl #2]
  54233c:	e2822001 	add	r2, r2, #1	; 0x1
  542340:	e152000c 	cmp	r2, ip
  542344:	1afffffa 	bne	542334 <_ZN12SoundManager17_resetFrequenciesEv+0x2c>
  542348:	e1a0200c 	mov	r2, ip
  54234c:	e7931007 	ldr	r1, [r3, r7]
  542350:	e5915004 	ldr	r5, [r1, #4]
  542354:	e08c5005 	add	r5, ip, r5
  542358:	e1550002 	cmp	r5, r2
  54235c:	da00000c 	ble	542394 <_ZN12SoundManager17_resetFrequenciesEv+0x8c>
  542360:	e1a0c102 	lsl	ip, r2, #2
  542364:	e1a01002 	mov	r1, r2
  542368:	e3a06001 	mov	r6, #1	; 0x1
  54236c:	e2811001 	add	r1, r1, #1	; 0x1
  542370:	e59040dc 	ldr	r4, [r0, #220]
  542374:	e1510005 	cmp	r1, r5
  542378:	e784600c 	str	r6, [r4, ip]
  54237c:	e28cc004 	add	ip, ip, #4	; 0x4
  542380:	1afffff9 	bne	54236c <_ZN12SoundManager17_resetFrequenciesEv+0x64>
  542384:	e1e01002 	mvn	r1, r2
  542388:	e2822001 	add	r2, r2, #1	; 0x1
  54238c:	e0811005 	add	r1, r1, r5
  542390:	e0822001 	add	r2, r2, r1
  542394:	e7933007 	ldr	r3, [r3, r7]
  542398:	e5933008 	ldr	r3, [r3, #8]
  54239c:	e0855003 	add	r5, r5, r3
  5423a0:	e1550002 	cmp	r5, r2
  5423a4:	da000007 	ble	5423c8 <_ZN12SoundManager17_resetFrequenciesEv+0xc0>
  5423a8:	e1a03102 	lsl	r3, r2, #2
  5423ac:	e3a0c002 	mov	ip, #2	; 0x2
  5423b0:	e2822001 	add	r2, r2, #1	; 0x1
  5423b4:	e59010dc 	ldr	r1, [r0, #220]
  5423b8:	e1520005 	cmp	r2, r5
  5423bc:	e781c003 	str	ip, [r1, r3]
  5423c0:	e2833004 	add	r3, r3, #4	; 0x4
  5423c4:	1afffff9 	bne	5423b0 <_ZN12SoundManager17_resetFrequenciesEv+0xa8>
  5423c8:	e59030d4 	ldr	r3, [r0, #212]
  5423cc:	e58030d8 	str	r3, [r0, #216]
  5423d0:	e8bd00f0 	pop	{r4, r5, r6, r7}
  5423d4:	e12fff1e 	bx	lr
  5423d8:	00943190 	.word	0x00943190
  5423dc:	00003f64 	.word	0x00003f64
