/* _ZN13ScriptCommandIN4Data24SystemSkipCurrentMissionEE8readDataEP11IStreamBase
 * ScriptCommand<Data::SystemSkipCurrentMission>::readData(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14800
 * Address: 0x006169b4  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 14800
 * Status: analysis listing
 */

006169b4 <_ZN13ScriptCommandIN4Data24SystemSkipCurrentMissionEE8readDataEP11IStreamBase>:
  6169b4:	e1a03001 	mov	r3, r1
  6169b8:	e3a02004 	mov	r2, #4	; 0x4
  6169bc:	e92d4010 	push	{r4, lr}
  6169c0:	e280400c 	add	r4, r0, #12	; 0xc
  6169c4:	e593c000 	ldr	ip, [r3]
  6169c8:	e1a00001 	mov	r0, r1
  6169cc:	e3a03000 	mov	r3, #0	; 0x0
  6169d0:	e1a01004 	mov	r1, r4
  6169d4:	e1a0e00f 	mov	lr, pc
  6169d8:	e59cf014 	ldr	pc, [ip, #20]
  6169dc:	e1a00004 	mov	r0, r4
  6169e0:	e8bd4010 	pop	{r4, lr}
  6169e4:	eafcc577 	b	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
