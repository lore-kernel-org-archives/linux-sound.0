Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423030;
	b=sT+xNg8urUk/ncfBTNUXGJ4jaLzKIj9yZGwowJz2dg47eqt5tuYgXgxOeVMp930tbADj
	 yMEWdtklbSKo/NbheaPdX0OvIp+f6tlkJ0Asqzf/9h28UTfJDVcED1+fmKK6W+UjIeqbC
	 3cG6AZ7wssR8FPWz0eHVn4w2IY588ixdO9Qo3f4T/7xlkbxTLHK2zGgJu2DDBSEqgZcfR
	 N6+WSS8o2NALpHg29YcSMVfBMe8VpTqLOV37cGX2tAMav2QCYxBISWg+XShjRB1woKZXS
	 0e+nNzGNBq/3QDQITusc7NQ2lS3E+I4o9ElyjV4yhSjlkILkbHwfNjatTLyAaUSD0Aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423030;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Vyr4PFm9h58TmBahjKbTztRxPP0uzWN9/UoaSenPz8Q=;
	b=GA6un93p9TWDlWYrY16KqkfiHZh/8sPO/J8CokKXR2jgeJbrTIfoREk36c0JT/AvSyif
	 1kpP11cBf2+grKV64p8tU8JudIJBGVm9dgMJ2QsPxum4Ak+cVH7XhoGdUwU5snBcO1P97
	 iKxTLvOlbD/Vedb1foOBEE+/k4EAxufV//ae1bjA5Rl+AsfL8h5qkdrGK1Ny4J6afDqb4
	 oqNjZ7vu079lHb5W36wtS2/ugpJxKP9qH1i1Bw0cxb44IWBfFSgaJGJj1bCR528oUjAYa
	 1dw2U51H0pw/Isp1OGGHbqFPwcnP7+pOX3T0Vkdm38GUMCmhsxz1d3Qss+E505oc9Hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LErP1rRx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EAC6606A324
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 12:10:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LErP1rRx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A8C041F01562;
	Wed, 16 Dec 2026 12:10:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797423029;
	bh=Vyr4PFm9h58TmBahjKbTztRxPP0uzWN9/UoaSenPz8Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LErP1rRxowE7Dfl88EoKHNPrIHkYA+rXMHQ98Corlm3Mn4MevCKWLk+Eg7INs0jHf
	 SkD0GQLuTJk2cAobK/L3oxm4hkmWQRkxrUNWioxlDSDao5h7FMsv5Bbt21AbezYYbx
	 4lWDH3W1SHbytIWob14wQnYP38sXgsAkfUuX0R99lPOKYC7B6hkeiBHR43IojfTSkv
	 /0nzHQ7/p1WW+hWOG44c4ASZ6IF4vf3fYTQWF/qRCrFUizR4sVikWI6reKFgB89AXq
	 UBTXMoG3AFJf0iLcwyD5ynmRJCHTGR+/u/VM6WOS4QVGmkkDRD4eQGnu7ONIeXppuB
	 qkUNog2W/HrEA==
Message-ID: <sashiko-outbox-272977@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] ASoC: codecs: wsa881x: keep the PA gain across
 speaker power-up
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261216-wsa881x-pa-gain-v1-2-4508f1e8322b@oss.qualcomm.com>
References: <20261216-wsa881x-pa-gain-v1-0-4508f1e8322b@oss.qualcomm.com>
 <20261216-wsa881x-pa-gain-v1-2-4508f1e8322b@oss.qualcomm.com>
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
Date: Wed, 16 Dec 2026 12:10:29 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ASoC: wsa881x: unchecked read error in
  wsa881x_spkr_pa_event()
- [Medium] ASoC: wsa881x: race between wsa881x_spkr_pa_event() and PA
  Volume control
--

commit 883824f1d6d76a06933f3ceed03283257a4d2158
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

ASoC: codecs: wsa881x: keep the PA gain across speaker power-up

This commit extracts PA gain ramping into wsa881x_ramp_pa_gain(), saves the
current PA gain during SND_SOC_DAPM_PRE_PMU before the power-up sequence
overwrites WSA881X_SPKR_DRV_GAIN, and ramps back to the saved gain in
SND_SOC_DAPM_POST_PMU.

