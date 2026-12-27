/* _ZN6MyMath12CalculateTBNEPNS_8Vertex4DES1_S1_
 * MyMath::CalculateTBN(MyMath::Vertex4D*, MyMath::Vertex4D*, MyMath::Vertex4D*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16088
 * Address: 0x0038dd7c  Size: 0x138
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:MyMath
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 16088
 * Status: analysis listing
 */

0038dd7c <_ZN6MyMath12CalculateTBNEPNS_8Vertex4DES1_S1_>:
  38dd7c:	ed925a14 	flds	s10, [r2, #80]
  38dd80:	ed906a14 	flds	s12, [r0, #80]
  38dd84:	edd06a15 	flds	s13, [r0, #84]
  38dd88:	edd15a15 	flds	s11, [r1, #84]
  38dd8c:	ee355a46 	fsubs	s10, s10, s12
  38dd90:	edd22a15 	flds	s5, [r2, #84]
  38dd94:	ed913a14 	flds	s6, [r1, #80]
  38dd98:	ed920a00 	flds	s0, [r2]
  38dd9c:	edd04a00 	flds	s9, [r0]
  38dda0:	ed911a00 	flds	s2, [r1]
  38dda4:	edd20a01 	flds	s1, [r2, #4]
  38dda8:	edd03a01 	flds	s7, [r0, #4]
  38ddac:	ed904a02 	flds	s8, [r0, #8]
  38ddb0:	edd11a01 	flds	s3, [r1, #4]
  38ddb4:	ed2d8b02 	vstmdb	sp!, {d8}
  38ddb8:	edd28a02 	flds	s17, [r2, #8]
  38ddbc:	ed918a02 	flds	s16, [r1, #8]
  38ddc0:	eddf7a3a 	flds	s15, [pc, #232]
  38ddc4:	e24dd0a0 	sub	sp, sp, #160	; 0xa0
  38ddc8:	edc07a0f 	fsts	s15, [r0, #60]
  38ddcc:	edc07a13 	fsts	s15, [r0, #76]
  38ddd0:	ee755ae6 	fsubs	s11, s11, s13
  38ddd4:	ee257a85 	fmuls	s14, s11, s10
  38ddd8:	ee726ae6 	fsubs	s13, s5, s13
  38dddc:	ee336a46 	fsubs	s12, s6, s12
  38dde0:	ee167a26 	fmscs	s14, s12, s13
  38dde4:	ee300a64 	fsubs	s0, s0, s9
  38dde8:	ee311a64 	fsubs	s2, s2, s9
  38ddec:	eef74a00 	fconsts	s9, #112
  38ddf0:	ee700ae3 	fsubs	s1, s1, s7
  38ddf4:	ee788ac4 	fsubs	s17, s17, s8
  38ddf8:	ee711ae3 	fsubs	s3, s3, s7
  38ddfc:	ee388a44 	fsubs	s16, s16, s8
  38de00:	ee847a87 	fdivs	s14, s9, s14
  38de04:	ee282a05 	fmuls	s4, s16, s10
  38de08:	ee683aa5 	fmuls	s7, s17, s11
  38de0c:	ee614a05 	fmuls	s9, s2, s10
  38de10:	ee214a85 	fmuls	s8, s3, s10
  38de14:	ee602a25 	fmuls	s5, s0, s11
  38de18:	ee203aa5 	fmuls	s6, s1, s11
  38de1c:	ee182a86 	fmscs	s4, s17, s12
  38de20:	ee504a06 	fmscs	s9, s0, s12
  38de24:	ee104a86 	fmscs	s8, s1, s12
  38de28:	ee512a26 	fmscs	s5, s2, s13
  38de2c:	ee113aa6 	fmscs	s6, s3, s13
  38de30:	ee583a26 	fmscs	s7, s16, s13
  38de34:	ee275a02 	fmuls	s10, s14, s4
  38de38:	ee675a22 	fmuls	s11, s14, s5
  38de3c:	ed805a12 	fsts	s10, [r0, #72]
  38de40:	ee276a03 	fmuls	s12, s14, s6
  38de44:	edc05a0c 	fsts	s11, [r0, #48]
  38de48:	ee676a23 	fmuls	s13, s14, s7
  38de4c:	ed806a0d 	fsts	s12, [r0, #52]
  38de50:	ee674a24 	fmuls	s9, s14, s9
  38de54:	edc06a0e 	fsts	s13, [r0, #56]
  38de58:	ee277a04 	fmuls	s14, s14, s8
  38de5c:	edc04a10 	fsts	s9, [r0, #64]
  38de60:	ed807a11 	fsts	s14, [r0, #68]
  38de64:	edc17a0f 	fsts	s15, [r1, #60]
  38de68:	edc14a10 	fsts	s9, [r1, #64]
  38de6c:	ed817a11 	fsts	s14, [r1, #68]
  38de70:	ed815a12 	fsts	s10, [r1, #72]
  38de74:	edc17a13 	fsts	s15, [r1, #76]
  38de78:	edc15a0c 	fsts	s11, [r1, #48]
  38de7c:	ed816a0d 	fsts	s12, [r1, #52]
  38de80:	edc16a0e 	fsts	s13, [r1, #56]
  38de84:	edc24a10 	fsts	s9, [r2, #64]
  38de88:	ed827a11 	fsts	s14, [r2, #68]
  38de8c:	ed825a12 	fsts	s10, [r2, #72]
  38de90:	edc27a0f 	fsts	s15, [r2, #60]
  38de94:	edc25a0c 	fsts	s11, [r2, #48]
  38de98:	ed826a0d 	fsts	s12, [r2, #52]
  38de9c:	edc26a0e 	fsts	s13, [r2, #56]
  38dea0:	edc27a13 	fsts	s15, [r2, #76]
  38dea4:	e28dd0a0 	add	sp, sp, #160	; 0xa0
  38dea8:	ecbd8b02 	vldmia	sp!, {d8}
  38deac:	e12fff1e 	bx	lr
  38deb0:	00000000 	.word	0x00000000
