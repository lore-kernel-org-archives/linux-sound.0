Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797409395;
	b=gxw7VD8IVPbY6TTp0uTptPhk786HK8PQaLruhFzhOBMb/bCvcYe5ju5Jpc3QLHrDDRVm
	 Hp9txQHBXoqEQ2dHHwuzjQuNUMCW/fQsynazQ33j77phrK7WEmYuze81fj7BxVYmIKsgj
	 WhaByIV5OTNYvXhqdK6BfojZ1FUiXFobUWjxw4WSBA2iKZkZrcB2RI68L2V/z5bYQWgSF
	 HUVNW6mHB1BzWAkjc9HDTpqIP1Q+GnfdnpwAaU5MNUdvGTYHOST+70sEDYSTcVCNUwbW/
	 v/8YHLJQgQHPorT+rrsXAQsUr5310TeoQxqj8YPtxeblMOrRvOTv9W+QXHAg5wfuYuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797409395;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jqkx1u32OJ54m1w5TXSxdX6/fcZVJotsbRNBoscgpM0=;
	b=4GQvt0Vh6OWhPbHwNtMBPOq7AiRY67XYKaWvffZxvYhZ4orIE0/Cky0R3m+G1mlJb2n2
	 bm6y6bhIFvGE2dPjekpF2/atLgXlJncAzJXSNCQVz2WcvtCLnjas79xvDzheGtbyv7y9G
	 pANHpG94ajnXlT7/O+zLPiyCOxxyHtDtxNLvp0m6vqBJG46ZlPDG+1penQSG8IT8wQn5Y
	 G3vjYFVyDCJs7UNph5s578W6s1impaBYrCuds6Bmf+yGib7XqLOiIhHwQyah63/Rf9c4Y
	 i4BOLrXrRIPiDOiXXfz3/LtMgJfcNgZ+QeIhw7w/LkAakfARUxN9pGbM3cQXSPOL39g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZL6oXNjy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC4F5606A322;
	Wed, 16 Dec 2026 08:23:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZL6oXNjy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6696A1F01562;
	Wed, 16 Dec 2026 08:23:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797409395;
	bh=jqkx1u32OJ54m1w5TXSxdX6/fcZVJotsbRNBoscgpM0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZL6oXNjy7izPC4vn/tkB+bjokUgdYkxJawZLx5kahpwn+nktF/CdOq4NY9a4KFaao
	 CbusEw+Wy6NyxpqenF3HVDpY6TSPFtu89g7HwMAtLPOzprIzBQsrrlvW54te0bNHYQ
	 hSbq1n1juo2/FauUOZcsfHi84nH3sIcFtyGxJQ0IzNpAQ3oneeQd+q053hlOLmMvEe
	 j7S5yaPfbluPNgdDWlVF2/DUydXYeKEhAe9z7iwq7aclHqEAvxLQbE6tvhMSa0HRgt
	 1dENB29HhCJ22hriKQDPfLRETXCA8a+3lcwG9/LgDogtnO2wkBzPP8CzBUtPa0iI9i
	 vGmHU08zXqGvg==
Message-ID: <sashiko-outbox-272489@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 14/25] ASoC: qcom: audioreach: add speaker protection
 calibration trigger infrastructure
Reply-To: sashiko-reviews@lists.linux.dev
To: "Srinivas Kandagatla" <srinivas.kandagatla@oss.qualcomm.com>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216080323.19893-15-srinivas.kandagatla@oss.qualcomm.com>
References: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
 <20261216080323.19893-15-srinivas.kandagatla@oss.qualcomm.com>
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
Date: Wed, 16 Dec 2026 08:23:15 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Medium] ASoC: qcom: audioreach: races across sp_operation_mode,
  armed, and watchdog
- [Medium] ASoC: qcom: audioreach: watchdog expiry preserves stale
  calibration state
- [Medium] ASoC: qcom: audioreach: watchdog race in
  audioreach_trigger_sp_calibration()
- [Medium] ASoC: qcom: TOCTOU race between sampling sp_operation_mode
  and arming SP_VI
- [Low] ASoC: qcom: audioreach: early -EINVAL returns skip unwind_cal
  rollback
- [Low] ASoC: qcom: audioreach: VI calibration event never unregistered
  on re-prepare
- [Low] ASoC: qcom: q6apm_audio_remove() does not drain SP calibration
  state on card unbind
--

commit b8fbe56cdb0afc4cf70571049bd3d94a40a8e5ac
Author: Ravi Hothi <ravi.hothi@oss.qualcomm.com>

ASoC: qcom: audioreach: add speaker protection calibration trigger infrastr=
ucture

This commit introduces sp_operation_mode as an internal speaker protection
mode defaulted to Normal, along with a cmpxchg-based calibration trigger and
a 60-second watchdog that returns the mode to Normal if a run does not
complete.

