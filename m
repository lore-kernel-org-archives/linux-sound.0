Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797409736;
	b=Jo7Ea0hnO6qUpRMnt+xuW1OPlq172W53TqYGpIlfWgiQKY+QhPWBarFrw1FvgVooKeYl
	 yPDVAj2H4M9ZQyO9uPHoteQr1YtxA4GP5Q/1qaFqC411MS/SAWY0wEKBTYLmSC/9bDLcF
	 BcHjYfKy9uXIRm4bDKSNipiFJLO1zU2GwO0JY83TWJBuuc2X6Ao/IVmdp5VIqRGHNTkAV
	 Xpuiys5r1/88JezauJdpOT6Pfj3f4KPz787fFaUWw+scEcJDw+FGU00Zs+zgLhhAm4XR+
	 jfYY4YfbnqRMU1aMO7JyUjN3hw0Ib/6KV+CkQV/wq4Scw1K1Yed8zu+M3X/IEm5vVxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797409736;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=TQhNh5zBVNWBJJj0Q+hqSt45GT04xZeuoZOuC4qKWnk=;
	b=sl6KRi/HZxB61niwJ4EXs63GfTPDKPf5NNVXMbKaLvab/9LohvxOdhvcZbXLi3Odx9PL
	 7CScOVe1HgcZl7sjE+7hhNVvfqiBKcl8YS/DF2z7eGkaVjCIxnIv7JGOwfZ14pTwwJyHd
	 yUTVIcWMNkkQUBejbbzrud75XaYmyPg2wrqGp4E27ObUs+xojlnMzX8pc+zkSWmMQtk6x
	 Ew3w1WJVtjmRbUM2nPg2phKEH7w2/1kE5fmIfOxMAggrA1j6TFCFPXaDJyV+8OfiJaBm1
	 SuyMLYZcmsafNchB3iYb0SWhzKrWCPbZmd1/l0gwVQmRfjlmidWW/JSTuuwDPelpWlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NmNouKz9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EE92606A31F;
	Wed, 16 Dec 2026 08:28:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NmNouKz9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8814C1F00936;
	Wed, 16 Dec 2026 08:28:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797409735;
	bh=TQhNh5zBVNWBJJj0Q+hqSt45GT04xZeuoZOuC4qKWnk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NmNouKz9ewLFWZJv+T38kM5mKUlgkOGqP1vVu1RE4kmeStr2ITZV0wP6vV+H+c7Dy
	 4ZgleLIjJifhMD9iS9LM/foszuTtRSZ9Tz/ChoOM//E6eelOvLXwy7QOu1TMesnxhW
	 hbI7EtE8RI7mhVX7MdYSoRS7B1drAFqONILau6sUhxmZlOZSnhDEVgp7aZKqPQ+17I
	 HV7b50TGosY2YOSnxUjaUmovW8E0Jq3ros0zwkw40Bs3572dzFTJcK0+fr7EPp0nzZ
	 09k/iJOChGGXieqCoft/0YA7Q8GQwVgbF9q1Zbu8Yg9VxlrM03s3QMWtMw2NAoOwwc
	 Mj8OyFz3NfHsw==
Message-ID: <sashiko-outbox-272508@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 19/25] ASoC: qcom: audioreach: add live speaker
 temperature (T0) readback
Reply-To: sashiko-reviews@lists.linux.dev
To: "Srinivas Kandagatla" <srinivas.kandagatla@oss.qualcomm.com>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216080323.19893-20-srinivas.kandagatla@oss.qualcomm.com>
References: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
 <20261216080323.19893-20-srinivas.kandagatla@oss.qualcomm.com>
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
Date: Wed, 16 Dec 2026 08:28:55 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] ASoC: qcom: audioreach: calibration caches 0 degC or
  out-of-range T0
- [High] ASoC: qcom: audioreach: thermal read in calibration callback
  can deadlock
- [Medium] ASoC: qcom: audioreach: T0 sampled in calibration event while
  PA is on
- [Medium] ASoC: qcom: audioreach: failed or NULL T0 read clobbers
  cached T0 with 0
- [Low] ASoC: qcom: audioreach: T0 control overloads valid 0 degC as
  sentinel
