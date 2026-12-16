Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797410107;
	b=3WiL9FKSg2oDJMAohQycsie4fjHkrOYPGUUKIraiNciEG5k9UxSnIPD/RSFT7u35NIYC
	 x9XnAF14tcynXvC8ckxlE9EyWsMSOSpQkI1cqXUeLDgljZL1ZLam1eZWvuHLTBULbpUmw
	 K5+DMe8xCM/i0LJim0ZEEvhvFkH1CTlMBa5At7W8lN6IByw+MBKG8v0MOwpF6CqMjZ1Op
	 lhNXU+5uKe75oEssETm3paoY5xQkYpQcGQmbssJIavrXiT3DRyw3KzkwehaDmNdpaVsnj
	 sZEISUyYkappZ2rgnZ+1DY4Wc8hnPHptjHqRvE9LS/O1bgnCo7Ji4sq8Hv/vnI0l6nA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797410107;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3d4aq4CXLYwnDRHHMsXGOOs5Ik5Vp2xQU8Xd1+bcRZQ=;
	b=eHxvEW0pJK9n/92mtngANobK2mBIMjofYDlvLfS7Q/m+BHHf1kDX2BpYNkIttT/VsjTU
	 tswnsdjmdeFtWHaf8gc5CwL8xHR26bLtsLbITmtO9ulIpTLSBeKOxZ1k57SM/j+ITSZzK
	 3uSnwKjV5XalNIt8NcRXPUtn1X3/uv3l1xtI/d4Xr3UMQQd4/eLCKTp7SLf9XXnPSu2sP
	 TNSjBUeheLyzKUzYaOv1jHzwiO8xYhuJBeDfPkBHZdad7dHu7j2fBqs75Tr6DrobysJbg
	 JoNEh/1ZaKMsaULBUHNEjncAdLyxCsDDYl89dFv2K73UWuDUgGr69yO7wRqDdjLQC6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EfbFLZ2W;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84F6A606A31F;
	Wed, 16 Dec 2026 08:35:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EfbFLZ2W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA4131F01562;
	Wed, 16 Dec 2026 08:35:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797410107;
	bh=3d4aq4CXLYwnDRHHMsXGOOs5Ik5Vp2xQU8Xd1+bcRZQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EfbFLZ2WNtQI2WatsgTangtf3qMop20vxB59ZMJHmraOrq/gzDxRZS56U6rfLOTei
	 PlPAshyBDXJ9GQx1av69ELKmHhlad73A0ZNes858NNy2guM/CBO6zqoK6oaFaMsaRM
	 nDRMEWa+6UOYSznUyn0MTSAnhvnpaltMKmouL34ZGNjkBZzcEI2rsFlCP48OOTD9Ek
	 //TabbtrcYs1d0AYiVT7CNJnrI9POK7T05WF3mKQU/CmpU7QI+QseSZ6SdgT8b8W14
	 xabi+WhmmRbfUNtIT5YpPANyF/he7Xj48LO7Jp44zSy7pWzhk+ivrX+G3UX3S9yfbS
	 i5Z6FcWlCDEcw==
Message-ID: <sashiko-outbox-272520@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 20/25] ASoC: qcom: audioreach: add speaker protection
 calibration state control
Reply-To: sashiko-reviews@lists.linux.dev
To: "Srinivas Kandagatla" <srinivas.kandagatla@oss.qualcomm.com>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216080323.19893-21-srinivas.kandagatla@oss.qualcomm.com>
References: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
 <20261216080323.19893-21-srinivas.kandagatla@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 08:35:06 +0000

Thank you for your contribution! Sashiko AI review found 15 potential
issues to consider:
- [High] ASoC: qcom: audioreach: unreadable speaker T0 silently cached
  as 0 degC
- [High] ASoC: qcom: audioreach: thermal_zone_get_temp() deadlocks on
  qcom_apr_rx
