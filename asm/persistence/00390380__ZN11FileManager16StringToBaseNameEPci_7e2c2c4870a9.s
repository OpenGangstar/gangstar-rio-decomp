/* _ZN11FileManager16StringToBaseNameEPci
 * FileManager::StringToBaseName(char*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20131
 * Address: 0x00390380  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:FileManager; source candidate from embedded path
 * Source file candidate: FileManager.cpp
 * Section: .text
 * Alias symbol indices: 20131
 * Status: analysis listing
 */

00390380 <_ZN11FileManager16StringToBaseNameEPci>:
  390380:	e3510000 	cmp	r1, #0	; 0x0
  390384:	d12fff1e 	bxle	lr
  390388:	e3a03000 	mov	r3, #0	; 0x0
  39038c:	e0800001 	add	r0, r0, r1
  390390:	e1a0c003 	mov	ip, r3
  390394:	e17020d1 	ldrsb	r2, [r0, #-1]!
  390398:	e2833001 	add	r3, r3, #1	; 0x1
  39039c:	e352005f 	cmp	r2, #95	; 0x5f
  3903a0:	05c0c000 	strbeq	ip, [r0]
  3903a4:	e1530001 	cmp	r3, r1
  3903a8:	1afffff9 	bne	390394 <_ZN11FileManager16StringToBaseNameEPci+0x14>
  3903ac:	e12fff1e 	bx	lr