- [Low] ASoC: qcom: audioreach: unchecked T0 range and s16 cast on
  calibration
--

commit 30fae0baa36cf6a6d3e6336d1be1c9c198cc9ea6
Author: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>

ASoC: qcom: audioreach: add live speaker temperature (T0) readback

This commit lets machine drivers register per-speaker thermal zones in VI
channel order, exposes their temperatures in Q6 format via a read-only
"Speaker Protection T0" mixer control, and records T0 alongside R0 when VI
calibration completes.

> diff --git a/sound/soc/qcom/qdsp6/audioreach.c b/sound/soc/qcom/qdsp6/aud=
ioreach.c
> index ce6e807079afd..cd572406f63e8 100644
> --- a/sound/soc/qcom/qdsp6/audioreach.c
> +++ b/sound/soc/qcom/qdsp6/audioreach.c

[ ... ]

> +/* Read each speaker's T0 in Q6 (degC * 64), 0 if its zone cannot be rea=
d */
> +int audioreach_get_sp_vi_t0(long *vals, unsigned int count)
> +{
> +	unsigned int i, n;
> +
> +	guard(mutex)(&sp_speaker_map_lock);
> +
> +	n =3D min(count, sp_speaker_map.num);
> +	for (i =3D 0; i < n; i++) {
> +		int mdeg;
> +
> +		if (sp_speaker_map.tz[i] &&
> +		    !thermal_zone_get_temp(sp_speaker_map.tz[i], &mdeg))
> +			vals[i] =3D div_s64((s64)mdeg * 64, 1000);
> +		else
> +			vals[i] =3D 0;
> +	}
> +	for (; i < count; i++)
> +		vals[i] =3D 0;
> +
> +	return n;
> +}

[Severity: Medium]
Can audioreach_get_sp_vi_t0() cause audioreach_vi_calibration_event() to
clobber a previously stored T0 with 0 when a thermal zone slot is NULL or
unreadable?

Because audioreach_get_sp_vi_t0() writes 0 into vals[i] on NULL slots or
thermal_zone_get_temp() errors while still returning n, the caller's
"if (i < n)" check cannot tell a missing or failed read from a valid 0 degC
reading.  On a sparse speaker map or when WSA884x returns -EAGAIN (-ENODATA
from thermal_zone_get_temp()), this overwrites whatever T0 userspace last
wrote with 0 degC, contradicting the comment in
audioreach_vi_calibration_event().

[ ... ]

>  		if (success) {
> +			int n =3D audioreach_get_sp_vi_t0(t0_live, num_ch);

[Severity: High]
Can calling audioreach_get_sp_vi_t0() synchronously from
audioreach_vi_calibration_event() deadlock the single-threaded qcom_apr_rx
workqueue?

qcom_apr_rx                       userspace (T0 kcontrol read)
-----------                       ----------------------------
                                  audioreach_get_sp_vi_t0()
                                    lock(&sp_speaker_map_lock)
                                    thermal_zone_get_temp()
                                      wsa884x_get_temp()
                                        pm_runtime_resume_and_get()
                                          ...
                                          q6prm_send_cmd_sync()
                                            wait_event_timeout(&prm->wait)
graph_callback()
  audioreach_vi_calibration_event()
    audioreach_get_sp_vi_t0()
      lock(&sp_speaker_map_lock)  <-- blocks waiting for userspace

 *** DEADLOCK ***

When wsa884x->pa_on is false, wsa884x_get_temp() resumes the SoundWire
master and WSA macro, which prepares q6prmcc clocks via
q6prm_send_cmd_sync() and waits up to 5 seconds for prm_callback() on
qcom_apr_rx.  The same stall occurs as a self-deadlock on qcom_apr_rx if any
registered speaker slot has pa_on false when the calibration event runs,
blocking GPR RX traffic and causing PCM XRUNs.

[Severity: Medium]
Will audioreach_get_sp_vi_t0() ever read a live die temperature from
WSA884x when called from the calibration completion callback?

During active calibration playback, wsa884x_spkr_event() has already set
wsa884x->pa_on =3D true, and wsa884x_get_temp() cannot sample its temperatu=
re
ADC while the PA is on: it returns -EAGAIN if uncached on cold boot, or an
arbitrarily stale reading from the last PA-off access.  Priming speaker T0
in process context before DAPM powers on the speaker PA would capture a
current die temperature.

>  			guard(mutex)(&sp_vi_r0t0_cfg_lock);
>  			sp_vi_r0t0_cfg.num_ch =3D num_ch;
> -			for (i =3D 0; i < num_ch; i++)
> +			for (i =3D 0; i < num_ch; i++) {
>  				sp_vi_r0t0_cfg.r0_cali_q24[i] =3D cali->cali_param[i].r0_cali_q24;
> +				if (i < n)
> +					sp_vi_r0t0_cfg.t0_cali_q6[i] =3D (s16)t0_live[i];
> +			}
>  		}

