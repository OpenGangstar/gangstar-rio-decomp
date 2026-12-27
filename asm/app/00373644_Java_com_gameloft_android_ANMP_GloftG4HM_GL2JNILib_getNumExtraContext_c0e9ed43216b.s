/* Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_getNumExtraContext
 * Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_getNumExtraContext
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13532
 * Address: 0x00373644  Size: 0x14
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: JNI entry point of the game library class
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 13532
 * Status: analysis listing
 */

00373644 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_getNumExtraContext>:
  373644:	e92d4010 	push	{r4, lr}
  373648:	eb00073b 	bl	37533c <_ZN3glf3App11GetInstanceEv>
  37364c:	eb000681 	bl	375058 <_ZNK3glf3App19GetCreationSettingsEv>
  373650:	e590003c 	ldr	r0, [r0, #60]
  373654:	e8bd8010 	pop	{r4, pc}
