/* _ZN11FileManager17StringToShortNameEPci
 * FileManager::StringToShortName(char*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19937
 * Address: 0x0039031c  Size: 0x48
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:FileManager; source candidate from embedded path
 * Source file candidate: FileManager.cpp
 * Section: .text
 * Alias symbol indices: 19937
 * Status: analysis listing
 */

0039031c <_ZN11FileManager17StringToShortNameEPci>:
  39031c:	e3510001 	cmp	r1, #1	; 0x1
  390320:	d12fff1e 	bxle	lr
  390324:	e2403001 	sub	r3, r0, #1	; 0x1
  390328:	e3a0c05f 	mov	ip, #95	; 0x5f
  39032c:	e0831001 	add	r1, r3, r1
  390330:	e4d03001 	ldrb	r3, [r0], #1
  390334:	e353002e 	cmp	r3, #46	; 0x2e
  390338:	e6ef3073 	uxtb	r3, r3
  39033c:	0540c001 	strbeq	ip, [r0, #-1]
  390340:	e2432041 	sub	r2, r3, #65	; 0x41
  390344:	0a000003 	beq	390358 <_ZN11FileManager17StringToShortNameEPci+0x3c>
  390348:	e6ef2072 	uxtb	r2, r2
  39034c:	e2833020 	add	r3, r3, #32	; 0x20
  390350:	e3520019 	cmp	r2, #25	; 0x19
  390354:	95403001 	strbls	r3, [r0, #-1]
  390358:	e1500001 	cmp	r0, r1
  39035c:	1afffff3 	bne	390330 <_ZN11FileManager17StringToShortNameEPci+0x14>
  390360:	e12fff1e 	bx	lr
