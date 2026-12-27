/* _Z17multMatrixNoIndexRKN6glitch4core8CMatrix4IfEES4_RS2_
 * multMatrixNoIndex(glitch::core::CMatrix4<float> const&, glitch::core::CMatrix4<float> const&, glitch::core::CMatrix4<float>&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33509
 * Address: 0x003a75f0  Size: 0x230
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:multMatrixNoIndex
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 33509
 * Status: analysis listing
 */

003a75f0 <_Z17multMatrixNoIndexRKN6glitch4core8CMatrix4IfEES4_RS2_>:
  3a75f0:	ed2d8b10 	vstmdb	sp!, {d8-d15}
  3a75f4:	e3a03000 	mov	r3, #0	; 0x0
  3a75f8:	e24dd028 	sub	sp, sp, #40	; 0x28
  3a75fc:	e5c23040 	strb	r3, [r2, #64]
  3a7600:	ed905a07 	flds	s10, [r0, #28]
  3a7604:	ed916a01 	flds	s12, [r1, #4]
  3a7608:	edd15a0d 	flds	s11, [r1, #52]
  3a760c:	ed91ba08 	flds	s22, [r1, #32]
  3a7610:	edd08a08 	flds	s17, [r0, #32]
  3a7614:	ed908a09 	flds	s16, [r0, #36]
  3a7618:	ed900a0a 	flds	s0, [r0, #40]
  3a761c:	ed919a06 	flds	s18, [r1, #24]
  3a7620:	ed907a04 	flds	s14, [r0, #16]
  3a7624:	edd07a05 	flds	s15, [r0, #20]
  3a7628:	edd0fa06 	flds	s31, [r0, #24]
  3a762c:	edd16a05 	flds	s13, [r1, #20]
  3a7630:	ed91fa09 	flds	s30, [r1, #36]
  3a7634:	edd0ca00 	flds	s25, [r0]
  3a7638:	ed90ca01 	flds	s24, [r0, #4]
  3a763c:	edd0ba02 	flds	s23, [r0, #8]
  3a7640:	edd0ea03 	flds	s29, [r0, #12]
  3a7644:	edd1da00 	flds	s27, [r1]
  3a7648:	ed91da04 	flds	s26, [r1, #16]
  3a764c:	ed91ea0c 	flds	s28, [r1, #48]
  3a7650:	edd0aa0b 	flds	s21, [r0, #44]
  3a7654:	edd19a02 	flds	s19, [r1, #8]
  3a7658:	ed91aa0e 	flds	s20, [r1, #56]
  3a765c:	ee651a06 	fmuls	s3, s10, s12
  3a7660:	edd13a0a 	flds	s7, [r1, #40]
  3a7664:	ed904a0f 	flds	s8, [r0, #60]
  3a7668:	edd14a0f 	flds	s9, [r1, #60]
  3a766c:	edcd3a03 	fsts	s7, [sp, #12]
  3a7670:	ed8d4a06 	fsts	s8, [sp, #24]
  3a7674:	edd03a0c 	flds	s7, [r0, #48]
  3a7678:	edcd4a01 	fsts	s9, [sp, #4]
  3a767c:	edcd3a09 	fsts	s7, [sp, #36]
  3a7680:	ed904a0d 	flds	s8, [r0, #52]
  3a7684:	ed8d4a08 	fsts	s8, [sp, #32]
  3a7688:	edd13a03 	flds	s7, [r1, #12]
  3a768c:	ed914a07 	flds	s8, [r1, #28]
  3a7690:	edcd3a05 	fsts	s7, [sp, #20]
  3a7694:	ed8d4a04 	fsts	s8, [sp, #16]
  3a7698:	edd04a0e 	flds	s9, [r0, #56]
  3a769c:	edcd4a07 	fsts	s9, [sp, #28]
  3a76a0:	edd14a0b 	flds	s9, [r1, #44]
  3a76a4:	edcd4a02 	fsts	s9, [sp, #8]
  3a76a8:	ee252a26 	fmuls	s4, s10, s13
  3a76ac:	ee673aa5 	fmuls	s7, s15, s11
  3a76b0:	ee2f4aa5 	fmuls	s8, s31, s11
  3a76b4:	ee4e1aad 	fmacs	s3, s29, s27
  3a76b8:	ee0e2a8d 	fmacs	s4, s29, s26
  3a76bc:	ee4c3a0e 	fmacs	s7, s24, s28
  3a76c0:	ee0b4a8e 	fmacs	s8, s23, s28
  3a76c4:	ee251a25 	fmuls	s2, s10, s11
  3a76c8:	ee652a0f 	fmuls	s5, s10, s30
  3a76cc:	ee273a25 	fmuls	s6, s14, s11
  3a76d0:	ee670a06 	fmuls	s1, s14, s12
  3a76d4:	ee674a86 	fmuls	s9, s15, s12
  3a76d8:	ee675a26 	fmuls	s11, s14, s13
  3a76dc:	ee2f5a86 	fmuls	s10, s31, s12
  3a76e0:	ee277a0f 	fmuls	s14, s14, s30
  3a76e4:	ee276aa6 	fmuls	s12, s15, s13
  3a76e8:	ee677a8f 	fmuls	s15, s15, s30
  3a76ec:	ee6f6aa6 	fmuls	s13, s31, s13
  3a76f0:	ee2ffa8f 	fmuls	s30, s31, s30
  3a76f4:	ee4e2a8b 	fmacs	s5, s29, s22
  3a76f8:	ee0c7a8b 	fmacs	s14, s25, s22
  3a76fc:	ee4c7a0b 	fmacs	s15, s24, s22
  3a7700:	ee0bfa8b 	fmacs	s30, s23, s22
  3a7704:	ed9dba03 	flds	s22, [sp, #12]
  3a7708:	ee0a2a89 	fmacs	s4, s21, s18
  3a770c:	ee483a0a 	fmacs	s7, s16, s20
  3a7710:	ee004a0a 	fmacs	s8, s0, s20
  3a7714:	ee0e1a8e 	fmacs	s2, s29, s28
  3a7718:	ee0c3a8e 	fmacs	s6, s25, s28
  3a771c:	ee4c0aad 	fmacs	s1, s25, s27
  3a7720:	ee4c4a2d 	fmacs	s9, s24, s27
  3a7724:	ee0b5aad 	fmacs	s10, s23, s27
  3a7728:	ee4c5a8d 	fmacs	s11, s25, s26
  3a772c:	ee0c6a0d 	fmacs	s12, s24, s26
  3a7730:	ee4b6a8d 	fmacs	s13, s23, s26
  3a7734:	ee4a1aa9 	fmacs	s3, s21, s19
  3a7738:	ee485a89 	fmacs	s11, s17, s18
  3a773c:	ee086a09 	fmacs	s12, s16, s18
  3a7740:	ee406a09 	fmacs	s13, s0, s18
  3a7744:	ed9d9a04 	flds	s18, [sp, #16]
  3a7748:	ee087a8b 	fmacs	s14, s17, s22
  3a774c:	ee487a0b 	fmacs	s15, s16, s22
  3a7750:	ee00fa0b 	fmacs	s30, s0, s22
  3a7754:	ee4a2a8b 	fmacs	s5, s21, s22
  3a7758:	ed9dba02 	flds	s22, [sp, #8]
  3a775c:	ee083a8a 	fmacs	s6, s17, s20
  3a7760:	ee480aa9 	fmacs	s1, s17, s19
  3a7764:	eddd8a05 	flds	s17, [sp, #20]
  3a7768:	ee484a29 	fmacs	s9, s16, s19
  3a776c:	ed9d8a01 	flds	s16, [sp, #4]
  3a7770:	ee005a29 	fmacs	s10, s0, s19
  3a7774:	ed9d0a06 	flds	s0, [sp, #24]
  3a7778:	ee0a1a8a 	fmacs	s2, s21, s20
  3a777c:	ee401a28 	fmacs	s3, s0, s17
  3a7780:	eddd8a08 	flds	s17, [sp, #32]
  3a7784:	ee002a09 	fmacs	s4, s0, s18
  3a7788:	ed9d9a07 	flds	s18, [sp, #28]
  3a778c:	edc21a03 	fsts	s3, [r2, #12]
  3a7790:	ee483a88 	fmacs	s7, s17, s16
  3a7794:	ed822a07 	fsts	s4, [r2, #28]
  3a7798:	ee094a08 	fmacs	s8, s18, s16
  3a779c:	edc23a0d 	fsts	s7, [r2, #52]
  3a77a0:	eddd3a04 	flds	s7, [sp, #16]
  3a77a4:	ee402a0b 	fmacs	s5, s0, s22
  3a77a8:	ed824a0e 	fsts	s8, [r2, #56]
  3a77ac:	ed9dba05 	flds	s22, [sp, #20]
  3a77b0:	ed9d4a02 	flds	s8, [sp, #8]
  3a77b4:	ee001a08 	fmacs	s2, s0, s16
  3a77b8:	ed9d0a09 	flds	s0, [sp, #36]
  3a77bc:	edc22a0b 	fsts	s5, [r2, #44]
  3a77c0:	ee003a08 	fmacs	s6, s0, s16
  3a77c4:	ed821a0f 	fsts	s2, [r2, #60]
  3a77c8:	ee400a0b 	fmacs	s1, s0, s22
  3a77cc:	ed823a0c 	fsts	s6, [r2, #48]
  3a77d0:	ee484a8b 	fmacs	s9, s17, s22
  3a77d4:	edc20a00 	fsts	s1, [r2]
  3a77d8:	ee095a0b 	fmacs	s10, s18, s22
  3a77dc:	edc24a01 	fsts	s9, [r2, #4]
  3a77e0:	ee405a23 	fmacs	s11, s0, s7
  3a77e4:	ed825a02 	fsts	s10, [r2, #8]
  3a77e8:	ee086aa3 	fmacs	s12, s17, s7
  3a77ec:	edc25a04 	fsts	s11, [r2, #16]
  3a77f0:	ee496a23 	fmacs	s13, s18, s7
  3a77f4:	ed826a05 	fsts	s12, [r2, #20]
  3a77f8:	ee007a04 	fmacs	s14, s0, s8
  3a77fc:	edc26a06 	fsts	s13, [r2, #24]
  3a7800:	ee487a84 	fmacs	s15, s17, s8
  3a7804:	ed827a08 	fsts	s14, [r2, #32]
  3a7808:	ee09fa04 	fmacs	s30, s18, s8
  3a780c:	edc27a09 	fsts	s15, [r2, #36]
  3a7810:	ed82fa0a 	fsts	s30, [r2, #40]
  3a7814:	e28dd028 	add	sp, sp, #40	; 0x28
  3a7818:	ecbd8b10 	vldmia	sp!, {d8-d15}
  3a781c:	e12fff1e 	bx	lr
