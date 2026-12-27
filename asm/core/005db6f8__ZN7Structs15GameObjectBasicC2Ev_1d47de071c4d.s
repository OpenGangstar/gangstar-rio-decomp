/* _ZN7Structs15GameObjectBasicC2Ev
 * Structs::GameObjectBasic::GameObjectBasic()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20016
 * Address: 0x005db6f8  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:Structs
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 20016
 * Status: analysis listing
 */

005db6f8 <_ZN7Structs15GameObjectBasicC2Ev>:
  5db6f8:	e59f1030 	ldr	r1, [pc, #48]	; 5db730 <_ZN7Structs15GameObjectBasicC2Ev+0x38>
  5db6fc:	e3a0c000 	mov	ip, #0	; 0x0
  5db700:	e59f202c 	ldr	r2, [pc, #44]	; 5db734 <_ZN7Structs15GameObjectBasicC2Ev+0x3c>
  5db704:	e08f1001 	add	r1, pc, r1
  5db708:	e580c014 	str	ip, [r0, #20]
  5db70c:	e580c00c 	str	ip, [r0, #12]
  5db710:	e7912002 	ldr	r2, [r1, r2]
  5db714:	e580c010 	str	ip, [r0, #16]
  5db718:	e282200c 	add	r2, r2, #12	; 0xc
  5db71c:	e5802034 	str	r2, [r0, #52]
  5db720:	e5802004 	str	r2, [r0, #4]
  5db724:	e5802028 	str	r2, [r0, #40]
  5db728:	e5802030 	str	r2, [r0, #48]
  5db72c:	e12fff1e 	bx	lr
  5db730:	008a9da0 	.word	0x008a9da0
  5db734:	000041b8 	.word	0x000041b8
