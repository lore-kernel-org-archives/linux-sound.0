Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796904196;
	b=j9Bk++lNTK0Dcgqk4tGJ4K7eSdWPb9WmKpWKIG1kjKpINxHBG7eFJSr8X9oZ6Ex64YHA
	 sdGvAvxSYGXRNw+Ywg5LZqsipIoS73UkJDaOANjKQHgt+iz5xPRgS0C8JBbeJJ0W5Lo6k
	 VK9hdJXkr0PIgZfOW7nhXtB3e2BBfo8HT8H1VsFMqF037VILSYKYocgDUe5ci69XHsKl7
	 yBskgJLxE0yqf8nOlAoirQQcMIFzubToFCwAX2KzdvmX0n8H9dgY74hTNT3cDFX/YMZiU
	 Ctp7L8AHQC/pPi+xDNwXTq9dFNCN3/UsEyw8h8z9y1maELTJR6LGUcfRE9KLjZmyXBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796904196;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=eCpLPn6krgNpXFRc/efiIAnw9iL5pMJypirXymzGF1o=;
	b=All5oJlVQWF0MyAxNk0juG5GFGv52mAxuYoKhfPuJTfVenin09pxCe0UaHUCH9qpdNGm
	 iqfTAWIsBeKfAn1zIxJO5P3dwGb7JAIhXoFxuZXGwEP233++TpzB6kaVMbjGNO+2yFdMK
	 cKUnrU/xaHCKZDCqgygziFh8FRbnkNKO0Nx49/Uhp+8JvQcD/wElDy91M2i8ZztBfHCZH
	 t7WHukXtnaWlIVTb1OmZLv8HbLvyWsxMmWRI2I3EtlcF0wsV/neuhOOr+JEnHAsgsMPbl
	 VYwHX9ItCxUb+Uxdy6qkus8qBkqTDe1U2he2CZqEP/6IA45lyp9w5zO5cU7/18OOrlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dLsGqP2B;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 749C0606A31A
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 12:03:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dLsGqP2B
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9005A1F00936;
	Thu, 10 Dec 2026 12:03:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796904195;
	bh=eCpLPn6krgNpXFRc/efiIAnw9iL5pMJypirXymzGF1o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dLsGqP2BkWKYTHf0daaC8SCEln9e/48IOySsnep/pnHVv4fN+cgndBettP25UTpjE
	 pU0sHw+bwM2sHsKB5Rjj/SRI27Vt98Z/oFsq4zHrtIAufUuWv/6IZF7l9joGrGGY5o
	 N3HzCdimo9kF2KH10J6nuB4o/JzjnUBpZZu+yD+k2GCCmo4O1u2JqK7LhiTvjTakEF
	 M12T4lGcZOGVcRupj+k8cUAgNVy256ekwQDzvkKKl38JecQtkQpN+e6eJjlRHPtqFs
	 df8R4NFweQ7eP7KwrZAhKwQGzv8n/CMOIRpslcdUyAEAN3rPTiKZ2NhAcnRMRnPuzr
	 kQ5q5qak59OXg==
Message-ID: <sashiko-outbox-260975@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/3] ASoC: tlv320aic32x4: Fix maximum HP driver gain
 limit to +14dB
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alex A. Mihaylov" <minimumlaw@rambler.ru>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261210-tlv320aic32x4-fixes-v1-1-243ae2f62b1a@rambler.ru>
References: <20261210-tlv320aic32x4-fixes-v1-0-243ae2f62b1a@rambler.ru>
 <20261210-tlv320aic32x4-fixes-v1-1-243ae2f62b1a@rambler.ru>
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
Date: Thu, 10 Dec 2026 12:03:15 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ASoC: tlv320aic32x4: HP driver gain cap at +14 dB breaks spec
  and UAPI
- [Low] ASoC: tlv320aic32x4: missing Fixes trailer on bug-fix commit
--

commit 0c9ecf966db6c89102439a68edda84914afe3f6e
Author: Alex A. Mihaylov <minimumlaw@rambler.ru>

> ASoC: tlv320aic32x4: Fix maximum HP driver gain limit to +14dB
>
> Per TI TLV320AIC3204 Application Reference Guide (SLAA463B, sections
> 5.3.14 and 5.3.15, Page 1 Registers 16 and 17), valid HPL/HPR driver
> gain settings span from -6dB (0x3a) to +14dB (0x0e), while values
> 0x0f..0x1f are reserved and cause severe output distortion.
>
> Fix the maximum control value from 0x1d (+29dB, which applies only to
> LOL/LOR line outputs) to 0x0e (+14dB).
>
> Signed-off-by: Alex A. Mihaylov <minimumlaw@rambler.ru>

[Severity: Low]
This is submitted as a bug fix for the headphone driver gain limit.  If
this change is kept, should it include:

  Fixes: 1d471cd1261a ("ASoC: Add TI tlv320aic32x4 codec support.")

> diff --git a/sound/soc/codecs/tlv320aic32x4.c b/sound/soc/codecs/tlv320ai=
c32x4.c
> index 875d934bb5c8d..30e7c6cd19aa2 100644
> --- a/sound/soc/codecs/tlv320aic32x4.c
> +++ b/sound/soc/codecs/tlv320aic32x4.c
> @@ -283,7 +283,7 @@ static const struct snd_kcontrol_new aic32x4_snd_cont=
rols[] =3D {
>  	SOC_ENUM("DAC Left Playback PowerTune Switch", l_ptm_enum),
>  	SOC_ENUM("DAC Right Playback PowerTune Switch", r_ptm_enum),
>  	SOC_DOUBLE_R_S_TLV("HP Driver Gain Volume", AIC32X4_HPLGAIN,
> -			   AIC32X4_HPRGAIN, 0, -0x6, 0x1d, 5, 0, tlv_driver_gain),
> +			   AIC32X4_HPRGAIN, 0, -0x6, 0x0e, 5, 0, tlv_driver_gain),
>  	SOC_DOUBLE_R_S_TLV("LO Driver Gain Volume", AIC32X4_LOLGAIN,
>  			   AIC32X4_LORGAIN, 0, -0x6, 0x1d, 5, 0, tlv_driver_gain),
>  	SOC_DOUBLE_R("HP DAC Playback Switch", AIC32X4_HPLGAIN,

[Severity: Medium]
Does capping HP Driver Gain Volume at 0x0e (+14 dB) regress valid hardware
settings and userspace mixer controls?

Per the TI TLV320AIC3204 (SLOS602, SLAA557), TLV320AIC3254 (SLAS549,
SLAA408A), and TLV320AIC3206 (SLAS634) specs, Page 1 Registers 16 and 17
span -6 dB (0x3a) to +29 dB (0x1d), with only 0x1e..0x39 reserved.

Because aic32x4_probe() shares soc_component_dev_aic32x4 between
AIC32X4_TYPE_AIC32X4 and AIC32X4_TYPE_AIC32X6, this removes 15 dB of valid
gain across both families and narrows the ALSA control range from 0..35 to
0..20.

Existing mixer state files (such as alsactl restore) writing values 21..35
now fail with -EINVAL in soc_mixer_valid_ctl().  A board needing a lower
headphone gain ceiling can cap it with snd_soc_limit_volume() instead.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-tlv320aic3=
2x4-fixes-v1-0-243ae2f62b1a@rambler.ru?part=3D1
