Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798762918;
	b=ukkHjjrZ8CcGKe8ZZif6p0S+mZVse1SROWOhabFSLv5OF4sHCqpRr4dkeUyZzj64vEob
	 bc1Kgxys88YpvyrbCNxqzsXyWlEpVXKa2x8182ZLzGmpkwXROzEy8V6Eg3oHo4zsojJL8
	 CpeSN1Vw5CYzFutVuvgTjhfI0ojB201M+klAMrB4EhxxnmKPJ+WpbjoAvc9FhYaSQkD0P
	 Jp982Jfr48h1yQA9eCYxJNLEPutRWkUvVULm9+EvrByo4w8IXA3XUsN3GoGS00CDTcc6g
	 vl0ozNyQRzYyUX5rCkFDRoziSgRRjKe5X6S6rwNRX8b2Qj1eP5wrCQfKhyM4CM1DQUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798762918;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1XQeIAOvipq9XohFluSCmIpc2VT/mdCkivXSXU5DeS8=;
	b=TGfNqA3KD9o/7SPjqgA21XoUnermlh+yJxdvlohuX0+oFx4bLtjasGMBNNcC+zKrvz4f
	 s5CmEn7Xnt8eHzzU674tOre0BJPz6chNucJytY3sgyx198BvAkh8l+7YUYDMmIhLvECD9
	 JtKdrQSnSVL/LZdKdvcHENdO2NPe5TcurS3g3B8tZjqlgexoEGX1bZFpOmxI0FmCpHGGb
	 GMaQgHP04xubr9t2Km0dPYfWOFB5uWz/byI4lWhX9XlgKg77LkatkGkgC3jW+Rf4mP0hX
	 q7SVVpy4hOtkMmAv1EoMf9FUfauyUec6eClVFWQWxaexpmp3cvMyuzbjwBKItHMYdzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IWiMuWdy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54592606A31F
	for <linux-sound@vger.kernel.org>; Fri,  1 Jan 2027 00:21:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IWiMuWdy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9361A1F000C4;
	Fri,  1 Jan 2027 00:21:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798762917;
	bh=1XQeIAOvipq9XohFluSCmIpc2VT/mdCkivXSXU5DeS8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IWiMuWdyziyjrKyjuVqBU4xdA7djvzdSXPC1s/dFGlfBQhv7MKIZPcjtwVl6cNJ/3
	 fG0V5Tdi5aiG9ubn1NEAqIaDK+tVHWSSDAniXEKO68oFbnb0oT6IqF/It4XNfoQ4pi
	 L31W/yQ/SVh6QSxCGyOBp7In3knKBJ9HCjsgOPcQPpuntot2yVIWv+zDsMICp+9UQe
	 Rmbf5k9fSl5C0fO8XYHc8SDxlVorV2ZT2TmypcO/YX6jPOc5mXiUJ342q4cWiXFVKw
	 gK2YjQWHeLFfcKfK03xcyha0XnxgEPar2haZMPWO2ATvYTyXggRTL1v0TzSsuytQqt
	 4IwljPauEL8mg==
Message-ID: <sashiko-outbox-294364@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 5/6] ASoC: codecs: aw88166: remove async start
Reply-To: sashiko-reviews@lists.linux.dev
To: "Aaron Kling" <webgeek1234@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261231-aw88166-cleanup-v2-5-b968f5d8a411@gmail.com>
References: <20261231-aw88166-cleanup-v2-0-b968f5d8a411@gmail.com>
 <20261231-aw88166-cleanup-v2-5-b968f5d8a411@gmail.com>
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
Date: Fri, 01 Jan 2027 00:21:57 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] ASoC: aw88166: synchronous PLL check in PRE_PMU before trigger
  starts BCLK
- [Medium] ASoC: aw88166: removing aw88166_codec_remove() leaks
  aw88166->aw_cfg
- [Medium] ASoC: aw88166: aw88166_start_pa() overwrites ret and leaves
  PWDN clear
- [Medium] ASoC: aw88166: unlocked DAI config updates race with
  aw88166_profile_set()
- [Low] ASoC: aw88166: missing Fixes trailer for async start bug fix
- [Low] ASoC: aw88166: unused macro AW88166_START_WORK_DELAY_MS left in
  aw88166.h
--

