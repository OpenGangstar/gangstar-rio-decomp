/* _Z26NativeReleaseSniperBackBtnRKN7gameswf12FunctionCallE
 * NativeReleaseSniperBackBtn(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15121
 * Address: 0x005b1908  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 15121
 * Status: analysis listing
 */

005b1908 <_Z26NativeReleaseSniperBackBtnRKN7gameswf12FunctionCallE>:
  5b1908:	e59f001c 	ldr	r0, [pc, #28]	; 5b192c <_Z26NativeReleaseSniperBackBtnRKN7gameswf12FunctionCallE+0x24>
  5b190c:	e3073af4 	movw	r3, #31476	; 0x7af4
  5b1910:	e3403001 	movt	r3, #1	; 0x1
  5b1914:	e3a01001 	mov	r1, #1	; 0x1
  5b1918:	e79f0000 	ldr	r0, [pc, r0]
  5b191c:	e3a02000 	mov	r2, #0	; 0x0
  5b1920:	e5900000 	ldr	r0, [r0]
  5b1924:	e7900003 	ldr	r0, [r0, r3]
  5b1928:	eafa326d 	b	43e2e4 <_ZN15CControlManager11exitSnipingEbb>
  5b192c:	008d836c 	.word	0x008d836c
