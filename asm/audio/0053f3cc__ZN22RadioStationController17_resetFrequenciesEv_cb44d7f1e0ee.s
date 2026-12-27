/* _ZN22RadioStationController17_resetFrequenciesEv
 * RadioStationController::_resetFrequencies()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16345
 * Address: 0x0053f3cc  Size: 0xd8
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:RadioStationController; source candidate from embedded path
 * Source file candidate: RadioStationController.cpp
 * Section: .text
 * Alias symbol indices: 16345
 * Status: analysis listing
 */

0053f3cc <_ZN22RadioStationController17_resetFrequenciesEv>:
  53f3cc:	e59f30c8 	ldr	r3, [pc, #200]	; 53f49c <_ZN22RadioStationController17_resetFrequenciesEv+0xd0>
  53f3d0:	e92d00f0 	push	{r4, r5, r6, r7}
  53f3d4:	e59f70c4 	ldr	r7, [pc, #196]	; 53f4a0 <_ZN22RadioStationController17_resetFrequenciesEv+0xd4>
  53f3d8:	e08f3003 	add	r3, pc, r3
  53f3dc:	e7932007 	ldr	r2, [r3, r7]
  53f3e0:	e592c000 	ldr	ip, [r2]
  53f3e4:	e35c0000 	cmp	ip, #0	; 0x0
  53f3e8:	d3a02000 	movle	r2, #0	; 0x0
  53f3ec:	da000007 	ble	53f410 <_ZN22RadioStationController17_resetFrequenciesEv+0x44>
  53f3f0:	e3a02000 	mov	r2, #0	; 0x0
  53f3f4:	e1a04002 	mov	r4, r2
  53f3f8:	e5901040 	ldr	r1, [r0, #64]
  53f3fc:	e7814102 	str	r4, [r1, r2, lsl #2]
  53f400:	e2822001 	add	r2, r2, #1	; 0x1
  53f404:	e152000c 	cmp	r2, ip
  53f408:	1afffffa 	bne	53f3f8 <_ZN22RadioStationController17_resetFrequenciesEv+0x2c>
  53f40c:	e1a0200c 	mov	r2, ip
  53f410:	e7931007 	ldr	r1, [r3, r7]
  53f414:	e5915004 	ldr	r5, [r1, #4]
  53f418:	e08c5005 	add	r5, ip, r5
  53f41c:	e1550002 	cmp	r5, r2
  53f420:	da00000c 	ble	53f458 <_ZN22RadioStationController17_resetFrequenciesEv+0x8c>
  53f424:	e1a0c102 	lsl	ip, r2, #2
  53f428:	e1a01002 	mov	r1, r2
  53f42c:	e3a06001 	mov	r6, #1	; 0x1
  53f430:	e2811001 	add	r1, r1, #1	; 0x1
  53f434:	e5904040 	ldr	r4, [r0, #64]
  53f438:	e1510005 	cmp	r1, r5
  53f43c:	e784600c 	str	r6, [r4, ip]
  53f440:	e28cc004 	add	ip, ip, #4	; 0x4
  53f444:	1afffff9 	bne	53f430 <_ZN22RadioStationController17_resetFrequenciesEv+0x64>
  53f448:	e1e01002 	mvn	r1, r2
  53f44c:	e2822001 	add	r2, r2, #1	; 0x1
  53f450:	e0811005 	add	r1, r1, r5
  53f454:	e0822001 	add	r2, r2, r1
  53f458:	e7933007 	ldr	r3, [r3, r7]
  53f45c:	e5933008 	ldr	r3, [r3, #8]
  53f460:	e0855003 	add	r5, r5, r3
  53f464:	e1550002 	cmp	r5, r2
  53f468:	da000007 	ble	53f48c <_ZN22RadioStationController17_resetFrequenciesEv+0xc0>
  53f46c:	e1a03102 	lsl	r3, r2, #2
  53f470:	e3a0c002 	mov	ip, #2	; 0x2
  53f474:	e2822001 	add	r2, r2, #1	; 0x1
  53f478:	e5901040 	ldr	r1, [r0, #64]
  53f47c:	e1520005 	cmp	r2, r5
  53f480:	e781c003 	str	ip, [r1, r3]
  53f484:	e2833004 	add	r3, r3, #4	; 0x4
  53f488:	1afffff9 	bne	53f474 <_ZN22RadioStationController17_resetFrequenciesEv+0xa8>
  53f48c:	e590303c 	ldr	r3, [r0, #60]
  53f490:	e5803044 	str	r3, [r0, #68]
  53f494:	e8bd00f0 	pop	{r4, r5, r6, r7}
  53f498:	e12fff1e 	bx	lr
  53f49c:	009460cc 	.word	0x009460cc
  53f4a0:	00000af4 	.word	0x00000af4
