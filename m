Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796888800;
	b=DqJuMQiIqZGdxNm7cKfUz2pYoyemaNTGrsgpXaC7cT75j2kiafz25FrKBEBe2KU3o8+C
	 HV6x6ADRB1MgKCyDi5lRKSgkEAfjO4sDlmceO7sOfGhjxHLEyGeegZlWZfPtKpM1/uPqw
	 6btzBz1Z15w2obYzL2K1eXsBRC8Qtu0AqNeuD4+iMTOB9li4iaeCZcAu3fj4uyrs3OBvL
	 u2sSsDnN/HHRTFBldie+JsIujKoYs5EwRUJeMxpE4u541VDOuOmUAZd/J7craLvsMsNha
	 sNwcV/8c7nkhKTS11AATLUghpu4o4pNwG+9ZxT35JgHsGdEjop7TB8nDBX6sko8urWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796888800;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Sg8HVP2jWbmmspuVNuyKjgN0RwYmCAsgMs350OdzBag=;
	b=iSBxeqVZuzrspFPP3u1iJVk1mqVy1my6GF5EttQysOTyf43MAGbGNaYlQciv0C2+fa4Z
	 VUDbtybsPG9XeoRMn/eLfsh8Fq2FNM4lBdNqhXu95Ul44Sho+RsAgHKY4tWK6TUStzlCc
	 PRKqOx9j6jjXzayspLU9ZtluW11T0XUwaVra+o/uginTpbPHy7AVPSKNlJt3t/ST/GFRI
	 Z6I56TURxUKqmkAzmXwR9ZXnqa5oAyvb8U95MnBCyS+U5sxqodohu4bOiaJ2sbEWGQUFc
	 D9WDL8BytX+bZ8pIYv+uYuZ8mDvPG3CB/C5iYeWqcZs5jJSRaoVN6Fr3UzBlJb5AEOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EopQDt57;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C66E606A31A
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 07:46:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EopQDt57
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB2601F0092B;
	Thu, 10 Dec 2026 07:46:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796888800;
	bh=Sg8HVP2jWbmmspuVNuyKjgN0RwYmCAsgMs350OdzBag=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=EopQDt57ihiQKKP37tB7iQElDxZVd7QNtwTTdOoIUf5IYHAVXD/Eij+9UO2F0fGLO
	 EOtrp6S1bpcAfj81zcRjL85i30BgcFhtRSGdFbxrZuC/op+VEccfXWpFkJVK+Jbm/6
	 QVMzG4Wi0NLX9da5YvST2WVoD/5rGaTEf1qaRic6LV3RJ3ovOkSUaNCAcBpGJDsZA4
	 fu3eH4LARW61ytVWLCEcZYONmAPKM4d7I4WsU3Dpoaw7PyRMTm6GHkLmHMMjsba5OY
	 nLjoTgMFdBKrtgitzlfoViGPhXhYDpuz0y2kfd/cIq3Kfuhtn2sGDs1EFBA+CPfXsd
	 4rCbTqCjuXvjw==
Message-ID: <sashiko-outbox-260436@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1] ASoC: sdw_utils: limit tac5xx2 speaker volume to 0
 dBFS
Reply-To: sashiko-reviews@lists.linux.dev
To: "Niranjan H Y" <niranjan.hy@ti.com>, linux-sound@vger.kernel.org
In-Reply-To: <20261210073311.3628-1-niranjan.hy@ti.com>
References: <20261210073311.3628-1-niranjan.hy@ti.com>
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
Date: Thu, 10 Dec 2026 07:46:39 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ASoC: sdca: q78_write() ignores platform_max, bypassing 0
  dBFS speaker cap
- [Low] ASoC: sdw_utils: ignored -ENOMEM from ti_spk_limit_volume() in
  rtd_init
--

commit 4daf788dace9e8f8d09dbd6c88f72ce3282018f6
Author: Niranjan H Y <niranjan.hy@ti.com>

ASoC: sdw_utils: limit tac5xx2 speaker volume to 0 dBFS

This commit refactors asoc_sdw_ti_amp_initial_settings() into a
ti_spk_limit_volume() helper and calls it from
asoc_sdw_ti_tac5xx2_spk_rtd_init() to cap the tac5xx2 Speaker Volume
control at 0 dBFS (144).

> diff --git a/sound/soc/sdw_utils/soc_sdw_ti_amp.c b/sound/soc/sdw_utils/s=
oc_sdw_ti_amp.c
> index d0ae5d7efe8f7..83b0ce381e64a 100644
> --- a/sound/soc/sdw_utils/soc_sdw_ti_amp.c
> +++ b/sound/soc/sdw_utils/soc_sdw_ti_amp.c

[ ... ]

> @@ -139,6 +144,7 @@ int asoc_sdw_ti_tac5xx2_spk_rtd_init(struct snd_soc_p=
cm_runtime *rtd,
>  				codec_dai->name);
>  			continue;
>  		}
> +		ti_spk_limit_volume(card, prefix, TITAC_SPK_VOLUME_0DB);
>  		ret =3D asoc_sdw_ti_add_tac5xx2_routes(dapm, prefix);
>  		if (ret) {
>  			dev_err(card->dev, "Failed to add routes for %s: %d\n",

[Severity: Medium]
Does this actually enforce the 0 dBFS cap on mixer writes?

tac5xx2-sdw.c defines "Speaker Volume" using TAC_DOUBLE_Q78_TLV, whose
.put callback goes through sdca_asoc_q78_put_volsw() -> q78_write():

sound/soc/sdca/sdca_asoc.c:q78_write() {
	...
	if (val < 0 || val > mc->max - mc->min)
		return -EINVAL;
	...
}

Unlike soc_mixer_valid_ctl(), q78_write() ignores mc->platform_max.
With CONFIG_SND_CTL_INPUT_VALIDATION disabled by default,
snd_ctl_elem_write() skips uinfo bounds checks, so a mixer write like
alsactl restore can still program 145..156 (+0.5 dB to +6.0 dB).

Checking mc->platform_max in q78_write(), as soc_mixer_valid_ctl() does,
would close this gap.

[Severity: Low]
Should this check the return value of ti_spk_limit_volume()?

ti_spk_limit_volume() returns -ENOMEM without logging if kasprintf()
fails, so ignoring it silently leaves the speaker volume uncapped at
+6 dBFS, unlike asoc_sdw_ti_spk_rtd_init() which propagates the error.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210073311.3628=
-1-niranjan.hy@ti.com?part=3D1
