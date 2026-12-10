Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796905979;
	b=Agj02JX+8fVjI572QLaCu/FD1AKT8J0FGADFg8krRlZa6eZju37FuUutNsPOiDR79iqG
	 ctki8W50USMymaxIjVyl3N8MNUuruyqoDY+Km6M1mDsrvb7rm1Pi2w8FQ2RXz8n1ttQwj
	 y2OStClwDY1JMcD25RUGqXWgEMpB/edm+EE+dOlJrMU0EEJxCQHiWWsLlKK3QjaejfmiU
	 s8Z3sSdRtUQHmmfKPQN8sKAOvdgUB9yHmbNc0xdkQdBIGxvr4CtUDVEoUnxxNuJKA6ISb
	 HkVxS4kxr6VqSVnvlE/CtBCWZE6ztfMQy/w0tJZlv2AFqmji+S1rltwD+r0jTQNAPzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796905979;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=I72URS7rGp9xBajDnUz8ffew/rBU8VjQ1hAN4lDWDps=;
	b=wo+HyLRTcpAIeqHnWC3Vy+M6EkdJH/kTl87nFMY10nHUPxn+mmEcLbfJhvAWZ4iBPT+m
	 BKblGV8xoYh0945Irk7cay5IsqH12g39ColecP6F5i0S3GHucci88kjjhS2lCcbHnbQwq
	 hnq01O8yC4inn8gOx6UzblCHee/J3Mf4g41PWlv3q6C2nafZ/Q7BiJT60E3w1zCCiEAym
	 rz0Qo+/38+MMssO6gWNoxc1lsYXDJBF061WER/ZzuFSssDatENyrtGE6KZLp88tNwD3Te
	 Z9spJV6SL6folP6YPxzbW1UxCTAe3d2ciMsNxLF0d5QaXko2qaz724qqLYh8q7383RA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N8TjMHkp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 300B0606A31A
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 12:32:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N8TjMHkp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E99FC1F00936;
	Thu, 10 Dec 2026 12:32:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796905979;
	bh=I72URS7rGp9xBajDnUz8ffew/rBU8VjQ1hAN4lDWDps=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=N8TjMHkpf/dkRTFHolv+rC7Eyn+oDFybBpzY6KZQWcta0DZCd402jaTdA1C5Ub5rY
	 4kPYF+4CiqgybVO7v2fDPhqe8GakYf6trV9BOnQeA5oHVcosfTQ6Rz5GbENmCresgS
	 FkE+IDPZMKwtrowtSG8v+fesVyfn3FBx5ZD7CDbLOsLwhy/r+ARPJjWUysHTG7GoW3
	 SFlqKcOncQ+hgpNhexmO6do2jbtteBox1um7Vk7bPZYrwKYpHEKmieKBuRml1Xw3FO
	 3faUy2qsoqC6DUhtvCs5ovCeJHSDFW5iIqlxuv04BOP6iZ7kmssiQIP0A+LATNoJgc
	 p6J8+g8lE/uAQ==
Message-ID: <sashiko-outbox-261050@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/3] ASoC: tlv320aic32x4: Fix maximum HP driver gain
 limit to +14dB
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alex A. Mihaylov" <minimumlaw@rambler.ru>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261210-tlv320aic32x4-fixes-v1-1-da719255f913@rambler.ru>
References: <20261210-tlv320aic32x4-fixes-v1-0-da719255f913@rambler.ru>
 <20261210-tlv320aic32x4-fixes-v1-1-da719255f913@rambler.ru>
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
Date: Thu, 10 Dec 2026 12:32:58 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ASoC: tlv320aic32x4: capping HP gain at +14dB breaks hardware
  spec and UAPI
--

commit 9ae4572938c2bf6ca4315affe3c3c533bc260d4a
Author: Alex A. Mihaylov <minimumlaw@rambler.ru>

ASoC: tlv320aic32x4: Fix maximum HP driver gain limit to +14dB

This commit reduces the maximum value of the HP Driver Gain Volume control
from 0x1d (+29 dB) to 0x0e (+14 dB).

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
Does capping HP Driver Gain Volume at 0x0e (+14 dB) drop valid hardware gain
settings and regress userspace?

Per the TI TLV320AIC3204 (SLOS602, SLAA557) and TLV320AIC3254/3206/3256
guides, Page 1 Registers 16 and 17 (AIC32X4_HPLGAIN and AIC32X4_HPRGAIN)
support -6 dB (0x3a) through +29 dB (0x1d), matching LOL/LOR.

A +14 dB limit belongs to other TI codecs such as TLV320AIC3262/3268.
Distortion at high gain with a 0 dBFS DAC signal is normal output-stage
clipping rather than reserved register behavior, while +15 dB to +29 dB
remains useful for attenuated digital or low-level analog bypass inputs.

Because aic32x4_snd_controls is shared by both AIC32X4_TYPE_AIC32X4 and
AIC32X4_TYPE_AIC32X6, shrinking the ALSA control range from 0..35 to 0..20
causes saved alsactl states or mixer writes above +14 dB to fail with
-EINVAL in soc_mixer_valid_ctl().

If a specific board needs to cap headphone gain, the machine driver can
call snd_soc_limit_volume() instead of truncating the codec's register
range.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-tlv320aic3=
2x4-fixes-v1-0-da719255f913@rambler.ru?part=3D1
