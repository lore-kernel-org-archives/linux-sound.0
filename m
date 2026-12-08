Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796753820;
	b=JQgzwpBdB+55YrpMbvghvusQD+V+0nOQf5USt28YQyUyzTuZ/U0DjhGPQKfCfzS7E0H+
	 Yb/E8cptvKcR8/kJVOdbtKAM3RGgCz1PMstbSX9glFZDFu3WTz+0jT4hLpcEc+PLCT4O2
	 qonf85z+BkeWT4DgAQ31hycY+hX/fo8KUM6T7ojJfuqKJ1i3SlkJ26yfBVb9tedZ95Bfl
	 IY/JRmDKanr5W3u2Dj/+K72RlsBUWxx7JyIPhockBeEPwQsWQlpqYKUsV8dD0m/hgSVZK
	 gkB87qkqfVWGKzrZZhzyFL5AIgUDNeQwZQD8qJoH11F+7U6NVRopysmKRw1xEEqdDtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796753820;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jai2YmkwpcpaOK2rpIUvj3xZsoWG9+1iZy4xj+QTcu0=;
	b=HvdA+WYYBw0Lzr6QwRi+m58M1fWR6TIzaL/PjzMrE0YDixIB4VSy0xnqblHUzeZxYM+A
	 RT9efl4ZFt0p3bPLuO6oVQMa6kwcGvOE3iv16ren0iMfE+auCl7FMGtbbyZEO7epX4qLH
	 zbC3Tv1iCDrYX/ItDt8RerhuXMxUAp/Etll6FA9z/PdtucCUOHo/tX8IF/BthjqMWByGz
	 cZBPDEhH+PMBqDkrrVFiivYCmwM/9rfJjlP7vn5UtTd26T7TVCPjwgzEP5BkP+SAFN8l/
	 NnAOOilqUfltKm0Y2VcfOVRtaSRQf1DsfJHYsrEYAAsa5I9zUamCtMZeA7m8lIWKGGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jk7+hCGg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 526A4606A31D
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 18:17:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jk7+hCGg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1191A1F0092B;
	Tue,  8 Dec 2026 18:17:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796753820;
	bh=jai2YmkwpcpaOK2rpIUvj3xZsoWG9+1iZy4xj+QTcu0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Jk7+hCGgTEPJDdRqtiFvainzp0ifPQoVaUDfedbN0f1catt2dM8VsH0qnHM5/XFQ1
	 trzZC7pF+ZYSHltacgf2dzHsJksmGB3wxdrCsSvBigXYwMNROTrKvLLfFJ4WTnubP8
	 D+Ym8lqxIrIJ/buMopOvSQuHISJ/4ExJZLbtbSLyOcBipUU1OXxIxqw/LYAaMm+app
	 BrCJLXz+SE9tWFarRYWLYuepRrNyrihS0WAJXdXagoSwtMgnm0ARotl3UN94hHbEiC
	 9QLky2ad9KwgicptT0KTmV3CMUQ7mcYK5YJJ6fiqk8wHlmyLUK6F4QUDKU0aRLxWeR
	 W9iOT2venw1JA==
Message-ID: <sashiko-outbox-257240@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] ASoC: codecs: nau8310: remove unused variable
Reply-To: sashiko-reviews@lists.linux.dev
To: "Manuel Ebner" <manuelebnerli@mailbox.org>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261208180631.2363980-2-manuelebnerli@mailbox.org>
References: <20261208180631.2363980-2-manuelebnerli@mailbox.org>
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
Date: Tue, 08 Dec 2026 18:16:59 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ASoC: nau8310: nau8310_dsp_fw_load() masks setup errors by
  returning 0
--

commit e40a15c0a316e8486f30f7f65064b25ae9943313
Author: Manuel Ebner <manuelebnerli@mailbox.org>

ASoC: codecs: nau8310: remove unused variable

This commit removes the unused ret variable in nau8310_dsp_fw_load() and
returns 0 directly.

> diff --git a/sound/soc/codecs/nau8310.c b/sound/soc/codecs/nau8310.c
> index 257b538f6b145..712e86ca5f294 100644
> --- a/sound/soc/codecs/nau8310.c
> +++ b/sound/soc/codecs/nau8310.c
> @@ -1311,7 +1311,6 @@ void nau8310_software_reset(struct regmap *regmap)
> =20
>  static int nau8310_dsp_fw_load(struct nau8310 *nau8310)
>  {
> -	int ret =3D 0;
>  	struct snd_soc_component *cp =3D snd_soc_dapm_to_component(nau8310->dap=
m);
> =20
>  	snd_soc_component_set_sysclk(cp, NAU8310_CLK_ID_INT, 0, 0,
> @@ -1323,7 +1322,7 @@ static int nau8310_dsp_fw_load(struct nau8310 *nau8=
310)
>  	nau8310->load_fw_done =3D false;
>  	schedule_work(&nau8310->load_fw_work);
> =20
> -	return ret;
> +	return 0;
>  }

[Severity: Medium]
Should nau8310_dsp_fw_load() check and propagate errors from
snd_soc_component_set_sysclk() and regmap_update_bits() instead of
returning 0?

With NAU8310_CLK_ID_INT, snd_soc_component_set_sysclk() calls
nau8310_switch_internal_osc() -> nau8310_clock_config(), which returns
-EINVAL on resume if the DAC oversampling rate is 256.  load_fw_work is
then scheduled without the internal oscillator enabled.

Always returning 0 also leaves the error-handling paths in both callers,
nau8310_codec_probe() and nau8310_resume(), unreachable.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208180631.2363=
980-2-manuelebnerli@mailbox.org?part=3D1