commit 501d6308aaf3e3457486339a356685ded1cc2bfd
Author: Aaron Kling <webgeek1234@gmail.com>

> ASoC: codecs: aw88166: remove async start
>
> Codec drivers are not supposed to do anything like this. The result was
> that the first second or so of playback was essentially inaudible, and
> very short alert sounds could be missed entirely. Let's not do this.
>
> This was tested on an AYN Thor. With the async start, playing a video
> would result in the audio not starting until a couple seconds into
> playback. With this change, the audio and video start simultaneously.
>
> Based-on: https://lore.kernel.org/linux-sound/20260529200550.529719-6-val=
@packett.cool/
> Based-on-patch-by: Val Packett <val@packett.cool>
> Signed-off-by: Aaron Kling <webgeek1234@gmail.com>

[Severity: Low]
This fixes a playback startup bug introduced with the driver.  Should this
include:

  Fixes: 94e412c28e61 ("ASoC: codecs: Add aw88166 amplifier driver")

> diff --git a/sound/soc/codecs/aw88166.c b/sound/soc/codecs/aw88166.c
> index 60916040fa3ca..520ad4194b43e 100644
> --- a/sound/soc/codecs/aw88166.c
> +++ b/sound/soc/codecs/aw88166.c

[ ... ]

> @@ -1153,16 +1152,7 @@ static void aw88166_start_pa(struct aw88166 *aw881=
66)
>  		dev_err(aw88166->aw_pa->dev, "start failure (%d)\n", ret);
>  }

[Severity: Medium]
Can aw88166_start_pa() overwrite ret with 0 and leave the amplifier out of
power-down when all retries fail?

In the retry loop, aw88166_dev_fw_update() still runs on the final failed
iteration even though no further aw88166_dev_start() attempt follows:

sound/soc/codecs/aw88166.c:aw88166_start_pa() {
	for (i =3D 0; i < AW88166_START_RETRIES; i++) {
		ret =3D aw88166_dev_start(aw88166);
		if (ret) {
			...
			ret =3D aw88166_dev_fw_update(aw88166, AW88166_DSP_FW_UPDATE_ON, true);
			...
	}
	if (ret !=3D 0)
		dev_err(aw88166->aw_pa->dev, "start failure (%d)\n", ret);
}

When aw88166_dev_fw_update() succeeds on that last iteration, ret becomes 0
and suppresses the start failure error log.  It also calls aw_dev_pwd(aw_de=
v,
false) inside aw_dev_update_reg_container() while aw_dev->status stays
AW88166_DEV_PW_OFF, so a later aw88166_stop() returns early and leaves
hardware power-down cleared indefinitely.  Skipping the firmware reload on
the final retry avoids both issues.

> @@ -1178,12 +1168,7 @@ static void aw88166_start(struct aw88166 *aw88166,=
 bool sync_start)
>  		return;
>  	}
> =20
> -	if (sync_start =3D=3D AW88166_SYNC_START)
> -		aw88166_start_pa(aw88166);
> -	else
> -		queue_delayed_work(system_dfl_wq,
> -			&aw88166->start_work,
> -			AW88166_START_WORK_DELAY_MS);
> +	aw88166_start_pa(aw88166);
>  }

[Severity: Low]
AW88166_START_WORK_DELAY_MS in sound/soc/codecs/aw88166.h has no remaining
users after removing this queue_delayed_work() call and can be dropped too.

