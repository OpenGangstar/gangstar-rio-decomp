/* _ZN4Data15SystemCloseShop4readEP11IStreamBase
 * Data::SystemCloseShop::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18179
 * Address: 0x005f8930  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::SystemCloseShop
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 18179
 * Status: analysis listing
 */

005f8930 <_ZN4Data15SystemCloseShop4readEP11IStreamBase>:
  5f8930:	e1a03001 	mov	r3, r1
  5f8934:	e3a02004 	mov	r2, #4	; 0x4
  5f8938:	e92d4010 	push	{r4, lr}
  5f893c:	e2804004 	add	r4, r0, #4	; 0x4
  5f8940:	e593c000 	ldr	ip, [r3]
  5f8944:	e1a00001 	mov	r0, r1
  5f8948:	e3a03000 	mov	r3, #0	; 0x0
  5f894c:	e1a01004 	mov	r1, r4
  5f8950:	e1a0e00f 	mov	lr, pc
  5f8954:	e59cf014 	ldr	pc, [ip, #20]
  5f8958:	e1a00004 	mov	r0, r4
  5f895c:	e8bd4010 	pop	{r4, lr}
  5f8960:	eafd3d98 	b	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
