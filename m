Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796816287;
	b=nPiPOkFlPo2A1CrNMhsj0tERjQOvcXaATEA6Gcyhxk4KxTyQz7sbVuLhPMIrXsnsH+Ox
	 vg+ZWtwF7iAExZLbOunIZB9yWm5g0lxt/w3OKDRq+IkI6NRT7lf2riUascxvC/fxOdEpK
	 asPbDf/92fig5W08xfwJkqh2KeEu/js5QO03U17x44vd9fros6v/nWGx3rAzKeA6tbciZ
	 ml0D2caZxgFvS3LttZFK0x7Q3t8xiNS8QLqn/zU37+lOyiGGRdhdmJ/24OTvb6cDMqCi8
	 gxOPXy9HFJxweqf/LbjSL/ot++mceuwluUbx9tcdDivOtAZCBojGfOOJHIDN1NmSaIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796816287;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Rt8C1QPTlhTfbthak3vITXJmyqyeZzsNHo6kdUqBbMY=;
	b=aDNXoNDVzSWS/09EiaCv5S1lcBaai+0mvtO5SmgislwOgc8E/3houqYGrpwd/DysBLVt
	 2W+eDokBqTH06gpeO2u2N4lMBTmPT2aCmPVp46M/ciotpNOsuxa7fhInR5Qkx95sP87tE
	 aZ7oZgfyhMQQPDqihXaBs2kGNg/AOk3BX1vkf/62e19OkZddwQntAsFVwARKHY04C/D2Z
	 MWG/C96oZILCrwVeYA2i/9Xorq0bOzFkJfyFAtr46u+rrHYFQmkESY1QuXwLyBdLf0z3Y
	 Luq7WNc0bsmTqy7ubkRNkMKTrHjO0VcXb8F9lLiY3OlkDKg4UIoCj8iVUqvK28RvS2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Le40Hi46;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6366606A31D
	for <linux-sound@vger.kernel.org>; Wed,  9 Dec 2026 11:38:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Le40Hi46
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 24D491F00936;
	Wed,  9 Dec 2026 11:38:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796816287;
	bh=Rt8C1QPTlhTfbthak3vITXJmyqyeZzsNHo6kdUqBbMY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Le40Hi46KwrA9NakxTu//x5+JEWQJd4CIQtlj1KTCzlAxznThSHpYqcj0FnmqiMDw
	 bQ15vYzO/01WwcumrtrxysHZa6RP8nvtJQ1UpJI2Q7yGIj3OY9TRYDTofXtSM1GI9G
	 ceVakbuW3VtLlRAO41UGvGhM9K8BJXEqb6scty99M1KHVwQwjp8aSYvAzWsUMmS9N6
	 kHMdcZ3O0ACUkk8AGpjPgFn4A8fifsgMYQjI5oKzI+N3fJvIxLdRoF6MXVcp/pLY94
	 Wy7R8dDNszJh8w0jWpcYDpfadSZ9EaNoVX28kyKFpFciHE2//KLFcMM28qAsZ4S9zv
	 MxwIxwuIamAsg==
Message-ID: <sashiko-outbox-258602@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ASoC: wm8731: Power blocks before ACTIVE and OUTPD
Reply-To: sashiko-reviews@lists.linux.dev
To: "Charles Keepax" <ckeepax@opensource.cirrus.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261209112127.3269002-1-ckeepax@opensource.cirrus.com>
References: <20261209112127.3269002-1-ckeepax@opensource.cirrus.com>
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
Date: Wed, 09 Dec 2026 11:38:06 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ASoC: wm8731: Converters Power and ACTIVE toggle with OUTPD
  cleared on bypass
--

commit 1a11840f050ed602777b9657f82969b135a3deea
Author: Charles Keepax <ckeepax@opensource.cirrus.com>

ASoC: wm8731: Power blocks before ACTIVE and OUTPD

This commit moves ADC, DAC, line input, and mic bias power into DAPM supply
widgets with subseq ordering so power bits are enabled before ACTIVE and
before Output Mixer clears OUTPD.

Link: https://lore.kernel.org/linux-sound/20261204205446.2564033-1-rafael@r=
iseup.net/

> diff --git a/sound/soc/codecs/wm8731.c b/sound/soc/codecs/wm8731.c
> index f22f57b05ff27..f0ef3b5a70d3c 100644
> --- a/sound/soc/codecs/wm8731.c
> +++ b/sound/soc/codecs/wm8731.c
> @@ -168,20 +168,29 @@ static const struct snd_kcontrol_new wm8731_input_m=
ux_controls =3D
>  SOC_DAPM_ENUM("Input Select", wm8731_insel_enum);
> =20
>  static const struct snd_soc_dapm_widget wm8731_dapm_widgets[] =3D {
> -SND_SOC_DAPM_SUPPLY("ACTIVE",WM8731_ACTIVE, 0, 0, NULL, 0),
> -SND_SOC_DAPM_SUPPLY("OSC", WM8731_PWR, 5, 1, NULL, 0),
> +/*
> + * Power on the ADC/DAC should only be toggled whilst not ACTIVE and
> + * OUTPD is set. Handle both ADC and DAC together through a single
> + * converters widget, to allow capture/playback to be opened
> + * separately from user-space.
> + */
> +SND_SOC_DAPM_SUPPLY_S("OSC", -1, WM8731_PWR, 5, 1, NULL, 0),
> +SND_SOC_DAPM_REG(snd_soc_dapm_supply, "Converters Power", WM8731_PWR, 2,=
 3, 0, 3),
> +SND_SOC_DAPM_SUPPLY("Line Input Power", WM8731_PWR, 0, 1, NULL, 0),
> +SND_SOC_DAPM_SUPPLY("Mic Bias Power", WM8731_PWR, 1, 1, NULL, 0),
> +SND_SOC_DAPM_SUPPLY_S("ACTIVE", 1, WM8731_ACTIVE, 0, 0, NULL, 0),
>  SND_SOC_DAPM_MIXER("Output Mixer", WM8731_PWR, 4, 1,
>  	&wm8731_output_mixer_controls[0],
>  	ARRAY_SIZE(wm8731_output_mixer_controls)),

[Severity: Medium]
Does this still toggle Converters Power and ACTIVE while OUTPD is cleared
when an analog bypass path is active?

Enabling Line Bypass Switch powers on Output Mixer (clearing OUTPD) while
Converters Power and ACTIVE remain off.  When a PCM stream then starts or
stops, Output Mixer is already powered, so dapm_power_one_widget() skips it
and DAPM toggles Converters Power and ACTIVE with OUTPD still cleared.

This violates the power sequence described above and can cause output pops
or a silent stream on startup.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209112127.3269=
002-1-ckeepax@opensource.cirrus.com?part=3D1
