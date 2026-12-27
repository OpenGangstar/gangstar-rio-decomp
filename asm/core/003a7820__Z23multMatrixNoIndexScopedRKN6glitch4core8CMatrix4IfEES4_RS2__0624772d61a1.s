/* _Z23multMatrixNoIndexScopedRKN6glitch4core8CMatrix4IfEES4_RS2_
 * multMatrixNoIndexScoped(glitch::core::CMatrix4<float> const&, glitch::core::CMatrix4<float> const&, glitch::core::CMatrix4<float>&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19895
 * Address: 0x003a7820  Size: 0x1d4
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:multMatrixNoIndexScoped
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 19895
 * Status: analysis listing
 */

003a7820 <_Z23multMatrixNoIndexScopedRKN6glitch4core8CMatrix4IfEES4_RS2_>:
  3a7820:	ed2d8b08 	vstmdb	sp!, {d8-d11}
  3a7824:	e3a03000 	mov	r3, #0	; 0x0
  3a7828:	e5c23040 	strb	r3, [r2, #64]
  3a782c:	edd05a07 	flds	s11, [r0, #28]
  3a7830:	edd0aa04 	flds	s21, [r0, #16]
  3a7834:	ed90aa05 	flds	s20, [r0, #20]
  3a7838:	edd09a06 	flds	s19, [r0, #24]
  3a783c:	edd17a01 	flds	s15, [r1, #4]
  3a7840:	ee256aa7 	fmuls	s12, s11, s15
  3a7844:	ed91ba00 	flds	s22, [r1]
  3a7848:	edd08a00 	flds	s17, [r0]
  3a784c:	ed908a01 	flds	s16, [r0, #4]
  3a7850:	ed900a02 	flds	s0, [r0, #8]
  3a7854:	ed909a03 	flds	s18, [r0, #12]
  3a7858:	edd10a02 	flds	s1, [r1, #8]
  3a785c:	edd01a08 	flds	s3, [r0, #32]
  3a7860:	ed902a09 	flds	s4, [r0, #36]
  3a7864:	edd02a0a 	flds	s5, [r0, #40]
  3a7868:	ed901a0b 	flds	s2, [r0, #44]
  3a786c:	ed913a03 	flds	s6, [r1, #12]
  3a7870:	edd03a0f 	flds	s7, [r0, #60]
  3a7874:	ed904a0c 	flds	s8, [r0, #48]
  3a7878:	edd04a0d 	flds	s9, [r0, #52]
  3a787c:	ed905a0e 	flds	s10, [r0, #56]
  3a7880:	ee6a6aa7 	fmuls	s13, s21, s15
  3a7884:	ee2a7a27 	fmuls	s14, s20, s15
  3a7888:	ee697aa7 	fmuls	s15, s19, s15
  3a788c:	ee096a0b 	fmacs	s12, s18, s22
  3a7890:	ee486a8b 	fmacs	s13, s17, s22
  3a7894:	ee087a0b 	fmacs	s14, s16, s22
  3a7898:	ee407a0b 	fmacs	s15, s0, s22
  3a789c:	ee016a20 	fmacs	s12, s2, s1
  3a78a0:	ee416aa0 	fmacs	s13, s3, s1
  3a78a4:	ee027a20 	fmacs	s14, s4, s1
  3a78a8:	ee427aa0 	fmacs	s15, s5, s1
  3a78ac:	ee036a83 	fmacs	s12, s7, s6
  3a78b0:	ee446a03 	fmacs	s13, s8, s6
  3a78b4:	ed826a03 	fsts	s12, [r2, #12]
  3a78b8:	ee047a83 	fmacs	s14, s9, s6
  3a78bc:	edc26a00 	fsts	s13, [r2]
  3a78c0:	ee457a03 	fmacs	s15, s10, s6
  3a78c4:	ed827a01 	fsts	s14, [r2, #4]
  3a78c8:	edc27a02 	fsts	s15, [r2, #8]
  3a78cc:	edd17a05 	flds	s15, [r1, #20]
  3a78d0:	ee256aa7 	fmuls	s12, s11, s15
  3a78d4:	ed91ba04 	flds	s22, [r1, #16]
  3a78d8:	edd10a06 	flds	s1, [r1, #24]
  3a78dc:	ed913a07 	flds	s6, [r1, #28]
  3a78e0:	ee6a6aa7 	fmuls	s13, s21, s15
  3a78e4:	ee2a7a27 	fmuls	s14, s20, s15
  3a78e8:	ee697aa7 	fmuls	s15, s19, s15
  3a78ec:	ee096a0b 	fmacs	s12, s18, s22
  3a78f0:	ee486a8b 	fmacs	s13, s17, s22
  3a78f4:	ee087a0b 	fmacs	s14, s16, s22
  3a78f8:	ee407a0b 	fmacs	s15, s0, s22
  3a78fc:	ee016a20 	fmacs	s12, s2, s1
  3a7900:	ee416aa0 	fmacs	s13, s3, s1
  3a7904:	ee027a20 	fmacs	s14, s4, s1
  3a7908:	ee427aa0 	fmacs	s15, s5, s1
  3a790c:	ee036a83 	fmacs	s12, s7, s6
  3a7910:	ee446a03 	fmacs	s13, s8, s6
  3a7914:	ed826a07 	fsts	s12, [r2, #28]
  3a7918:	ee047a83 	fmacs	s14, s9, s6
  3a791c:	edc26a04 	fsts	s13, [r2, #16]
  3a7920:	ee457a03 	fmacs	s15, s10, s6
  3a7924:	ed827a05 	fsts	s14, [r2, #20]
  3a7928:	edc27a06 	fsts	s15, [r2, #24]
  3a792c:	edd17a09 	flds	s15, [r1, #36]
  3a7930:	ee656aa7 	fmuls	s13, s11, s15
  3a7934:	ed91ba08 	flds	s22, [r1, #32]
  3a7938:	edd10a0a 	flds	s1, [r1, #40]
  3a793c:	ed913a0b 	flds	s6, [r1, #44]
  3a7940:	ee2a6aa7 	fmuls	s12, s21, s15
  3a7944:	ee2a7a27 	fmuls	s14, s20, s15
  3a7948:	ee697aa7 	fmuls	s15, s19, s15
  3a794c:	ee496a0b 	fmacs	s13, s18, s22
  3a7950:	ee086a8b 	fmacs	s12, s17, s22
  3a7954:	ee087a0b 	fmacs	s14, s16, s22
  3a7958:	ee407a0b 	fmacs	s15, s0, s22
  3a795c:	ee416a20 	fmacs	s13, s2, s1
  3a7960:	ee016aa0 	fmacs	s12, s3, s1
  3a7964:	ee027a20 	fmacs	s14, s4, s1
  3a7968:	ee427aa0 	fmacs	s15, s5, s1
  3a796c:	ee436a83 	fmacs	s13, s7, s6
  3a7970:	ee046a03 	fmacs	s12, s8, s6
  3a7974:	edc26a0b 	fsts	s13, [r2, #44]
  3a7978:	ee047a83 	fmacs	s14, s9, s6
  3a797c:	ed826a08 	fsts	s12, [r2, #32]
  3a7980:	ee457a03 	fmacs	s15, s10, s6
  3a7984:	ed827a09 	fsts	s14, [r2, #36]
  3a7988:	edc27a0a 	fsts	s15, [r2, #40]
  3a798c:	edd17a0d 	flds	s15, [r1, #52]
  3a7990:	ee256aa7 	fmuls	s12, s11, s15
  3a7994:	edd10a0c 	flds	s1, [r1, #48]
  3a7998:	ed913a0e 	flds	s6, [r1, #56]
  3a799c:	edd15a0f 	flds	s11, [r1, #60]
  3a79a0:	ee6a6aa7 	fmuls	s13, s21, s15
  3a79a4:	ee2a7a27 	fmuls	s14, s20, s15
  3a79a8:	ee697aa7 	fmuls	s15, s19, s15
  3a79ac:	ee096a20 	fmacs	s12, s18, s1
  3a79b0:	ee486aa0 	fmacs	s13, s17, s1
  3a79b4:	ee087a20 	fmacs	s14, s16, s1
  3a79b8:	ee407a20 	fmacs	s15, s0, s1
  3a79bc:	ee016a03 	fmacs	s12, s2, s6
  3a79c0:	ee416a83 	fmacs	s13, s3, s6
  3a79c4:	ee027a03 	fmacs	s14, s4, s6
  3a79c8:	ee427a83 	fmacs	s15, s5, s6
  3a79cc:	ee036aa5 	fmacs	s12, s7, s11
  3a79d0:	ee446a25 	fmacs	s13, s8, s11
  3a79d4:	ed826a0f 	fsts	s12, [r2, #60]
  3a79d8:	ee047aa5 	fmacs	s14, s9, s11
  3a79dc:	edc26a0c 	fsts	s13, [r2, #48]
  3a79e0:	ee457a25 	fmacs	s15, s10, s11
  3a79e4:	ed827a0d 	fsts	s14, [r2, #52]
  3a79e8:	edc27a0e 	fsts	s15, [r2, #56]
  3a79ec:	ecbd8b08 	vldmia	sp!, {d8-d11}
  3a79f0:	e12fff1e 	bx	lr
