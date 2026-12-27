/* _ZN11FileManager19_GetNamesFromPrefixEPKcPA256_c
 * FileManager::_GetNamesFromPrefix(char const*, char (*) [256])
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2756
 * Address: 0x003900d4  Size: 0xa0
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:FileManager; source candidate from embedded path
 * Source file candidate: FileManager.cpp
 * Section: .text
 * Alias symbol indices: 2756
 * Status: analysis listing
 */

003900d4 <_ZN11FileManager19_GetNamesFromPrefixEPKcPA256_c>:
  3900d4:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  3900d8:	e24dd00c 	sub	sp, sp, #12	; 0xc
  3900dc:	e1a0b000 	mov	fp, r0
  3900e0:	e1a00001 	mov	r0, r1
  3900e4:	e1a08001 	mov	r8, r1
  3900e8:	e58d2004 	str	r2, [sp, #4]
  3900ec:	ebff811c 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  3900f0:	e59b6000 	ldr	r6, [fp]
  3900f4:	e5967000 	ldr	r7, [r6]
  3900f8:	e3570000 	cmp	r7, #0	; 0x0
  3900fc:	d3a09000 	movle	r9, #0	; 0x0
  390100:	e1a0a000 	mov	sl, r0
  390104:	da000017 	ble	390168 <_ZN11FileManager19_GetNamesFromPrefixEPKcPA256_c+0x94>
  390108:	e3a04000 	mov	r4, #0	; 0x0
  39010c:	e1a09004 	mov	r9, r4
  390110:	ea000001 	b	39011c <_ZN11FileManager19_GetNamesFromPrefixEPKcPA256_c+0x48>
  390114:	e1540007 	cmp	r4, r7
  390118:	aa000012 	bge	390168 <_ZN11FileManager19_GetNamesFromPrefixEPKcPA256_c+0x94>
  39011c:	e5963004 	ldr	r3, [r6, #4]
  390120:	e1a01008 	mov	r1, r8
  390124:	e1a0200a 	mov	r2, sl
  390128:	e0833184 	add	r3, r3, r4, lsl #3
  39012c:	e2844001 	add	r4, r4, #1	; 0x1
  390130:	e5935004 	ldr	r5, [r3, #4]
  390134:	e1a00005 	mov	r0, r5
  390138:	ebff80eb 	bl	3704ec <_ZN3glf11GlobalsBaseD1Ev-0x105c>
  39013c:	e3500000 	cmp	r0, #0	; 0x0
  390140:	1afffff3 	bne	390114 <_ZN11FileManager19_GetNamesFromPrefixEPKcPA256_c+0x40>
  390144:	e59d3004 	ldr	r3, [sp, #4]
  390148:	e1a01005 	mov	r1, r5
  39014c:	e0830409 	add	r0, r3, r9, lsl #8
  390150:	e2899001 	add	r9, r9, #1	; 0x1
  390154:	ebff82bb 	bl	370c48 <_ZN3glf11GlobalsBaseD1Ev-0x900>
  390158:	e59b6000 	ldr	r6, [fp]
  39015c:	e5967000 	ldr	r7, [r6]
  390160:	e1540007 	cmp	r4, r7
  390164:	baffffec 	blt	39011c <_ZN11FileManager19_GetNamesFromPrefixEPKcPA256_c+0x48>
  390168:	e1a00009 	mov	r0, r9
  39016c:	e28dd00c 	add	sp, sp, #12	; 0xc
  390170:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
