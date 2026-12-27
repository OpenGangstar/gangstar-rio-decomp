/* _ZN18SunOcclusionVolumeC2EiN6glitch4core8aabbox3dIfEEfi
 * SunOcclusionVolume::SunOcclusionVolume(int, glitch::core::aabbox3d<float>, float, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3572
 * Address: 0x00513174  Size: 0xec
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:SunOcclusionVolume; source candidate from embedded path
 * Source file candidate: SunOcclusionVolume.cpp
 * Section: .text
 * Alias symbol indices: 3572
 * Status: analysis listing
 */

00513174 <_ZN18SunOcclusionVolumeC2EiN6glitch4core8aabbox3dIfEEfi>:
  513174:	ee073a90 	fmsr	s15, r3
  513178:	eef57a40 	fcmpzs	s15
  51317c:	e59d3000 	ldr	r3, [sp]
  513180:	ed927a00 	flds	s14, [r2]
  513184:	ed807a01 	fsts	s14, [r0, #4]
  513188:	ed927a01 	flds	s14, [r2, #4]
  51318c:	ed807a02 	fsts	s14, [r0, #8]
  513190:	ed927a02 	flds	s14, [r2, #8]
  513194:	eef1fa10 	fmstat
  513198:	ed807a03 	fsts	s14, [r0, #12]
  51319c:	ed927a03 	flds	s14, [r2, #12]
  5131a0:	ed807a04 	fsts	s14, [r0, #16]
  5131a4:	ed927a04 	flds	s14, [r2, #16]
  5131a8:	ed807a05 	fsts	s14, [r0, #20]
  5131ac:	ed927a05 	flds	s14, [r2, #20]
  5131b0:	e5801030 	str	r1, [r0, #48]
  5131b4:	ed807a06 	fsts	s14, [r0, #24]
  5131b8:	e5803034 	str	r3, [r0, #52]
  5131bc:	edc07a07 	fsts	s15, [r0, #28]
  5131c0:	ed927a02 	flds	s14, [r2, #8]
  5131c4:	edd24a03 	flds	s9, [r2, #12]
  5131c8:	edd25a04 	flds	s11, [r2, #16]
  5131cc:	edd26a05 	flds	s13, [r2, #20]
  5131d0:	ed925a00 	flds	s10, [r2]
  5131d4:	ed926a01 	flds	s12, [r2, #4]
  5131d8:	1a000006 	bne	5131f8 <_ZN18SunOcclusionVolumeC2EiN6glitch4core8aabbox3dIfEEfi+0x84>
  5131dc:	e3a03001 	mov	r3, #1	; 0x1
  5131e0:	e5803020 	str	r3, [r0, #32]
  5131e4:	e1a02003 	mov	r2, r3
  5131e8:	e5803024 	str	r3, [r0, #36]
  5131ec:	e5803028 	str	r3, [r0, #40]
  5131f0:	e580202c 	str	r2, [r0, #44]
  5131f4:	e12fff1e 	bx	lr
  5131f8:	ee356ac6 	fsubs	s12, s11, s12
  5131fc:	ee345ac5 	fsubs	s10, s9, s10
  513200:	ee364ac7 	fsubs	s8, s13, s14
  513204:	eec56a27 	fdivs	s13, s10, s15
  513208:	ee867a27 	fdivs	s14, s12, s15
  51320c:	ee846a27 	fdivs	s12, s8, s15
  513210:	eef67a00 	fconsts	s15, #96
  513214:	ee766aa7 	fadds	s13, s13, s15
  513218:	ee377a27 	fadds	s14, s14, s15
  51321c:	ee767a27 	fadds	s15, s12, s15
  513220:	eefd6ae6 	ftosizs	s13, s13
  513224:	eebd7ac7 	ftosizs	s14, s14
  513228:	ee161a90 	fmrs	r1, s13
  51322c:	e2812001 	add	r2, r1, #1	; 0x1
  513230:	e5802020 	str	r2, [r0, #32]
  513234:	eefd7ae7 	ftosizs	s15, s15
  513238:	ee171a10 	fmrs	r1, s14
  51323c:	e2813001 	add	r3, r1, #1	; 0x1
  513240:	e5803024 	str	r3, [r0, #36]
  513244:	e0020392 	mul	r2, r2, r3
  513248:	ee171a90 	fmrs	r1, s15
  51324c:	e2813001 	add	r3, r1, #1	; 0x1
  513250:	e5803028 	str	r3, [r0, #40]
  513254:	e0020293 	mul	r2, r3, r2
  513258:	e580202c 	str	r2, [r0, #44]
  51325c:	e12fff1e 	bx	lr
