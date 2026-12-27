/* _ZN18SunOcclusionVolumeC1EiN6glitch4core8aabbox3dIfEEfi
 * SunOcclusionVolume::SunOcclusionVolume(int, glitch::core::aabbox3d<float>, float, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3243
 * Address: 0x00513260  Size: 0xec
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:SunOcclusionVolume; source candidate from embedded path
 * Source file candidate: SunOcclusionVolume.cpp
 * Section: .text
 * Alias symbol indices: 3243
 * Status: analysis listing
 */

00513260 <_ZN18SunOcclusionVolumeC1EiN6glitch4core8aabbox3dIfEEfi>:
  513260:	ee073a90 	fmsr	s15, r3
  513264:	eef57a40 	fcmpzs	s15
  513268:	e59d3000 	ldr	r3, [sp]
  51326c:	ed927a00 	flds	s14, [r2]
  513270:	ed807a01 	fsts	s14, [r0, #4]
  513274:	ed927a01 	flds	s14, [r2, #4]
  513278:	ed807a02 	fsts	s14, [r0, #8]
  51327c:	ed927a02 	flds	s14, [r2, #8]
  513280:	eef1fa10 	fmstat
  513284:	ed807a03 	fsts	s14, [r0, #12]
  513288:	ed927a03 	flds	s14, [r2, #12]
  51328c:	ed807a04 	fsts	s14, [r0, #16]
  513290:	ed927a04 	flds	s14, [r2, #16]
  513294:	ed807a05 	fsts	s14, [r0, #20]
  513298:	ed927a05 	flds	s14, [r2, #20]
  51329c:	e5801030 	str	r1, [r0, #48]
  5132a0:	ed807a06 	fsts	s14, [r0, #24]
  5132a4:	e5803034 	str	r3, [r0, #52]
  5132a8:	edc07a07 	fsts	s15, [r0, #28]
  5132ac:	ed927a02 	flds	s14, [r2, #8]
  5132b0:	edd24a03 	flds	s9, [r2, #12]
  5132b4:	edd25a04 	flds	s11, [r2, #16]
  5132b8:	edd26a05 	flds	s13, [r2, #20]
  5132bc:	ed925a00 	flds	s10, [r2]
  5132c0:	ed926a01 	flds	s12, [r2, #4]
  5132c4:	1a000006 	bne	5132e4 <_ZN18SunOcclusionVolumeC1EiN6glitch4core8aabbox3dIfEEfi+0x84>
  5132c8:	e3a03001 	mov	r3, #1	; 0x1
  5132cc:	e5803020 	str	r3, [r0, #32]
  5132d0:	e1a02003 	mov	r2, r3
  5132d4:	e5803024 	str	r3, [r0, #36]
  5132d8:	e5803028 	str	r3, [r0, #40]
  5132dc:	e580202c 	str	r2, [r0, #44]
  5132e0:	e12fff1e 	bx	lr
  5132e4:	ee356ac6 	fsubs	s12, s11, s12
  5132e8:	ee345ac5 	fsubs	s10, s9, s10
  5132ec:	ee364ac7 	fsubs	s8, s13, s14
  5132f0:	eec56a27 	fdivs	s13, s10, s15
  5132f4:	ee867a27 	fdivs	s14, s12, s15
  5132f8:	ee846a27 	fdivs	s12, s8, s15
  5132fc:	eef67a00 	fconsts	s15, #96
  513300:	ee766aa7 	fadds	s13, s13, s15
  513304:	ee377a27 	fadds	s14, s14, s15
  513308:	ee767a27 	fadds	s15, s12, s15
  51330c:	eefd6ae6 	ftosizs	s13, s13
  513310:	eebd7ac7 	ftosizs	s14, s14
  513314:	ee161a90 	fmrs	r1, s13
  513318:	e2812001 	add	r2, r1, #1	; 0x1
  51331c:	e5802020 	str	r2, [r0, #32]
  513320:	eefd7ae7 	ftosizs	s15, s15
  513324:	ee171a10 	fmrs	r1, s14
  513328:	e2813001 	add	r3, r1, #1	; 0x1
  51332c:	e5803024 	str	r3, [r0, #36]
  513330:	e0020392 	mul	r2, r2, r3
  513334:	ee171a90 	fmrs	r1, s15
  513338:	e2813001 	add	r3, r1, #1	; 0x1
  51333c:	e5803028 	str	r3, [r0, #40]
  513340:	e0020293 	mul	r2, r3, r2
  513344:	e580202c 	str	r2, [r0, #44]
  513348:	e12fff1e 	bx	lr
