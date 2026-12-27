/* _ZN17CCustomFileSystemC2ERN3glf2FsE
 * CCustomFileSystem::CCustomFileSystem(glf::Fs&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24921
 * Address: 0x00467194  Size: 0x50
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CCustomFileSystem; source candidate from embedded path
 * Source file candidate: CCustomFileSystem.cpp
 * Section: .text
 * Alias symbol indices: 24921
 * Status: analysis listing
 */

00467194 <_ZN17CCustomFileSystemC2ERN3glf2FsE>:
  467194:	e92d4070 	push	{r4, r5, r6, lr}
  467198:	e59f503c 	ldr	r5, [pc, #60]	; 4671dc <_ZN17CCustomFileSystemC2ERN3glf2FsE+0x48>
  46719c:	e1a04000 	mov	r4, r0
  4671a0:	eb09b2b9 	bl	6d3c8c <_ZN6glitch2io14CGlfFileSystemC2ERN3glf2FsE>
  4671a4:	e59f2034 	ldr	r2, [pc, #52]	; 4671e0 <_ZN17CCustomFileSystemC2ERN3glf2FsE+0x4c>
  4671a8:	e08f5005 	add	r5, pc, r5
  4671ac:	e3a03000 	mov	r3, #0	; 0x0
  4671b0:	e1a00004 	mov	r0, r4
  4671b4:	e5843044 	str	r3, [r4, #68]
  4671b8:	e7952002 	ldr	r2, [r5, r2]
  4671bc:	e5843030 	str	r3, [r4, #48]
  4671c0:	e2822008 	add	r2, r2, #8	; 0x8
  4671c4:	e5843034 	str	r3, [r4, #52]
  4671c8:	e5842000 	str	r2, [r4]
  4671cc:	e5843038 	str	r3, [r4, #56]
  4671d0:	e584303c 	str	r3, [r4, #60]
  4671d4:	e5843040 	str	r3, [r4, #64]
  4671d8:	e8bd8070 	pop	{r4, r5, r6, pc}
  4671dc:	00a1e2fc 	.word	0x00a1e2fc
  4671e0:	000034e0 	.word	0x000034e0
