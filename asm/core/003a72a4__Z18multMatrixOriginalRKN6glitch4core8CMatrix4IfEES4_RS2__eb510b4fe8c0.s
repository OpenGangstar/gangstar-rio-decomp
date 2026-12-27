/* _Z18multMatrixOriginalRKN6glitch4core8CMatrix4IfEES4_RS2_
 * multMatrixOriginal(glitch::core::CMatrix4<float> const&, glitch::core::CMatrix4<float> const&, glitch::core::CMatrix4<float>&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12901
 * Address: 0x003a72a4  Size: 0x34c
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:multMatrixOriginal
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 12901
 * Status: analysis listing
 */

003a72a4 <_Z18multMatrixOriginalRKN6glitch4core8CMatrix4IfEES4_RS2_>:
  3a72a4:	e3a03000 	mov	r3, #0	; 0x0
  3a72a8:	e5c23040 	strb	r3, [r2, #64]
  3a72ac:	ed907a04 	flds	s14, [r0, #16]
  3a72b0:	edd17a01 	flds	s15, [r1, #4]
  3a72b4:	ee677a27 	fmuls	s15, s14, s15
  3a72b8:	edd04a00 	flds	s9, [r0]
  3a72bc:	ed915a00 	flds	s10, [r1]
  3a72c0:	edd05a08 	flds	s11, [r0, #32]
  3a72c4:	ed916a02 	flds	s12, [r1, #8]
  3a72c8:	edd06a0c 	flds	s13, [r0, #48]
  3a72cc:	ed917a03 	flds	s14, [r1, #12]
  3a72d0:	ee447a85 	fmacs	s15, s9, s10
  3a72d4:	ee457a86 	fmacs	s15, s11, s12
  3a72d8:	ee467a87 	fmacs	s15, s13, s14
  3a72dc:	edc27a00 	fsts	s15, [r2]
  3a72e0:	ed907a05 	flds	s14, [r0, #20]
  3a72e4:	edd17a01 	flds	s15, [r1, #4]
  3a72e8:	ee677a27 	fmuls	s15, s14, s15
  3a72ec:	edd04a01 	flds	s9, [r0, #4]
  3a72f0:	ed915a00 	flds	s10, [r1]
  3a72f4:	edd05a09 	flds	s11, [r0, #36]
  3a72f8:	ed916a02 	flds	s12, [r1, #8]
  3a72fc:	edd06a0d 	flds	s13, [r0, #52]
  3a7300:	ed917a03 	flds	s14, [r1, #12]
  3a7304:	ee447a85 	fmacs	s15, s9, s10
  3a7308:	ee457a86 	fmacs	s15, s11, s12
  3a730c:	ee467a87 	fmacs	s15, s13, s14
  3a7310:	edc27a01 	fsts	s15, [r2, #4]
  3a7314:	ed907a06 	flds	s14, [r0, #24]
  3a7318:	edd17a01 	flds	s15, [r1, #4]
  3a731c:	ee677a27 	fmuls	s15, s14, s15
  3a7320:	edd04a02 	flds	s9, [r0, #8]
  3a7324:	ed915a00 	flds	s10, [r1]
  3a7328:	edd05a0a 	flds	s11, [r0, #40]
  3a732c:	ed916a02 	flds	s12, [r1, #8]
  3a7330:	edd06a0e 	flds	s13, [r0, #56]
  3a7334:	ed917a03 	flds	s14, [r1, #12]
  3a7338:	ee447a85 	fmacs	s15, s9, s10
  3a733c:	ee457a86 	fmacs	s15, s11, s12
  3a7340:	ee467a87 	fmacs	s15, s13, s14
  3a7344:	edc27a02 	fsts	s15, [r2, #8]
  3a7348:	ed907a07 	flds	s14, [r0, #28]
  3a734c:	edd17a01 	flds	s15, [r1, #4]
  3a7350:	ee677a27 	fmuls	s15, s14, s15
  3a7354:	edd04a03 	flds	s9, [r0, #12]
  3a7358:	ed915a00 	flds	s10, [r1]
  3a735c:	edd05a0b 	flds	s11, [r0, #44]
  3a7360:	ed916a02 	flds	s12, [r1, #8]
  3a7364:	edd06a0f 	flds	s13, [r0, #60]
  3a7368:	ed917a03 	flds	s14, [r1, #12]
  3a736c:	ee447a85 	fmacs	s15, s9, s10
  3a7370:	ee457a86 	fmacs	s15, s11, s12
  3a7374:	ee467a87 	fmacs	s15, s13, s14
  3a7378:	edc27a03 	fsts	s15, [r2, #12]
  3a737c:	ed907a04 	flds	s14, [r0, #16]
  3a7380:	edd17a05 	flds	s15, [r1, #20]
  3a7384:	ee677a27 	fmuls	s15, s14, s15
  3a7388:	edd04a00 	flds	s9, [r0]
  3a738c:	ed915a04 	flds	s10, [r1, #16]
  3a7390:	edd05a08 	flds	s11, [r0, #32]
  3a7394:	ed916a06 	flds	s12, [r1, #24]
  3a7398:	edd06a0c 	flds	s13, [r0, #48]
  3a739c:	ed917a07 	flds	s14, [r1, #28]
  3a73a0:	ee447a85 	fmacs	s15, s9, s10
  3a73a4:	ee457a86 	fmacs	s15, s11, s12
  3a73a8:	ee467a87 	fmacs	s15, s13, s14
  3a73ac:	edc27a04 	fsts	s15, [r2, #16]
  3a73b0:	ed907a05 	flds	s14, [r0, #20]
  3a73b4:	edd17a05 	flds	s15, [r1, #20]
  3a73b8:	ee677a27 	fmuls	s15, s14, s15
  3a73bc:	edd04a01 	flds	s9, [r0, #4]
  3a73c0:	ed915a04 	flds	s10, [r1, #16]
  3a73c4:	edd05a09 	flds	s11, [r0, #36]
  3a73c8:	ed916a06 	flds	s12, [r1, #24]
  3a73cc:	edd06a0d 	flds	s13, [r0, #52]
  3a73d0:	ed917a07 	flds	s14, [r1, #28]
  3a73d4:	ee447a85 	fmacs	s15, s9, s10
  3a73d8:	ee457a86 	fmacs	s15, s11, s12
  3a73dc:	ee467a87 	fmacs	s15, s13, s14
  3a73e0:	edc27a05 	fsts	s15, [r2, #20]
  3a73e4:	ed907a06 	flds	s14, [r0, #24]
  3a73e8:	edd17a05 	flds	s15, [r1, #20]
  3a73ec:	ee677a27 	fmuls	s15, s14, s15
  3a73f0:	edd04a02 	flds	s9, [r0, #8]
  3a73f4:	ed915a04 	flds	s10, [r1, #16]
  3a73f8:	edd05a0a 	flds	s11, [r0, #40]
  3a73fc:	ed916a06 	flds	s12, [r1, #24]
  3a7400:	edd06a0e 	flds	s13, [r0, #56]
  3a7404:	ed917a07 	flds	s14, [r1, #28]
  3a7408:	ee447a85 	fmacs	s15, s9, s10
  3a740c:	ee457a86 	fmacs	s15, s11, s12
  3a7410:	ee467a87 	fmacs	s15, s13, s14
  3a7414:	edc27a06 	fsts	s15, [r2, #24]
  3a7418:	ed907a07 	flds	s14, [r0, #28]
  3a741c:	edd17a05 	flds	s15, [r1, #20]
  3a7420:	ee677a27 	fmuls	s15, s14, s15
  3a7424:	edd04a03 	flds	s9, [r0, #12]
  3a7428:	ed915a04 	flds	s10, [r1, #16]
  3a742c:	edd05a0b 	flds	s11, [r0, #44]
  3a7430:	ed916a06 	flds	s12, [r1, #24]
  3a7434:	edd06a0f 	flds	s13, [r0, #60]
  3a7438:	ed917a07 	flds	s14, [r1, #28]
  3a743c:	ee447a85 	fmacs	s15, s9, s10
  3a7440:	ee457a86 	fmacs	s15, s11, s12
  3a7444:	ee467a87 	fmacs	s15, s13, s14
  3a7448:	edc27a07 	fsts	s15, [r2, #28]
  3a744c:	ed907a04 	flds	s14, [r0, #16]
  3a7450:	edd17a09 	flds	s15, [r1, #36]
  3a7454:	ee677a27 	fmuls	s15, s14, s15
  3a7458:	edd04a00 	flds	s9, [r0]
  3a745c:	ed915a08 	flds	s10, [r1, #32]
  3a7460:	edd05a08 	flds	s11, [r0, #32]
  3a7464:	ed916a0a 	flds	s12, [r1, #40]
  3a7468:	edd06a0c 	flds	s13, [r0, #48]
  3a746c:	ed917a0b 	flds	s14, [r1, #44]
  3a7470:	ee447a85 	fmacs	s15, s9, s10
  3a7474:	ee457a86 	fmacs	s15, s11, s12
  3a7478:	ee467a87 	fmacs	s15, s13, s14
  3a747c:	edc27a08 	fsts	s15, [r2, #32]
  3a7480:	ed907a05 	flds	s14, [r0, #20]
  3a7484:	edd17a09 	flds	s15, [r1, #36]
  3a7488:	ee677a27 	fmuls	s15, s14, s15
  3a748c:	edd04a01 	flds	s9, [r0, #4]
  3a7490:	ed915a08 	flds	s10, [r1, #32]
  3a7494:	edd05a09 	flds	s11, [r0, #36]
  3a7498:	ed916a0a 	flds	s12, [r1, #40]
  3a749c:	edd06a0d 	flds	s13, [r0, #52]
  3a74a0:	ed917a0b 	flds	s14, [r1, #44]
  3a74a4:	ee447a85 	fmacs	s15, s9, s10
  3a74a8:	ee457a86 	fmacs	s15, s11, s12
  3a74ac:	ee467a87 	fmacs	s15, s13, s14
  3a74b0:	edc27a09 	fsts	s15, [r2, #36]
  3a74b4:	ed907a06 	flds	s14, [r0, #24]
  3a74b8:	edd17a09 	flds	s15, [r1, #36]
  3a74bc:	ee677a27 	fmuls	s15, s14, s15
  3a74c0:	edd04a02 	flds	s9, [r0, #8]
  3a74c4:	ed915a08 	flds	s10, [r1, #32]
  3a74c8:	edd05a0a 	flds	s11, [r0, #40]
  3a74cc:	ed916a0a 	flds	s12, [r1, #40]
  3a74d0:	edd06a0e 	flds	s13, [r0, #56]
  3a74d4:	ed917a0b 	flds	s14, [r1, #44]
  3a74d8:	ee447a85 	fmacs	s15, s9, s10
  3a74dc:	ee457a86 	fmacs	s15, s11, s12
  3a74e0:	ee467a87 	fmacs	s15, s13, s14
  3a74e4:	edc27a0a 	fsts	s15, [r2, #40]
  3a74e8:	ed907a07 	flds	s14, [r0, #28]
  3a74ec:	edd17a09 	flds	s15, [r1, #36]
  3a74f0:	ee677a27 	fmuls	s15, s14, s15
  3a74f4:	edd04a03 	flds	s9, [r0, #12]
  3a74f8:	ed915a08 	flds	s10, [r1, #32]
  3a74fc:	edd05a0b 	flds	s11, [r0, #44]
  3a7500:	ed916a0a 	flds	s12, [r1, #40]
  3a7504:	edd06a0f 	flds	s13, [r0, #60]
  3a7508:	ed917a0b 	flds	s14, [r1, #44]
  3a750c:	ee447a85 	fmacs	s15, s9, s10
  3a7510:	ee457a86 	fmacs	s15, s11, s12
  3a7514:	ee467a87 	fmacs	s15, s13, s14
  3a7518:	edc27a0b 	fsts	s15, [r2, #44]
  3a751c:	ed907a04 	flds	s14, [r0, #16]
  3a7520:	edd17a0d 	flds	s15, [r1, #52]
  3a7524:	ee677a27 	fmuls	s15, s14, s15
  3a7528:	edd04a00 	flds	s9, [r0]
  3a752c:	ed915a0c 	flds	s10, [r1, #48]
  3a7530:	edd05a08 	flds	s11, [r0, #32]
  3a7534:	ed916a0e 	flds	s12, [r1, #56]
  3a7538:	edd06a0c 	flds	s13, [r0, #48]
  3a753c:	ed917a0f 	flds	s14, [r1, #60]
  3a7540:	ee447a85 	fmacs	s15, s9, s10
  3a7544:	ee457a86 	fmacs	s15, s11, s12
  3a7548:	ee467a87 	fmacs	s15, s13, s14
  3a754c:	edc27a0c 	fsts	s15, [r2, #48]
  3a7550:	ed907a05 	flds	s14, [r0, #20]
  3a7554:	edd17a0d 	flds	s15, [r1, #52]
  3a7558:	ee677a27 	fmuls	s15, s14, s15
  3a755c:	edd04a01 	flds	s9, [r0, #4]
  3a7560:	ed915a0c 	flds	s10, [r1, #48]
  3a7564:	edd05a09 	flds	s11, [r0, #36]
  3a7568:	ed916a0e 	flds	s12, [r1, #56]
  3a756c:	edd06a0d 	flds	s13, [r0, #52]
  3a7570:	ed917a0f 	flds	s14, [r1, #60]
  3a7574:	ee447a85 	fmacs	s15, s9, s10
  3a7578:	ee457a86 	fmacs	s15, s11, s12
  3a757c:	ee467a87 	fmacs	s15, s13, s14
  3a7580:	edc27a0d 	fsts	s15, [r2, #52]
  3a7584:	ed907a06 	flds	s14, [r0, #24]
  3a7588:	edd17a0d 	flds	s15, [r1, #52]
  3a758c:	ee677a27 	fmuls	s15, s14, s15
  3a7590:	edd04a02 	flds	s9, [r0, #8]
  3a7594:	ed915a0c 	flds	s10, [r1, #48]
  3a7598:	edd05a0a 	flds	s11, [r0, #40]
  3a759c:	ed916a0e 	flds	s12, [r1, #56]
  3a75a0:	edd06a0e 	flds	s13, [r0, #56]
  3a75a4:	ed917a0f 	flds	s14, [r1, #60]
  3a75a8:	ee447a85 	fmacs	s15, s9, s10
  3a75ac:	ee457a86 	fmacs	s15, s11, s12
  3a75b0:	ee467a87 	fmacs	s15, s13, s14
  3a75b4:	edc27a0e 	fsts	s15, [r2, #56]
  3a75b8:	ed907a07 	flds	s14, [r0, #28]
  3a75bc:	edd17a0d 	flds	s15, [r1, #52]
  3a75c0:	ee677a27 	fmuls	s15, s14, s15
  3a75c4:	edd04a03 	flds	s9, [r0, #12]
  3a75c8:	ed915a0c 	flds	s10, [r1, #48]
  3a75cc:	edd05a0b 	flds	s11, [r0, #44]
  3a75d0:	ed916a0e 	flds	s12, [r1, #56]
  3a75d4:	edd06a0f 	flds	s13, [r0, #60]
  3a75d8:	ed917a0f 	flds	s14, [r1, #60]
  3a75dc:	ee447a85 	fmacs	s15, s9, s10
  3a75e0:	ee457a86 	fmacs	s15, s11, s12
  3a75e4:	ee467a87 	fmacs	s15, s13, s14
  3a75e8:	edc27a0f 	fsts	s15, [r2, #60]
  3a75ec:	e12fff1e 	bx	lr
