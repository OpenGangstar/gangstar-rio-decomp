/* _ZN14InGameAppStore22ClearTransactionStatusEv
 * InGameAppStore::ClearTransactionStatus()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31088
 * Address: 0x00545be4  Size: 0x18
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:InGameAppStore
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 31088
 * Status: analysis listing
 */

00545be4 <_ZN14InGameAppStore22ClearTransactionStatusEv>:
  545be4:	e590300c 	ldr	r3, [r0, #12]
  545be8:	e2433005 	sub	r3, r3, #5	; 0x5
  545bec:	e3530001 	cmp	r3, #1	; 0x1
  545bf0:	93a03003 	movls	r3, #3	; 0x3
  545bf4:	9580300c 	strls	r3, [r0, #12]
  545bf8:	e12fff1e 	bx	lr