> @@ -1555,7 +1540,7 @@ static int aw88166_profile_set(struct snd_kcontrol =
*kcontrol,
> =20
>  	if (aw88166->aw_pa->status) {
>  		aw88166_stop(aw88166->aw_pa);
> -		aw88166_start(aw88166, AW88166_SYNC_START);
> +		aw88166_start(aw88166);
>  	}
> =20
>  	return 1;

[Severity: Medium]
Can aw88166_profile_set() race with DAI configuration updates and program a
torn PLL/I2S configuration?

aw88166_hw_params(), aw88166_set_fmt(), and aw88166_set_tdm_slot() update
multiple interdependent fields on struct aw88166 without holding
aw88166->lock.  Concurrently, aw88166_profile_set() runs under aw88166->lock
(not rtd->pcm_mutex) and restarts the amplifier whenever aw_pa->status is
AW88166_DEV_PW_ON:

CPU0                              CPU1
aw88166_hw_params()               aw88166_profile_set()
  /* under rtd->pcm_mutex */        /* under aw88166->lock */
  cco_mux_value =3D ...BYPASS...;     aw88166_stop()
                                    aw88166_start()
                                      ...
                                      aw88166_dev_configure_syspll()
                                        read cco_mux_value  <-- torn state
  sr_value =3D ...16KHZ...;
  cco_mux_value =3D ...DIVIDED...;

aw88166_dev_configure_syspll() can write mismatched PLL/I2S register values
and cause PLL lock failure or clock corruption.  Taking aw88166->lock in the
DAI ops serializes these updates against aw88166_profile_set().

> @@ -1729,7 +1714,7 @@ static int aw88166_playback_event(struct snd_soc_da=
pm_widget *w,
>  	guard(mutex)(&aw88166->lock);
>  	switch (event) {
>  	case SND_SOC_DAPM_PRE_PMU:
> -		aw88166_start(aw88166, AW88166_ASYNC_START);
> +		aw88166_start(aw88166);
>  		break;
>  	case SND_SOC_DAPM_POST_PMD:
>  		aw88166_stop(aw88166->aw_pa);

[Severity: High]
Does running aw88166_start() synchronously in SND_SOC_DAPM_PRE_PMU break
playback on hosts that only start BCLK in trigger?

__soc_pcm_prepare() invokes SND_SOC_DAPM_PRE_PMU during PCM prepare, before
the CPU DAI trigger starts I2S/TDM bit clocks (for example in
q6apm_lpass_dai_trigger() on Qualcomm AudioReach platforms without early
mi2s_bclk_enable).  Without BCLK running, aw88166_start_pa() synchronously
runs all five retries of aw88166_dev_start() -> aw88166_dev_check_pll(),
polling for PLL lock and re-uploading the full DSP firmware and config over
I2C on every failure while holding card->dapm_mutex across all amplifiers on
the link.

Each failed aw88166_dev_start() powers the amplifier back down to
AW88166_DEV_PW_OFF.  Because aw88166_dai_ops has no trigger-time
.mute_stream (.mute_unmute_on_trigger) callback to complete startup once
BCLK starts, the amplifier stays off and playback is silent for the entire
stream.

Sibling driver aw88261 hit the same regression and fixed it in commit
8b9cb258abf6 ("ASoC: codecs: aw88261: complete the start at trigger time")
by keeping PWDN/PLL setup in PRE_PMU and moving the PLL lock check and
unmute to trigger-time .mute_stream.

[ ... ]

> @@ -1775,18 +1758,8 @@ static int aw88166_codec_probe(struct snd_soc_comp=
onent *component)
>  	return ret;
>  }
> =20
> -static void aw88166_codec_remove(struct snd_soc_component *aw_codec)
> -{
> -	struct aw88166 *aw88166 =3D snd_soc_component_get_drvdata(aw_codec);
> -
> -	cancel_delayed_work_sync(&aw88166->start_work);
> -	kfree(aw88166->aw_cfg);
> -	aw88166->aw_cfg =3D NULL;
> -}
> -
>  static const struct snd_soc_component_driver soc_codec_dev_aw88166 =3D {
>  	.probe =3D aw88166_codec_probe,
> -	.remove =3D aw88166_codec_remove,
>  	.dapm_widgets =3D aw88166_dapm_widgets,
>  	.num_dapm_widgets =3D ARRAY_SIZE(aw88166_dapm_widgets),
>  	.dapm_routes =3D aw88166_audio_map,

[Severity: Medium]
Does deleting aw88166_codec_remove() leak aw88166->aw_cfg?

aw88166_request_firmware_file() allocates aw88166->aw_cfg with unmanaged
kzalloc_flex(), and aw88166_codec_probe() only frees it on error.  Without
.remove on soc_codec_dev_aw88166 or aw88166_i2c_driver, every component
removal or card unbind/rebind leaks the firmware copy.  Keeping
aw88166_codec_remove() to free aw88166->aw_cfg and removing only
cancel_delayed_work_sync(&aw88166->start_work) avoids the leak.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231-aw88166-cl=
eanup-v2-0-b968f5d8a411@gmail.com?part=3D5
