/* _ZN17CCustomFileSystemC1ERN3glf2FsE
 * CCustomFileSystem::CCustomFileSystem(glf::Fs&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10765
 * Address: 0x004671e4  Size: 0x50
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CCustomFileSystem; source candidate from embedded path
 * Source file candidate: CCustomFileSystem.cpp
 * Section: .text
 * Alias symbol indices: 10765
 * Status: analysis listing
 */

004671e4 <_ZN17CCustomFileSystemC1ERN3glf2FsE>:
  4671e4:	e92d4070 	push	{r4, r5, r6, lr}
  4671e8:	e59f503c 	ldr	r5, [pc, #60]	; 46722c <_ZN17CCustomFileSystemC1ERN3glf2FsE+0x48>
  4671ec:	e1a04000 	mov	r4, r0
  4671f0:	eb09b2a5 	bl	6d3c8c <_ZN6glitch2io14CGlfFileSystemC2ERN3glf2FsE>
  4671f4:	e59f2034 	ldr	r2, [pc, #52]	; 467230 <_ZN17CCustomFileSystemC1ERN3glf2FsE+0x4c>
  4671f8:	e08f5005 	add	r5, pc, r5
  4671fc:	e3a03000 	mov	r3, #0	; 0x0
  467200:	e1a00004 	mov	r0, r4
  467204:	e5843044 	str	r3, [r4, #68]
  467208:	e7952002 	ldr	r2, [r5, r2]
  46720c:	e5843030 	str	r3, [r4, #48]
  467210:	e2822008 	add	r2, r2, #8	; 0x8
  467214:	e5843034 	str	r3, [r4, #52]
  467218:	e5842000 	str	r2, [r4]
  46721c:	e5843038 	str	r3, [r4, #56]
  467220:	e584303c 	str	r3, [r4, #60]
  467224:	e5843040 	str	r3, [r4, #64]
  467228:	e8bd8070 	pop	{r4, r5, r6, pc}
  46722c:	00a1e2ac 	.word	0x00a1e2ac
  467230:	000034e0 	.word	0x000034e0