> diff --git a/sound/soc/qcom/qdsp6/audioreach.c b/sound/soc/qcom/qdsp6/aud=
ioreach.c
> index c132610a8391a..42efa9a229e9f 100644
> --- a/sound/soc/qcom/qdsp6/audioreach.c
> +++ b/sound/soc/qcom/qdsp6/audioreach.c

[ ... ]

> @@ -1466,6 +1469,103 @@ static int audioreach_gain_set(struct q6apm_graph=
 *graph,

[ ... ]

> +static bool audioreach_sp_close_vi_run(struct device *dev)
> +{
> +	unsigned int i;
> +
> +	guard(mutex)(&sp_vi_r0_lock);
> +
> +	if (!sp_vi_r0.armed)
> +		return false;
> +
> +	sp_vi_r0.armed =3D false;
> +	sp_vi_r0.state =3D SP_VI_CALI_ABORTED;

[ ... ]

> +static void audioreach_sp_cal_watchdog_fn(struct work_struct *work)
> +{
> +	if (cmpxchg(&sp_operation_mode, PARAM_ID_SP_VI_OP_MODE_CALIBRATION,
> +		    PARAM_ID_SP_VI_OP_MODE_NORMAL) !=3D
> +	    PARAM_ID_SP_VI_OP_MODE_CALIBRATION)
> +		return;
> +
> +	audioreach_sp_close_vi_run(NULL);
> +	pr_info("audioreach: SP calibration watchdog fired, back to Normal\n");
> +}

[Severity: Medium]
Does watchdog expiry leave sp_vi_r0.state and sp_vi_r0.last_state[] showing
the previous run's success when no VI graph was prepared?

audioreach_trigger_sp_calibration() switches sp_operation_mode to
Calibration without setting sp_vi_r0.armed or clearing sp_vi_r0.last_state[=
],
which only happens later in audioreach_arm_vi_calibration().  If the 60 s
watchdog fires first, audioreach_sp_close_vi_run() returns early because
sp_vi_r0.armed is still false, so userspace reading the calibration state
after the mode returns to Normal cannot tell the timed-out attempt from the
earlier successful run.

> +/* Finish before writing the mode so a trigger racing in cannot be clobb=
ered */
> +static void audioreach_sp_finish_calibration(void)
> +{
> +	cancel_delayed_work_sync(&sp_cal_watchdog);
> +	WRITE_ONCE(sp_operation_mode, PARAM_ID_SP_VI_OP_MODE_NORMAL);
> +}

[Severity: Medium]
Can a finishing calibration run or expiring watchdog clobber a newly
triggered run because sp_operation_mode, sp_vi_r0.armed, and
sp_cal_watchdog are not serialized together?

audioreach_vi_calibration_event() drops sp_vi_r0_lock before calling
audioreach_sp_finish_calibration(), and the error unwind paths in
audioreach_speaker_protection_vi() and audioreach_set_media_format() call
it after sleeping GPR commands without verifying run ownership:

CPU0                              CPU1
audioreach_vi_calibration_event()
  unlock(&sp_vi_r0_lock)
                                  audioreach_sp_cal_watchdog_fn()
                                    cmpxchg -> NORMAL
                                  audioreach_trigger_sp_calibration()
                                    cmpxchg -> CALIBRATION
                                    schedule_delayed_work(...)
  audioreach_sp_finish_calibration()
    cancel_delayed_work_sync(...)  <-- cancels Run 2's watchdog
    WRITE_ONCE(..., NORMAL)        <-- clobbers Run 2's mode

Similarly, audioreach_sp_cal_watchdog_fn() resets sp_operation_mode to
Normal before acquiring sp_vi_r0_lock in audioreach_sp_close_vi_run().
If a new run triggers and arms sp_vi_r0.armed in that gap, the expiring
watchdog clears sp_vi_r0.armed and marks the new run aborted while
sp_operation_mode stays Calibration, causing its DSP events to be dropped.

Tracking a run generation counter alongside sp_operation_mode under
sp_vi_r0_lock would let finish, unwind, and watchdog paths ignore stale
runs.

[ ... ]

> +int audioreach_trigger_sp_calibration(void)
> +{
> +	if (cmpxchg(&sp_operation_mode, PARAM_ID_SP_VI_OP_MODE_NORMAL,
> +		    PARAM_ID_SP_VI_OP_MODE_CALIBRATION) !=3D
> +	    PARAM_ID_SP_VI_OP_MODE_NORMAL)
> +		return -EBUSY;
> +
> +	schedule_delayed_work(&sp_cal_watchdog,
> +			      SP_CAL_WATCHDOG_SECS * HZ);
> +	return 0;
> +}

[Severity: Medium]
Could publishing Calibration before calling schedule_delayed_work() leave
an orphaned watchdog that aborts a later calibration run early?

If a fast rollback or completion runs audioreach_sp_finish_calibration()
between cmpxchg() and schedule_delayed_work(), cancel_delayed_work_sync()
finds nothing pending and resets the mode to Normal before the work is
queued:

CPU0                        CPU1
audioreach_trigger_sp_...()
  cmpxchg -> CALIBRATION
                            audioreach_sp_finish_calibration()
                              cancel_delayed_work_sync() (no-op)
                              WRITE_ONCE(..., NORMAL)
  schedule_delayed_work(...) <-- queues orphaned timer
                            audioreach_trigger_sp_calibration()
                              cmpxchg -> CALIBRATION
                              schedule_delayed_work(...) <-- stale deadline

Because schedule_delayed_work() does not reschedule an already-pending
timer, a second trigger within 60 s inherits the stale deadline and gets
aborted prematurely when the orphaned watchdog fires.  Serializing the
trigger with finish and using mod_delayed_work() would prevent this.

[ ... ]

> @@ -1650,11 +1764,13 @@ static int audioreach_speaker_protection_vi(struc=
t q6apm_graph *graph,
>  		return -EINVAL;
>  	}

[Severity: Low]
Should the early -EINVAL returns for invalid channel counts jump to
unwind_cal?

Both the num_channels > MAX_SP_VI_SPEAKERS and !num_speakers checks return
directly before unwind_cal, leaving sp_operation_mode stuck in Calibration
until the 60 s watchdog expires so subsequent prepares during that window
program the DSP in Calibration mode.

> -	audioreach_arm_vi_calibration();
> +	if (mode =3D=3D PARAM_ID_SP_VI_OP_MODE_CALIBRATION) {
> +		audioreach_arm_vi_calibration();
> =20
> -	rc =3D audioreach_register_events(graph, module);
> -	if (rc)
> -		return rc;
> +		rc =3D audioreach_register_events(graph, module);
> +		if (rc)
> +			goto unwind_cal;
> +	}

[Severity: Low]
Does EVENT_ID_VI_PER_SPKR_CALIBRATION stay registered on the DSP when an
open graph is re-prepared in Normal mode?

q6apm_lpass_dai_prepare() stops and reuses an already-open playback graph
on re-prepare (for example after an XRUN), and its error path does not
close capture graphs.  Without an is_register =3D 0 unregister path in
Normal mode or on unwind_cal, the DSP can keep sending spurious
calibration event messages until the stream is closed.

[ ... ]

> diff --git a/sound/soc/qcom/qdsp6/q6apm.c b/sound/soc/qcom/qdsp6/q6apm.c
> index c410e2f6e6a3f..352ebffdbd3e1 100644
> --- a/sound/soc/qcom/qdsp6/q6apm.c
> +++ b/sound/soc/qcom/qdsp6/q6apm.c
> @@ -453,6 +453,9 @@ int q6apm_graph_media_format_pcm(struct q6apm_graph *=
graph, struct audioreach_mo
>  	struct audioreach_module *module;
>  	int ret;
> =20
> +	/* Sample once so SP and SP_VI both program the same mode on this prepa=
re */
> +	cfg->sp_op_mode =3D audioreach_get_sp_operation_mode();

[Severity: Medium]
Can the watchdog expire between sampling cfg->sp_op_mode here and arming
the VI module in audioreach_speaker_protection_vi()?

q6apm_graph_media_format_pcm() issues sleeping GPR commands for earlier
modules before reaching MODULE_ID_SPEAKER_PROTECTION_VI:

CPU0                            CPU1 (kworker)
q6apm_graph_media_format_pcm()
  cfg->sp_op_mode =3D CALIBRATION
  audioreach_set_media_format()
    ... (sleeping GPR RPCs)
                                audioreach_sp_cal_watchdog_fn()
                                  cmpxchg -> NORMAL
                                  audioreach_sp_close_vi_run() (not armed)
  audioreach_speaker_protection_vi()
    audioreach_arm_vi_calibration() <-- armed while mode is NORMAL
    program DSP in CALIBRATION      <-- no watchdog running

The DSP then runs in Calibration mode without a watchdog while the host
reports Normal, so a newly triggered calibration run can collide with it
and get clobbered when the stale run finishes or unwinds.

[ ... ]

> @@ -953,6 +956,11 @@ static void apm_remove(gpr_device_t *gdev)
>  	g_apm =3D NULL;
>  	of_platform_depopulate(&gdev->dev);
>  	snd_soc_unregister_component(&gdev->dev);
> +	/*
> +	 * Unregister first so no kcontrol put can race in and re-schedule
> +	 * the file-static sp_cal_watchdog after we cancel it here.
> +	 */
> +	audioreach_sp_shutdown();
>  }

[Severity: Low]
Should q6apm_audio_remove() also call audioreach_sp_shutdown()?

If the ASoC card unbinds and rebinds within 60 s of an unconsumed
calibration trigger while the GPR device stays probed, apm_remove() never
runs.  The rebound card then inherits Calibration mode, causing the first
normal playback to run calibration and trigger writes to fail with -EBUSY
until the watchdog expires.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216080323.1989=
3-1-srinivas.kandagatla@oss.qualcomm.com?part=3D14
