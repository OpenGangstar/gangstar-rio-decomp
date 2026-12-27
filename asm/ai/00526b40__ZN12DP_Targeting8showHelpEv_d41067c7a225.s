/* _ZN12DP_Targeting8showHelpEv
 * DP_Targeting::showHelp()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32533
 * Address: 0x00526b40  Size: 0x2c
 * Instruction mode: ARM
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:DP_Targeting
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 32533
 * Status: analysis listing
 */

00526b40 <_ZN12DP_Targeting8showHelpEv>:
  526b40:	e92d4010 	push	{r4, lr}
  526b44:	eb000a9d 	bl	5295c0 <_ZN12DebugProfile8showHelpEv>
  526b48:	e59f0014 	ldr	r0, [pc, #20]	; 526b64 <_ZN12DP_Targeting8showHelpEv+0x24>
  526b4c:	e08f0000 	add	r0, pc, r0
  526b50:	eb0f78ec 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  526b54:	e59f000c 	ldr	r0, [pc, #12]	; 526b68 <_ZN12DP_Targeting8showHelpEv+0x28>
  526b58:	e08f0000 	add	r0, pc, r0
  526b5c:	e8bd4010 	pop	{r4, lr}
  526b60:	ea0f78e8 	b	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  526b64:	0081f018 	.word	0x0081f018
  526b68:	0081f030 	.word	0x0081f030
