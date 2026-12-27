/* _ZN16CCustomPakReader8openFileEPKc
 * CCustomPakReader::openFile(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27898
 * Address: 0x00468fd8  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:CCustomPakReader; source candidate from embedded path
 * Source file candidate: CCustomPakReader.cpp
 * Section: .text
 * Alias symbol indices: 27898
 * Status: analysis listing
 */

00468fd8 <_ZN16CCustomPakReader8openFileEPKc>:
  468fd8:	e92d4070 	push	{r4, r5, r6, lr}
  468fdc:	e1a05001 	mov	r5, r1
  468fe0:	e1a04000 	mov	r4, r0
  468fe4:	e1a01002 	mov	r1, r2
  468fe8:	e1a00005 	mov	r0, r5
  468fec:	eb00009e 	bl	46926c <_ZN16CCustomPakReader8findFileEPKc>
  468ff0:	e3700001 	cmn	r0, #1	; 0x1
  468ff4:	03a03000 	moveq	r3, #0	; 0x0
  468ff8:	05843000 	streq	r3, [r4]
  468ffc:	0a000003 	beq	469010 <_ZN16CCustomPakReader8openFileEPKc+0x38>
  469000:	e1a02000 	mov	r2, r0
  469004:	e1a01005 	mov	r1, r5
  469008:	e1a00004 	mov	r0, r4
  46900c:	eb000001 	bl	469018 <_ZN16CCustomPakReader8openFileEi>
  469010:	e1a00004 	mov	r0, r4
  469014:	e8bd8070 	pop	{r4, r5, r6, pc}