[Severity: High]
Can a successful calibration cache a fabricated 0 degC T0 in sp_vi_r0t0_cfg
and send it to the DSP?

On a cold boot with WSA884x, no prior PA-off read has populated
wsa884x->temperature, so wsa884x_tz_get_temp() returns THERMAL_TEMP_INVALID
(-ENODATA from thermal_zone_get_temp()), which audioreach_get_sp_vi_t0()
turns into 0 (0.000 degC).  For unmapped slots (i >=3D n), setting
sp_vi_r0t0_cfg.num_ch =3D num_ch likewise activates zero-initialized 0 degC
entries on first boot.  On subsequent Normal-mode playback,
audioreach_speaker_protection_vi() sends that 0 degC T0 with the ambient R0
in PARAM_ID_SP_TH_VI_R0T0_CFG, causing the DSP thermal estimator to
underestimate voice-coil temperature by ~25-40 degC and risking speaker
damage.

[Severity: Low]
Should t0_live[i] be validated against SP_VI_T0_MIN_Q6 and SP_VI_T0_MAX_Q6
before narrowing to s16 and caching it?

WSA884x accepts die temperatures up to WSA884X_HIGH_TEMP_THRESHOLD (150
degC, 9600 in Q6), which exceeds SP_VI_T0_MAX_Q6 (80 degC).  Caching an
out-of-range value sends it to the DSP and causes a later save/restore of
"Speaker Protection R0T0" via audioreach_set_sp_vi_r0t0() to fail with
-ERANGE, while extreme thermal readings silently wrap on the (s16) cast.

> diff --git a/sound/soc/qcom/qdsp6/topology.c b/sound/soc/qcom/qdsp6/topol=
ogy.c
> index 38f1bfd751a04..a5468d1c252f0 100644
> --- a/sound/soc/qcom/qdsp6/topology.c
> +++ b/sound/soc/qcom/qdsp6/topology.c
> @@ -1524,6 +1524,47 @@ static int audioreach_put_sp_r0t0(struct snd_kcont=
rol *kcontrol,
>  	return 1;
>  }
> =20
> +/* Live T0 per speaker in Q6 (degC * 64), 0 if it cannot be read */
> +static int audioreach_info_sp_t0(struct snd_kcontrol *kcontrol,
> +				 struct snd_ctl_elem_info *uinfo)
> +{
> +	uinfo->type =3D SNDRV_CTL_ELEM_TYPE_INTEGER;
> +	uinfo->count =3D MAX_SP_VI_SPEAKERS;
> +	uinfo->value.integer.min =3D S32_MIN;
> +	uinfo->value.integer.max =3D S32_MAX;
> +
> +	return 0;
> +}

[Severity: Low]
Does reporting 0 for missing or unreadable thermal zones in "Speaker
Protection T0" conflict with a valid 0.000 degC reading in the new
userspace ABI?

Because 0 in Q6 is 0.000 degC and lies inside SP_VI_T0_MIN_Q6 (-30 degC) to
SP_VI_T0_MAX_Q6 (80 degC), userspace cannot tell a genuine 0 degC reading
apart from an unused trailing slot, a sensor read failure, or a platform
without speaker protection (since q6apm_dai_component_probe() adds this
control unconditionally).  Using an out-of-physical-range sentinel such as
a value below absolute zero would avoid ABI ambiguity.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216080323.1989=
3-1-srinivas.kandagatla@oss.qualcomm.com?part=3D19