- [Medium] ASoC: qcom: audioreach: commit message omits Calibrate
  control and abort
- [Medium] ASoC: qcom: audioreach: audioreach_sp_finish_calibration()
  clobbers new run
- [Medium] ASoC: qcom: audioreach: watchdog resets mode before disarming
  sp_vi_r0.armed
- [Medium] ASoC: qcom: audioreach: trigger sets mode before scheduling
  watchdog
- [Medium] ASoC: qcom: q6apm: q6apm_graph_close() aborts VI calibration
  prematurely
- [Medium] ASoC: qcom: audioreach: TOCTOU race between mode sample and
  watchdog expiry
- [Medium] ASoC: qcom: audioreach: stale calibration state and colliding
  raw enum UAPI
- [Medium] ASoC: qcom: audioreach: writable boolean calibrate control
  lacks Switch suffix
- [Medium] ASoC: qcom: audioreach: audioreach_put_sp_calibrate() lacks
  boolean range check
- [Low] ASoC: qcom: audioreach: unclamped calibration state exceeds
  kcontrol bounds
- [Low] ASoC: qcom: audioreach: unclamped calibration state can exceed
  kcontrol max
- [Low] ASoC: qcom: audioreach: audioreach_info_sp_calibrate()
  duplicates core helper
- [Low] ASoC: qcom: audioreach: Speaker Protection Calibrate comment
  contradicts code
--

commit 4715dbc7eab6faa670bcfdd6430d4abb70ab50ad
Author: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>

> ASoC: qcom: audioreach: add speaker protection calibration state control
>
> Add a read-only "Speaker Protection Calibration State" control with
> each speaker's last calibration state, so userspace can follow a run.
>
> Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>

[Severity: Medium]
Should the commit message also describe the new writable "Speaker
Protection Calibrate" control and the q6apm calibration-abort hooks?

The changelog only mentions the read-only "Speaker Protection Calibration
State" control, leaving both a new writable UAPI mixer control and the
q6apm_graph_stop() / q6apm_graph_close() abort lifecycle behavior
undocumented (or candidates for separate patches).

> diff --git a/sound/soc/qcom/qdsp6/audioreach.c b/sound/soc/qcom/qdsp6/aud=
ioreach.c
> index cd572406f63e8..82260a113aa44 100644
> --- a/sound/soc/qcom/qdsp6/audioreach.c
> +++ b/sound/soc/qcom/qdsp6/audioreach.c
> @@ -1697,6 +1697,21 @@ int audioreach_get_sp_vi_t0(long *vals, unsigned i=
nt count)
>  }
>  EXPORT_SYMBOL_GPL(audioreach_get_sp_vi_t0);
> =20
> +/* Latest calibration state per speaker, 0 before any event */
> +int audioreach_get_sp_vi_cal_state(long *vals, unsigned int count)
> +{
> +	unsigned int i;
> +
> +	guard(mutex)(&sp_vi_r0_lock);
> +
> +	count =3D min(count, MAX_SP_VI_SPEAKERS);
> +	for (i =3D 0; i < count; i++)
> +		vals[i] =3D sp_vi_r0.last_state[i];
> +
> +	return count;
> +}
> +EXPORT_SYMBOL_GPL(audioreach_get_sp_vi_cal_state);

[Severity: Medium]
Can userspace polling "Speaker Protection Calibration State" misread
stale or ambiguous states?

audioreach_trigger_sp_calibration() does not clear sp_vi_r0.last_state[],
which is only zeroed later in audioreach_arm_vi_calibration() at graph
prepare time.  After a prior successful run, writing 1 to trigger a new
calibration and polling the state immediately returns stale
VI_CALIBRATION_STATE_SUCCESS until the graph prepares (or permanently if
the watchdog expires without a graph ever preparing).

