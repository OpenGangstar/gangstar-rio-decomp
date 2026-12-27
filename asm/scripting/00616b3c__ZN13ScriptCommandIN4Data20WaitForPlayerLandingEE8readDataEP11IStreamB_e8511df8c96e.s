/* _ZN13ScriptCommandIN4Data20WaitForPlayerLandingEE8readDataEP11IStreamBase
 * ScriptCommand<Data::WaitForPlayerLanding>::readData(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8967
 * Address: 0x00616b3c  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 8967
 * Status: analysis listing
 */

00616b3c <_ZN13ScriptCommandIN4Data20WaitForPlayerLandingEE8readDataEP11IStreamBase>:
  616b3c:	e1a03001 	mov	r3, r1
  616b40:	e3a02004 	mov	r2, #4	; 0x4
  616b44:	e92d4010 	push	{r4, lr}
  616b48:	e280400c 	add	r4, r0, #12	; 0xc
  616b4c:	e593c000 	ldr	ip, [r3]
  616b50:	e1a00001 	mov	r0, r1
  616b54:	e3a03000 	mov	r3, #0	; 0x0
  616b58:	e1a01004 	mov	r1, r4
  616b5c:	e1a0e00f 	mov	lr, pc
  616b60:	e59cf014 	ldr	pc, [ip, #20]
  616b64:	e1a00004 	mov	r0, r4
  616b68:	e8bd4010 	pop	{r4, lr}
  616b6c:	eafcc515 	b	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
