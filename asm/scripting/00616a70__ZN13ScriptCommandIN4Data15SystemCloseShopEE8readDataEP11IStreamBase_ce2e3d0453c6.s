/* _ZN13ScriptCommandIN4Data15SystemCloseShopEE8readDataEP11IStreamBase
 * ScriptCommand<Data::SystemCloseShop>::readData(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 679
 * Address: 0x00616a70  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 679
 * Status: analysis listing
 */

00616a70 <_ZN13ScriptCommandIN4Data15SystemCloseShopEE8readDataEP11IStreamBase>:
  616a70:	e1a03001 	mov	r3, r1
  616a74:	e3a02004 	mov	r2, #4	; 0x4
  616a78:	e92d4010 	push	{r4, lr}
  616a7c:	e280400c 	add	r4, r0, #12	; 0xc
  616a80:	e593c000 	ldr	ip, [r3]
  616a84:	e1a00001 	mov	r0, r1
  616a88:	e3a03000 	mov	r3, #0	; 0x0
  616a8c:	e1a01004 	mov	r1, r4
  616a90:	e1a0e00f 	mov	lr, pc
  616a94:	e59cf014 	ldr	pc, [ip, #20]
  616a98:	e1a00004 	mov	r0, r4
  616a9c:	e8bd4010 	pop	{r4, lr}
  616aa0:	eafcc548 	b	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