Using 0 for unset, unused, freshly armed, and early-aborted speaker slots
also collides with VI_CALIBRATION_STATE_INCORRECT_OP_MODE (0), while
aborted non-terminal slots are rewritten to VI_CALIBRATION_STATE_INACTIVE
(1).  In addition, audioreach_info_sp_cal_state() exposes raw integers
from the kernel-private enum vi_calibration_state rather than an
SNDRV_CTL_ELEM_TYPE_ENUMERATED control or a UAPI enum with distinct unset
and aborted values.

[ ... ]

> @@ -1787,6 +1802,8 @@ void audioreach_vi_calibration_event(struct device =
*dev,
>  		for (i =3D 0; i < num_ch; i++) {
>  			u32 state =3D cali->cali_param[i].state;
> =20
> +			sp_vi_r0.last_state[i] =3D state;
> +
>  			if (sp_vi_cali_state_is_failure(state))
>  				success =3D false;
>  			else if (!sp_vi_cali_state_is_terminal(state))

[Severity: Low]
Can storing the raw DSP state into sp_vi_r0.last_state[i] violate the
declared [0, VI_CALIBRATION_STATE_LOW_VI] kcontrol bounds?

The bitmask shift right below already anticipates unknown firmware states
above VI_CALIBRATION_STATE_LOW_VI, but audioreach_get_sp_vi_cal_state()
copies sp_vi_r0.last_state[i] verbatim to long vals[i].  If firmware emits
a state value above 8, reading the control returns an out-of-range value
and fails with -EINVAL under CONFIG_SND_CTL_DEBUG.

[Severity: High]
Does audioreach_vi_calibration_event() silently cache T0 as 0 degC when
the speaker thermal zone cannot be read?

On terminal success, audioreach_vi_calibration_event() calls
audioreach_get_sp_vi_t0() and stores t0_live[i] for every i < n, but
audioreach_get_sp_vi_t0() substitutes 0 on error without indicating
failure:

sound/soc/qcom/qdsp6/audioreach.c:audioreach_get_sp_vi_t0() {
	...
	n =3D min(count, sp_speaker_map.num);
	for (i =3D 0; i < n; i++) {
		int mdeg;

		if (sp_speaker_map.tz[i] &&
		    !thermal_zone_get_temp(sp_speaker_map.tz[i], &mdeg))
			vals[i] =3D div_s64((s64)mdeg * 64, 1000);
		else
			vals[i] =3D 0;
	}
	...
	return n;
}

During calibration playback the WSA884x PA is on, so wsa884x_get_temp()
returns -EAGAIN on a first run with no prior off-PA reading, which
thermal_zone_get_temp() turns into -ENODATA.  Caching the warm measured
R0 paired with T0 =3D 0 degC shifts the DSP voice-coil temperature estimate
downward by ~25-40 degC on all later Normal-mode playback.

[Severity: High]
Can calling audioreach_get_sp_vi_t0() synchronously inside
audioreach_vi_calibration_event() deadlock the qcom_apr_rx workqueue?

graph_callback() runs audioreach_vi_calibration_event() directly on the
single-threaded qcom_apr_rx workqueue, which also delivers q6prm clock
replies.  When wsa884x->pa_on is false, thermal_zone_get_temp() resumes
the WSA884x and its SoundWire/WSA-macro parents, issuing a synchronous
q6prmcc clock prepare over GPR:

qcom_apr_rx (single-threaded)
  graph_callback() -> audioreach_vi_calibration_event()
    audioreach_get_sp_vi_t0() -> thermal_zone_get_temp()
      wsa884x_get_temp() -> pm_runtime_resume_and_get()
        ... -> clk_prepare_enable(wsa->macro)
          q6prm_send_cmd_sync()
            wait_event_timeout(&prm->wait, ...)  <-- self-deadlock

This blocks all GPR responses and PCM completions on qcom_apr_rx for 5
seconds per clock vote and can also form an ABBA deadlock on
clk_prepare_lock with another thread waiting on a q6prmcc reply.

[ ... ]

> @@ -1859,6 +1876,19 @@ void audioreach_vi_calibration_event(struct device=
 *dev,
>  		audioreach_sp_finish_calibration();
>  }
> =20
> +/* A run cut short never reports a final state, close it out */
> +void audioreach_vi_calibration_abort(struct device *dev)
> +{
> +	if (!audioreach_sp_close_vi_run(dev))
> +		return;
> +
> +	dev_info(dev, "VI calibration aborted: graph stopped before the DSP fin=
ished\n");
> +
> +	/* Edge-triggered: the mode auto-returns to Normal on abort too. */
> +	audioreach_sp_finish_calibration();
> +}
> +EXPORT_SYMBOL_GPL(audioreach_vi_calibration_abort);

[Severity: Medium]
Can audioreach_sp_finish_calibration() cancel a newly triggered run's
watchdog and clobber its calibration mode back to Normal?

audioreach_sp_close_vi_run() drops sp_vi_r0_lock before
audioreach_sp_finish_calibration() runs, leaving sp_operation_mode and
sp_cal_watchdog unserialized against watchdog expiry and a new trigger:

CPU0 (abort)           CPU1 (watchdog)         CPU2 (userspace)
sp_close_vi_run()
  armed =3D false
  unlock(sp_vi_r0_lock)
                       sp_cal_watchdog_fn()
                         cmpxchg(CAL->NORMAL)
                         sp_close_vi_run()
                                               trigger_sp_calibration()
                                                 cmpxchg(NORMAL->CAL)
                                                 schedule_delayed_work()
sp_finish_calibration()
  cancel_delayed_work_sync()  <-- cancels run 2's watchdog
  WRITE_ONCE(mode, NORMAL)    <-- clobbers run 2's mode

The userspace calibration trigger returns success, yet the next playback
silently runs in Normal mode instead of Calibration mode.

> diff --git a/sound/soc/qcom/qdsp6/q6apm.c b/sound/soc/qcom/qdsp6/q6apm.c
> index 352ebffdbd3e1..96cf252dfe981 100644
> --- a/sound/soc/qcom/qdsp6/q6apm.c
> +++ b/sound/soc/qcom/qdsp6/q6apm.c
> @@ -818,10 +818,19 @@ struct q6apm_graph *q6apm_graph_open(struct device =
*dev, q6apm_cb cb,
>  }
>  EXPORT_SYMBOL_GPL(q6apm_graph_open);
> =20
> +static void q6apm_graph_abort_vi_calibration(struct q6apm_graph *graph)
> +{
> +	if (q6apm_find_module_by_mid(graph, MODULE_ID_SPEAKER_PROTECTION_VI))
> +		audioreach_vi_calibration_abort(graph->dev);
> +}
> +
>  int q6apm_graph_close(struct q6apm_graph *graph)
>  {
>  	struct audioreach_graph *ar_graph =3D graph->ar_graph;
> =20
> +	/* Covers a graph closed without ever being started, e.g. on prepare fa=
ilure */
> +	q6apm_graph_abort_vi_calibration(graph);
> +
>  	graph->ar_graph =3D NULL;
>  	kref_put(&ar_graph->refcount, q6apm_put_audioreach_graph);
>  	gpr_free_port(graph->port);

[Severity: Medium]
Does q6apm_graph_close() abort VI calibration too early and without
checking graph ownership?

struct audioreach_graph is refcounted across multiple q6apm_graph_open()
handles, so calling q6apm_graph_abort_vi_calibration() before kref_put()
aborts an active calibration when a secondary handle closes even though
the DSP graph stays open.  Even on the final reference, aborting before
q6apm_put_audioreach_graph() sends APM_CMD_GRAPH_CLOSE and before
gpr_free_port(graph->port) unregisters graph_callback() resets
sp_operation_mode while the port can still deliver stale calibration
events to a newly triggered run.

In addition, q6apm_graph_abort_vi_calibration() only checks for
MODULE_ID_SPEAKER_PROTECTION_VI and not whether this graph armed the run,
so stopping or closing another VI-containing graph also aborts it.

> diff --git a/sound/soc/qcom/qdsp6/topology.c b/sound/soc/qcom/qdsp6/topol=
ogy.c
> index a5468d1c252f0..966b7c08b8dbd 100644
> --- a/sound/soc/qcom/qdsp6/topology.c
> +++ b/sound/soc/qcom/qdsp6/topology.c
> @@ -1545,6 +1545,57 @@ static int audioreach_get_sp_t0(struct snd_kcontro=
l *kcontrol,
>  	return 0;
>  }
> =20
> +/* Last calibration state per speaker (enum vi_calibration_state) */
> +static int audioreach_info_sp_cal_state(struct snd_kcontrol *kcontrol,
> +					struct snd_ctl_elem_info *uinfo)
> +{
> +	uinfo->type =3D SNDRV_CTL_ELEM_TYPE_INTEGER;
> +	uinfo->count =3D MAX_SP_VI_SPEAKERS;
> +	uinfo->value.integer.min =3D VI_CALIBRATION_STATE_INCORRECT_OP_MODE;
> +	uinfo->value.integer.max =3D VI_CALIBRATION_STATE_LOW_VI;
> +
> +	return 0;
> +}

[Severity: Low]
Can audioreach_get_sp_cal_state() return a value above the
VI_CALIBRATION_STATE_LOW_VI upper bound declared here?

audioreach_vi_calibration_event() stores the raw u32 DSP state without
clamping, so an unknown firmware state above VI_CALIBRATION_STATE_LOW_VI
exceeds uinfo->value.integer.max (and wraps negative on 32-bit if bit 31
is set), causing snd_ctl_elem_read() to fail with -EINVAL under
CONFIG_SND_CTL_DEBUG.

[ ... ]

> +static int audioreach_info_sp_calibrate(struct snd_kcontrol *kcontrol,
> +					struct snd_ctl_elem_info *uinfo)
> +{
> +	uinfo->type =3D SNDRV_CTL_ELEM_TYPE_BOOLEAN;
> +	uinfo->count =3D 1;
> +	uinfo->value.integer.min =3D 0;
> +	uinfo->value.integer.max =3D 1;
> +
> +	return 0;
> +}

[Severity: Low]
Can this use the existing ALSA core helper snd_ctl_boolean_mono_info()
directly in .info instead of duplicating it?

[ ... ]

> +static int audioreach_put_sp_calibrate(struct snd_kcontrol *kcontrol,
> +				       struct snd_ctl_elem_value *ucontrol)
> +{
> +	if (!ucontrol->value.integer.value[0])
> +		return 0;
> +
> +	return audioreach_trigger_sp_calibration() ? : 1;
> +}

[Severity: Medium]
Should audioreach_put_sp_calibrate() reject values outside [0, 1] with
-EINVAL?

snd_ctl_elem_write() only validates element bounds when
CONFIG_SND_CTL_INPUT_VALIDATION is enabled, so writing -1 or 2 triggers
calibration instead of failing (which also fails the alsa/mixer-test
invalid boolean check).

[Severity: Medium]
With audioreach_trigger_sp_calibration() now exposed to userspace, can a
stale watchdog disarm a newly armed calibration run?

audioreach_sp_cal_watchdog_fn() resets sp_operation_mode to Normal before
calling audioreach_sp_close_vi_run(NULL):

CPU0 (run 1 watchdog)             CPU1 (run 2 trigger + prepare)
audioreach_sp_cal_watchdog_fn()
  cmpxchg(CAL -> NORMAL)
                                  audioreach_trigger_sp_calibration()
                                    cmpxchg(NORMAL -> CAL)
                                  audioreach_speaker_protection_vi()
                                    audioreach_arm_vi_calibration()
                                      sp_vi_r0.armed =3D true
  audioreach_sp_close_vi_run(NULL)
    sp_vi_r0.armed =3D false  <-- disarms run 2

All DSP events for run 2 are then silently dropped and sp_operation_mode
stays stuck in Calibration (returning -EBUSY) until the 60-second
watchdog expires.

[Severity: Medium]
Can audioreach_trigger_sp_calibration() leave an orphaned watchdog timer
that prematurely aborts the next calibration run?

audioreach_trigger_sp_calibration() publishes CALIBRATION before queueing
sp_cal_watchdog with schedule_delayed_work():

CPU0 (run 1 trigger)              CPU1 (run 1 prepare + finish/abort)
audioreach_trigger_sp_calibration()
  cmpxchg(NORMAL -> CAL)
                                  audioreach_speaker_protection_vi()
                                    ...
                                  audioreach_sp_finish_calibration()
                                    cancel_delayed_work_sync()
                                    WRITE_ONCE(mode, NORMAL)
  schedule_delayed_work()  <-- queues orphaned timer while mode is NORMAL

If userspace triggers run 2 before that orphaned timer expires,
schedule_delayed_work() does not reset the already-pending deadline, so
run 1's stale timer fires early and aborts run 2.

[Severity: Medium]
Can the watchdog expire between sampling sp_operation_mode in
q6apm_graph_media_format_pcm() and arming calibration in
audioreach_speaker_protection_vi()?

q6apm_graph_media_format_pcm() reads sp_operation_mode locklessly before
sending multiple blocking DSP IPCs:

CPU0 (graph prepare)              CPU1 (watchdog)
q6apm_graph_media_format_pcm()
  cfg->sp_op_mode =3D READ_ONCE()
  ... (blocking DSP IPCs) ...
                                  audioreach_sp_cal_watchdog_fn()
                                    cmpxchg(CAL -> NORMAL)
                                    sp_close_vi_run() -> false
audioreach_speaker_protection_vi()
  audioreach_arm_vi_calibration()  <-- arms run while mode is NORMAL

The DSP is then programmed into calibration mode with sp_vi_r0.armed set
while sp_operation_mode is Normal and no watchdog is active, allowing a
second userspace trigger to overlap with the active DSP calibration.

[ ... ]

> +	{
> +		/*
> +		 * Write-only edge trigger.  Writing 1 arms a calibration run
> +		 * for the next (or current) WSA playback graph; the mode
> +		 * returns to Normal on its own once the DSP reports terminal
> +		 * state, on graph abort, or on the watchdog timeout.
> +		 */
> +		.iface	=3D SNDRV_CTL_ELEM_IFACE_MIXER,
> +		.name	=3D "Speaker Protection Calibrate",
> +		.access	=3D SNDRV_CTL_ELEM_ACCESS_READWRITE |
> +			  SNDRV_CTL_ELEM_ACCESS_VOLATILE,
> +		.info	=3D audioreach_info_sp_calibrate,
> +		.get	=3D audioreach_get_sp_calibrate,
> +		.put	=3D audioreach_put_sp_calibrate,
> +	},

[Severity: Low]
Does this comment contradict the implementation in two ways?

The control uses SNDRV_CTL_ELEM_ACCESS_READWRITE with a .get callback
rather than being write-only, and sp_operation_mode is only sampled at
prepare time in q6apm_graph_media_format_pcm() so writing 1 does not
affect an already-running playback graph.

[Severity: Medium]
Should this writable boolean control name end with " Switch"?

test_ctl_name() in tools/testing/selftests/alsa/mixer-test.c rejects any
writable SNDRV_CTL_ELEM_TYPE_BOOLEAN control whose name does not end in
" Switch".

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216080323.1989=
3-1-srinivas.kandagatla@oss.qualcomm.com?part=3D20
