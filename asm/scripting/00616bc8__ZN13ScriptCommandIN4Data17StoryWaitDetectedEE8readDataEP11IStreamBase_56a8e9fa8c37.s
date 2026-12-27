/* _ZN13ScriptCommandIN4Data17StoryWaitDetectedEE8readDataEP11IStreamBase
 * ScriptCommand<Data::StoryWaitDetected>::readData(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28528
 * Address: 0x00616bc8  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 28528
 * Status: analysis listing
 */

00616bc8 <_ZN13ScriptCommandIN4Data17StoryWaitDetectedEE8readDataEP11IStreamBase>:
  616bc8:	e1a03001 	mov	r3, r1
  616bcc:	e3a02004 	mov	r2, #4	; 0x4
  616bd0:	e92d4010 	push	{r4, lr}
  616bd4:	e280400c 	add	r4, r0, #12	; 0xc
  616bd8:	e593c000 	ldr	ip, [r3]
  616bdc:	e1a00001 	mov	r0, r1
  616be0:	e3a03000 	mov	r3, #0	; 0x0
  616be4:	e1a01004 	mov	r1, r4
  616be8:	e1a0e00f 	mov	lr, pc
  616bec:	e59cf014 	ldr	pc, [ip, #20]
  616bf0:	e1a00004 	mov	r0, r4
  616bf4:	e8bd4010 	pop	{r4, lr}
  616bf8:	eafcc4f2 	b	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
