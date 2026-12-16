Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797409388;
	b=CA47US2ORTnroEjjwDTyvj0Ur6x2zPj96QlgDtZUnjv1uJxBQ3vs0Vfo19gTuwi9tPA3
	 OsnLKNTiffDpwUTsDykVFqOuJOlFfZRP/7ZoIwklnqfaJwkBUikbXMnu5xIYcfhy0FSfn
	 bclIks2A9JA2Yfyps5jy1wphVXnebig6JwSHX7yEUyBrmBvSv4+rNFhYOtI3U7pS73wTc
	 BuSsjp4ZUUc6YLReUkAr66gIITfK3puzPhwoFP0GM2iu59TgRlAGOs1CxfYC103PEYTHC
	 PwIJy3Xa8rk9ppbiUe2FKgSidB+t1uNRDk7ohL3p0RlcxS5f/fUb9e6yLj+OzCUxisA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797409388;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ZrswCvMpPHbc9/P9A9nHZRI0QPdoEGXbTCFKaCyKUbw=;
	b=K8XNC3nTQjE84EJlCq14X9OQEq9wrK0Q1AIV+zwsS/E6KSeZoVXBrzZEetzzprAdamh9
	 tdyUHeJNFIVKihy3ra8poIj1TW/J8XZV5qiWWaoiX82I+5oDS7gN166JjOh457v9ebk9I
	 aSukgLUwT1rYpTSZXoQ57WGjHh96k4VRKIRtnzNnU53ON1+GHs62snuckZsH8Z+/QAVO7
	 HfYy+UVMZY2jElgGc7rGcFTHhZUdodqGYRYW3+Rqheeowm4jyUCOJU7wGZobeiAdr4Rey
	 v79Mp4c7gNBIP+Ogzj+3ueOgCy3jTh+WbidRI/TdRmYGc8oHhZGtLAjoy5iQlhypt0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P8nFzORH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D870606A31F;
	Wed, 16 Dec 2026 08:23:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P8nFzORH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA0BB1F00936;
	Wed, 16 Dec 2026 08:23:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797409388;
	bh=ZrswCvMpPHbc9/P9A9nHZRI0QPdoEGXbTCFKaCyKUbw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=P8nFzORHm8dg3ZclBE5VU6e5M0nF3xw6BXQMoLQYWJaPXUEk+hAt6Aw1EJbVE5J2h
	 Nyfuqr0FUl8jy3/frx3+qLLsZA3W2jVyE6+Svv5xXfFMLTfuQX8HjNLip1C32UsaSn
	 TyTyqeef7RTPIlZeENsGryheHQ9KOragvQGif1ByzNJIv8P32khNCPLJNWZRUsAy7f
	 nWYxZerC7HBoiGNYcVnFHVbo5bc14uYFc9dPkyCH2Vye5PNLvf6EeHJE22i/X02O/4
	 3+ZeQJC6xbyLQq6nazkRWk3JB0QhWMYBFGokG19qqYJAxDYaXlvrXfLbd6bN9lBTgJ
	 FnHiUHc20WreQ==
Message-ID: <sashiko-outbox-272487@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 15/25] ASoC: qcom: audioreach: send cached R0/T0 to
 the VI module in normal mode
Reply-To: sashiko-reviews@lists.linux.dev
To: "Srinivas Kandagatla" <srinivas.kandagatla@oss.qualcomm.com>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216080323.19893-16-srinivas.kandagatla@oss.qualcomm.com>
References: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
 <20261216080323.19893-16-srinivas.kandagatla@oss.qualcomm.com>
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
Date: Wed, 16 Dec 2026 08:23:07 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Medium] ASoC: qcom: audioreach: VI speaker count checked after
  partial DSP config
- [Medium] ASoC: qcom: audioreach: finish calibration race clobbers new
  trigger
- [Medium] ASoC: qcom: audioreach: TOCTOU race between sp_operation_mode
  and watchdog
- [Low] ASoC: qcom: audioreach: truncated and misformatted out-of-range
  R0 logs
- [Low] ASoC: qcom: audioreach: mixes scoped_guard() and goto unwind in
  VI config
- [Low] ASoC: qcom: audioreach: unratelimited logging on PCM prepare and
  R0T0 put
- [Low] ASoC: qcom: audioreach: T0 log formatting drops minus sign in
  (-1, 0) degC
--

commit 900666823d930417fc37652784b1cffff518ba6c
Author: Ravi Hothi <ravi.hothi@oss.qualcomm.com>

ASoC: qcom: audioreach: send cached R0/T0 to the VI module in normal mode

This commit caches speaker protection R0/T0 calibration values, validates
userspace updates, and sends them to the VI module via
PARAM_ID_SP_TH_VI_R0T0_CFG when configuring normal mode.

