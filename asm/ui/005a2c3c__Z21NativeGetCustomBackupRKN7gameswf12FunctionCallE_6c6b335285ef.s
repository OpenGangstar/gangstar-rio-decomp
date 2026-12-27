/* _Z21NativeGetCustomBackupRKN7gameswf12FunctionCallE
 * NativeGetCustomBackup(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34172
 * Address: 0x005a2c3c  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 34172
 * Status: analysis listing
 */

005a2c3c <_Z21NativeGetCustomBackupRKN7gameswf12FunctionCallE>:
  5a2c3c:	e59f3010 	ldr	r3, [pc, #16]	; 5a2c54 <_Z21NativeGetCustomBackupRKN7gameswf12FunctionCallE+0x18>
  5a2c40:	e79f3003 	ldr	r3, [pc, r3]
  5a2c44:	e5930000 	ldr	r0, [r3]
  5a2c48:	e3500000 	cmp	r0, #0	; 0x0
  5a2c4c:	012fff1e 	bxeq	lr
  5a2c50:	eafc5179 	b	4b723c <_ZNK6Player10getCustomsEv>
  5a2c54:	008e5fac 	.word	0x008e5fac
