/* _ZN17CCustomFileSystem20addFolderFileArchiveEPKcbb
 * CCustomFileSystem::addFolderFileArchive(char const*, bool, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6214
 * Address: 0x00467ecc  Size: 0xa4
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CCustomFileSystem; source candidate from embedded path
 * Source file candidate: CCustomFileSystem.cpp
 * Section: .text
 * Alias symbol indices: 6214
 * Status: analysis listing
 */

00467ecc <_ZN17CCustomFileSystem20addFolderFileArchiveEPKcbb>:
  467ecc:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  467ed0:	e24dd01c 	sub	sp, sp, #28	; 0x1c
  467ed4:	e1a04000 	mov	r4, r0
  467ed8:	e28d5004 	add	r5, sp, #4	; 0x4
  467edc:	e1a06002 	mov	r6, r2
  467ee0:	e1a00005 	mov	r0, r5
  467ee4:	e28d2014 	add	r2, sp, #20	; 0x14
  467ee8:	e1a08003 	mov	r8, r3
  467eec:	e1a0a001 	mov	sl, r1
  467ef0:	ebfe3113 	bl	3f4344 <_ZNSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS1_6memory13E_MEMORY_HINTE0EEEEC1EPKcRKS6_>
  467ef4:	e5947040 	ldr	r7, [r4, #64]
  467ef8:	e5943044 	ldr	r3, [r4, #68]
  467efc:	e1570003 	cmp	r7, r3
  467f00:	0a000015 	beq	467f5c <_ZN17CCustomFileSystem20addFolderFileArchiveEPKcbb+0x90>
  467f04:	e3570000 	cmp	r7, #0	; 0x0
  467f08:	0a000006 	beq	467f28 <_ZN17CCustomFileSystem20addFolderFileArchiveEPKcbb+0x5c>
  467f0c:	e59d0004 	ldr	r0, [sp, #4]
  467f10:	e28d100c 	add	r1, sp, #12	; 0xc
  467f14:	e28d2010 	add	r2, sp, #16	; 0x10
  467f18:	e240000c 	sub	r0, r0, #12	; 0xc
  467f1c:	eb00a4ef 	bl	4912e0 <_ZNSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS1_6memory13E_MEMORY_HINTE0EEEE4_Rep7_M_grabERKS6_SA_>
  467f20:	e5870000 	str	r0, [r7]
  467f24:	e5947040 	ldr	r7, [r4, #64]
  467f28:	e2877004 	add	r7, r7, #4	; 0x4
  467f2c:	e5847040 	str	r7, [r4, #64]
  467f30:	e59d0004 	ldr	r0, [sp, #4]
  467f34:	e28d1008 	add	r1, sp, #8	; 0x8
  467f38:	e240000c 	sub	r0, r0, #12	; 0xc
  467f3c:	ebfe7413 	bl	404f90 <_ZNSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS1_6memory13E_MEMORY_HINTE0EEEE4_Rep10_M_disposeERKS6_>
  467f40:	e1a00004 	mov	r0, r4
  467f44:	e1a0100a 	mov	r1, sl
  467f48:	e1a02006 	mov	r2, r6
  467f4c:	e1a03008 	mov	r3, r8
  467f50:	eb09b0df 	bl	6d42d4 <_ZN6glitch2io14CGlfFileSystem20addFolderFileArchiveEPKcbb>
  467f54:	e28dd01c 	add	sp, sp, #28	; 0x1c
  467f58:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
  467f5c:	e1a01007 	mov	r1, r7
  467f60:	e1a02005 	mov	r2, r5
  467f64:	e284003c 	add	r0, r4, #60	; 0x3c
  467f68:	eb00a77b 	bl	491d5c <_ZNSt6vectorISbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEESaIS8_EE13_M_insert_auxEN9__gnu_cxx17__normal_iteratorIPS8_SA_EERKS8_>
  467f6c:	eaffffef 	b	467f30 <_ZN17CCustomFileSystem20addFolderFileArchiveEPKcbb+0x64>