> diff --git a/sound/soc/qcom/qdsp6/audioreach.c b/sound/soc/qcom/qdsp6/aud=
ioreach.c
> index 42efa9a229e9f..bce31501cb4b0 100644
> --- a/sound/soc/qcom/qdsp6/audioreach.c
> +++ b/sound/soc/qcom/qdsp6/audioreach.c

[ ... ]

> @@ -1607,6 +1625,86 @@ static int sp_vi_q24_to_int_frac(s32 val, int *fra=
c)
>  	return val >> 24;
>  }
> =20
> +#define SP_VI_R0_MIN_Q24	(1 << 22)		/* 0.25 ohm */
> +#define SP_VI_R0_MAX_Q24	(64 << 24)		/* 64 ohms */
> +
> +#define SP_VI_T0_MIN_Q6		(-30 * 64)
> +#define SP_VI_T0_MAX_Q6		(80 * 64)

[ ... ]

> +int audioreach_set_sp_vi_r0t0(struct device *dev, const long *vals, unsi=
gned int count)
> +{

[ ... ]

> +	for (i =3D 0; i < num_ch; i++) {
> +		long r0 =3D vals[2 * i];
> +		long t0 =3D vals[2 * i + 1];
> +		int r0_int, r0_frac;
> +
> +		if (r0 < SP_VI_R0_MIN_Q24 || r0 > SP_VI_R0_MAX_Q24) {
> +			r0_int =3D sp_vi_q24_to_int_frac(r0, &r0_frac);
> +			dev_err(dev, "Channel %u R0 %d.%03d ohms (Q24 %ld) out of range\n",
> +				i, r0_int, r0_frac, r0);
> +			return -ERANGE;
> +		}

[Severity: Low]
Can this truncate and misformat out-of-range R0 values in the error log?

r0 is a 64-bit long passed from userspace, but sp_vi_q24_to_int_frac()
takes an s32, so values outside the s32 range are silently truncated (for
example, 0x100000000L logs as 0.000 ohms).  For negative Q24 values,
sp_vi_q24_to_int_frac() also combines an arithmetic right shift (val >> 24)
with an unsigned low-24-bit remainder (val & 0xffffff), so -(1 << 23)
(-0.5 ohms) logs as -1.500 ohms.

[ ... ]

> +	for (i =3D 0; i < num_ch; i++) {
> +		int r0_int, r0_frac;
> +
> +		r0_int =3D sp_vi_q24_to_int_frac(new.r0_cali_q24[i], &r0_frac);
> +		dev_info(dev, "SP channel %u: R0 %d.%03d ohms (Q24 %d), T0 %d.%03d deg=
C (Q6 %d)\n",
> +			 i, r0_int, r0_frac, new.r0_cali_q24[i],
> +			 new.t0_cali_q6[i] / 64,
> +			 abs((new.t0_cali_q6[i] % 64) * 1000 / 64),
> +			 new.t0_cali_q6[i]);
> +	}

[Severity: Low]
Does this drop the minus sign for negative temperatures between -1 and
0 degC?

SP_VI_T0_MIN_Q6 allows negative values down to -30 degC, so Q6 values in
[-63, -1] are valid, but t0 / 64 truncates to 0 in C (for example, -32
for -0.500 degC logs as 0.500 degC).  The same formatting is used in
audioreach_speaker_protection_vi(), where the raw Q6 value is not printed.

[Severity: Low]
Can userspace flood the kernel log through these unratelimited dev_err()
and dev_info() calls?

Invalid R0/T0 kcontrol writes trigger dev_err() on every ioctl, valid
writes emit up to four dev_info() lines, and every normal-mode PCM prepare
in audioreach_speaker_protection_vi() emits up to five dev_info() lines.
Using dev_dbg() or ratelimited logging would avoid spamming dmesg during
routine playback or repeated control writes.

> @@ -1675,6 +1773,14 @@ void audioreach_vi_calibration_event(struct device=
 *dev,
>  				 i, r0_int, r0_frac, sp_vi_r0.r0_cali_q24[i]);
>  		}
> =20
> +		/* Only a run where every speaker succeeded gives a usable R0/T0 set */
> +		if (success) {
> +			guard(mutex)(&sp_vi_r0t0_cfg_lock);
> +			sp_vi_r0t0_cfg.num_ch =3D num_ch;
> +			for (i =3D 0; i < num_ch; i++)
> +				sp_vi_r0t0_cfg.r0_cali_q24[i] =3D cali->cali_param[i].r0_cali_q24;
> +		}
> +
>  		dev_info(dev, "VI calibration complete: %s\n", success ? "success" : "=
failed");
>  		finish =3D true;
>  	}

[Severity: Medium]
Can audioreach_sp_finish_calibration() clobber a newly triggered
calibration run if the watchdog expires just before it runs?

CPU0                    CPU1                      CPU2
audioreach_vi_calibration_event()
  finish =3D true;
  /* drop sp_vi_r0_lock */
                        sp_cal_watchdog_fn()
                          cmpxchg(cal -> normal)
                                                  trigger_sp_calibration()
                                                    cmpxchg(normal -> cal)
                                                    schedule_delayed_work()
sp_finish_calibration()
  cancel_delayed_work_sync()  <-- cancels CPU2's watchdog
  WRITE_ONCE(..., normal)     <-- clobbers CPU2's calibration mode

When run 1 finishes concurrently with the 60 s watchdog in
audioreach_sp_cal_watchdog_fn(), the watchdog flips sp_operation_mode to
normal and lets audioreach_trigger_sp_calibration() start run 2.  Run 1's
audioreach_sp_finish_calibration() then cancels run 2's watchdog and
unconditionally resets sp_operation_mode back to normal, so run 2 silently
runs in normal mode.

> @@ -1835,6 +1941,76 @@ static int audioreach_speaker_protection_vi(struct=
 q6apm_graph *graph,
>  	if (rc)
>  		goto unwind_cal;
> =20

[Severity: Medium]
Can a stale sp_operation_mode snapshot from q6apm_graph_media_format_pcm()
arm calibration after the watchdog has already expired?

CPU0                    CPU1                      CPU2
q6apm_graph_media_format_pcm()
  cfg->sp_op_mode =3D cal
  /* blocks in earlier GPR IPCs */
                        sp_cal_watchdog_fn()
                          cmpxchg(cal -> normal)
                          sp_close_vi_run(NULL)
                            /* armed =3D=3D false */
speaker_protection_vi()
  arm_vi_calibration()  <-- armed =3D true while mode is normal
  /* programs DSP in cal with no watchdog */
                                                  trigger_sp_calibration()
                                                    cmpxchg(normal -> cal)
                                                    schedule_delayed_work()
/* stale run finishes or unwinds */
sp_finish_calibration()  <-- cancels CPU2's watchdog, resets mode

Because q6apm_graph_media_format_pcm() reads sp_operation_mode locklessly
before blocking in earlier module IPCs, audioreach_arm_vi_calibration()
can arm a stale run after the watchdog has already reset sp_operation_mode
to normal.  A subsequent audioreach_trigger_sp_calibration() then succeeds
concurrently, and when the stale run finishes or unwinds it cancels the
new run's watchdog, resets sp_operation_mode to normal, and can commit
stale R0 values into sp_vi_r0t0_cfg.

> +	if (mode =3D=3D PARAM_ID_SP_VI_OP_MODE_NORMAL) {
> +		struct apm_module_sp_th_vi_r0t0_cfg *r0t0_cfg;
> +		struct sp_vi_r0t0_cfg snapshot;
> +		int r0t0_sz;
> +
> +		/*
> +		 * Snapshot under the lock so the SET_CFG build + q6apm_send_cmd_sync()
> +		 * below run without it held. The response arrives on the single-
> +		 * threaded qcom_apr_rx workqueue, and the VI event handler running
> +		 * on that same wq takes sp_vi_r0t0_cfg_lock -- holding it across
> +		 * the send would deadlock.
> +		 */
> +		scoped_guard(mutex, &sp_vi_r0t0_cfg_lock)
> +			snapshot =3D sp_vi_r0t0_cfg;
> +
> +		if (!snapshot.num_ch)
> +			return 0;
> +
> +		if (snapshot.num_ch !=3D num_speakers) {
> +			dev_err(graph->dev,
> +				"SP R0T0 is for %u speakers, graph has %u\n",
> +				snapshot.num_ch, num_speakers);
> +			return -EINVAL;
> +		}

[Severity: Low]
This isn't a bug, but audioreach_speaker_protection_vi() mixes
scoped_guard() with goto unwind_cal error handling in the same function.
Using explicit mutex_lock()/mutex_unlock() here or moving the normal-mode
R0/T0 block into a helper avoids mixing the two styles.

[Severity: Medium]
Does this check snapshot.num_ch too late, after already configuring the
VI module on the DSP?

The earlier q6apm_send_cmd_sync() in audioreach_speaker_protection_vi()
has already programmed PARAM_ID_SP_VI_OP_MODE_CFG,
PARAM_ID_SP_VI_CHANNEL_MAP_CFG, and PARAM_ID_SP_VI_EX_MODE_CFG before
snapshot.num_ch !=3D num_speakers returns -EINVAL.  Because
q6apm_lpass_dai_prepare() only closes playback graphs on media-format
errors, the VI capture graph stays open on the DSP with those three
parameters programmed, contradicting the commit message's claim that
mismatched graphs are refused instead of being partly configured.
Snapshotting and validating sp_vi_r0t0_cfg.num_ch before sending the first
APM_CMD_SET_CFG avoids partially configuring the DSP.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216080323.1989=
3-1-srinivas.kandagatla@oss.qualcomm.com?part=3D15