> diff --git a/sound/soc/codecs/wsa881x.c b/sound/soc/codecs/wsa881x.c
> index d88adf2d0c6f5..dff53953ccd34 100644
> --- a/sound/soc/codecs/wsa881x.c
> +++ b/sound/soc/codecs/wsa881x.c

[ ... ]

> @@ -925,6 +932,9 @@ static int wsa881x_spkr_pa_event(struct snd_soc_dapm_=
widget *w,
>  		snd_soc_component_update_bits(comp, WSA881X_SPKR_OCP_CTL,
>  					      WSA881X_SPKR_OCP_MASK,
>  					      WSA881X_SPKR_OCP_EN);
> +		wsa881x->pa_gain =3D snd_soc_component_read_field(comp,
> +						WSA881X_SPKR_DRV_GAIN,
> +						WSA881X_SPKR_PAG_GAIN_MASK);

[Severity: Medium]
Can snd_soc_component_read_field() turn a failed register read into a bogus
wsa881x->pa_gain value?

On a regmap_read() failure, soc_component_read_no_lock() returns the negati=
ve
errno cast to unsigned int, and snd_soc_component_read_field() masks bits 7=
:4
and shifts them into 0..15 with no error indication.  Because
WSA881X_SPKR_DRV_GAIN is not in wsa881x_defaults[], a read before the
register is cached can fail if wsa881x_runtime_resume() fails
(dapm_pre_sequence_async() ignores pm_runtime_get_sync() errors, leaving the
regmap cache-only and returning -EBUSY) or on a SoundWire bus error.

SND_SOC_DAPM_POST_PMU then passes that corrupted value to
wsa881x_ramp_pa_gain(), leaving the PA stuck at 12 dB (for errnos like -EBU=
SY
whose bits 7:4 exceed G_0DB) or silently ramping to an unrelated gain.  Usi=
ng
regmap_read() with error checking, or tracking the target PA gain in softwa=
re,
would avoid this.

>  		regmap_multi_reg_write(wsa881x->regmap, wsa881x_pre_pmu_pa_2_0,
>  				       ARRAY_SIZE(wsa881x_pre_pmu_pa_2_0));
> =20
> @@ -933,6 +943,8 @@ static int wsa881x_spkr_pa_event(struct snd_soc_dapm_=
widget *w,
>  					      WSA881X_PA_GAIN_SEL_REG);
>  		break;
>  	case SND_SOC_DAPM_POST_PMU:
> +		wsa881x_ramp_pa_gain(comp, wsa881x->pa_gain);

[Severity: Medium]
Does this race with concurrent "PA Volume" updates in wsa881x_put_pa_gain()?

wsa881x_spkr_pa_event() runs under card->dapm_mutex during stream start, wh=
ile
wsa881x_put_pa_gain() and snd_soc_get_volsw() run under card->controls_rwse=
m.
Because no lock serializes them across the PRE_PMU-to-POST_PMU sequence or =
the
multi-step ramp in wsa881x_ramp_pa_gain(), a user volume change can be lost:

CPU0 (DAPM stream start)          CPU1 (PA Volume write)
wsa881x_spkr_pa_event(PRE_PMU)
  pa_gain =3D read(SPKR_DRV_GAIN)
  write SPKR_DRV_GAIN =3D 0x41
wsa881x_spkr_pa_event(POST_PMU)
  wsa881x_ramp_pa_gain(pa_gain)
    ... (1 ms sleeps) ...         wsa881x_put_pa_gain(G_0DB)
                                    wsa881x_ramp_pa_gain(G_0DB)
                                      write SPKR_DRV_GAIN =3D G_0DB
                                    return 1
    write SPKR_DRV_GAIN =3D pa_gain <-- overwrites user's gain

Concurrent calls can also interleave the 4-step hardware ramp, capture an
intermediate step during PRE_PMU, or cause snd_soc_get_volsw() to read back
the temporary 12 dB value.  Serializing the PA gain state and ramp with a
driver mutex in struct wsa881x_priv would prevent these races.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-wsa881x-pa=
-gain-v1-0-4508f1e8322b@oss.qualcomm.com?part=3D2
