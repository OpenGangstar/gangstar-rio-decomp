/* _Z19NativeCallMoreGamesRKN7gameswf12FunctionCallE
 * NativeCallMoreGames(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21072
 * Address: 0x005af684  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 21072
 * Status: analysis listing
 */

005af684 <_Z19NativeCallMoreGamesRKN7gameswf12FunctionCallE>:
  5af684:	e59f002c 	ldr	r0, [pc, #44]	; 5af6b8 <_Z19NativeCallMoreGamesRKN7gameswf12FunctionCallE+0x34>
  5af688:	e92d4010 	push	{r4, lr}
  5af68c:	e08f0000 	add	r0, pc, r0
  5af690:	ebf7044c 	bl	3707c8 <_ZN3glf11GlobalsBaseD1Ev-0xd80>
  5af694:	e59f2020 	ldr	r2, [pc, #32]	; 5af6bc <_Z19NativeCallMoreGamesRKN7gameswf12FunctionCallE+0x38>
  5af698:	e3073ae8 	movw	r3, #31464	; 0x7ae8
  5af69c:	e79f2002 	ldr	r2, [pc, r2]
  5af6a0:	e3403001 	movt	r3, #1	; 0x1
  5af6a4:	e5922000 	ldr	r2, [r2]
  5af6a8:	e7920003 	ldr	r0, [r2, r3]
  5af6ac:	ebfdca2f 	bl	521f70 <_ZNK13StringManager20getCurrentPackStringEv>
  5af6b0:	e8bd4010 	pop	{r4, lr}
  5af6b4:	eaf70ad9 	b	372220 <_ZN3glf14AndroidOpenIGPEPKc>
  5af6b8:	007a0b90 	.word	0x007a0b90
  5af6bc:	008da5e8 	.word	0x008da5e8
