Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797500007;
	b=EUzE5USftaqSbuofjPy3CFp754n88blBgKX9HFxw1z3zLZF1HMPcF6h8dHCQqvWWbpW2
	 StLCuqBA/0HWWQRDLHMrDloZgfYUWuZm5+GZGC1tucBaGJAZPdDvHHt117eRY9CU7anau
	 naqWis6XXd0CGlLKovpHzPTbVrQ3rD4wZakWaQ9G0CZAHZMOAHLRQs9455F1teivatl3N
	 lE7KPHNryOxJWkWNpTz3gDhyGup9pRk4NscQ/DwUVCVg+ECiL05wsiUa3iLYDLCI7oRi0
	 KOttUvOB2CeR+ikSTTxgcr5miDoEV0HeMmizfCKoLGLVCqnCvXT4413FapdxgenpObA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500007;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/hK+jdbk6xEFV0yW+RvsjofRJoRtEoxq+qn25+i6WX0=;
	b=M++wNPYCzv7uFUG4tle6ydN93P30rj3KBjqVSTV/ji+NYY6lYXXR+mm3m5RPQaKNy8Hj
	 7QR8MTNXtyqPDb5oR2pnk41hBjgDWPbwNC6Yk7P2HH3AtyNqQsR+BTM6gfUexdljfPF1p
	 ZUEwvwMLlzsYzZg2CJBQqv5wWd1OvqD3n009NPdEF7bssDEZw6E/gYiAuUpJL1lAQkwY0
	 6aZGkDA3amRY6Vyd86LngM15TvuPNYUYVQVq79aYe7HL9Tn4THPYS/VAXKJybO2BxZiiK
	 uxYPedwEZ1M6PL6R3kOTKqHSMDeP+jWnRDG0hHQVrzagO++3YroD5L4hdodNHpgboDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="GNIp/Cu9";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B879A606A333;
	Thu, 17 Dec 2026 09:33:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GNIp/Cu9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 652161F01565;
	Thu, 17 Dec 2026 09:33:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797500007;
	bh=/hK+jdbk6xEFV0yW+RvsjofRJoRtEoxq+qn25+i6WX0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GNIp/Cu9KAhZTV8aYDQyXbZrHcqVCvIAlwjcnOqUQDRve3LsqHN2lHLK0t0Jx6tU8
	 djUAsbDSnDH2J2G8DX0QLLh8hvvsvPxq7MYe/nMhQLlddfATHhvs3zg0pdLnXqY+bk
	 i7KGriCw54Rt3fgSUx11B0lb1bx5NjzdQObXt++MNOnLgNDO0ZjzITHh4ZceXR1tSn
	 tQ295gR651wupnxSM2D+aC4a114L63sx1O2IQeBM4Af3bk+a6eISX4XKMf9ae+wPCd
	 QthVm2G3Rxn9pMtlWXIewjBr4o6kuAIdB08HgMg9nQ4RFoq7T/KaHSjBcXY+yNFVbJ
	 2njkPGCveweIg==
Message-ID: <sashiko-outbox-274895@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 05/15] ASoC: qcom: sc8280xp: fix the lpass-cpu links
 handling
Reply-To: sashiko-reviews@lists.linux.dev
To: "Neil Armstrong" <neil.armstrong@linaro.org>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261217-topic-sm8650-lpass-cpu-fixes-v2-5-e7923adc2ccc@linaro.org>
References: <20261217-topic-sm8650-lpass-cpu-fixes-v2-0-e7923adc2ccc@linaro.org>
 <20261217-topic-sm8650-lpass-cpu-fixes-v2-5-e7923adc2ccc@linaro.org>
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
Date: Thu, 17 Dec 2026 09:33:26 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] ASoC: qcom: common: omit qcom,lpass-cpu-apq8016 in lpass-cpu
  match table
- [Low] ASoC: qcom: duplicate lpass-cpu detection with hardcoded DT
  compatible table
--

commit 441042a11fcdcc681d89fbdf7ce1f567dad6924c
Author: Neil Armstrong <neil.armstrong@linaro.org>

ASoC: qcom: sc8280xp: fix the lpass-cpu links handling

This commit adds qcom_snd_is_lpass_cpu_dai_link() to match the CPU DAI
node compatible against known lpass-cpu compatibles, and uses it in
sc8280xp_add_be_ops() to attach the lpass-cpu callbacks before the DSP
backend condition.

> diff --git a/sound/soc/qcom/common.c b/sound/soc/qcom/common.c
> index aafe12981cced..5d1cfb195dd0a 100644
> --- a/sound/soc/qcom/common.c
> +++ b/sound/soc/qcom/common.c

[ ... ]

> @@ -366,6 +367,26 @@ int qcom_snd_parse_of(struct snd_soc_card *card)
>  }
>  EXPORT_SYMBOL_GPL(qcom_snd_parse_of);
> =20
> +/*
> + * Match the lpass-cpu cpu dai node compatible instead of looking up the
> + * lpass-cpu component, which can be unregistered at any time, to keep
> + * the result stable for the card lifetime.
> + */
> +static const struct of_device_id qcom_snd_lpass_cpu_of_match[] __maybe_u=
nused =3D {
> +	{ .compatible =3D "qcom,lpass-cpu" },
> +	{ .compatible =3D "qcom,apq8016-lpass-cpu" },
> +	{ .compatible =3D "qcom,sc7180-lpass-cpu" },
> +	{ .compatible =3D "qcom,sc7280-lpass-cpu" },
> +	{ .compatible =3D "qcom,sm8650-lpass-cpu" },
> +	{}
> +};

[Severity: Low]
Should qcom_snd_lpass_cpu_of_match[] also include "qcom,lpass-cpu-apq8016"?

lpass-apq8016.c still binds on that deprecated compatible in
apq8016_lpass_cpu_device_id[] and probes through
asoc_qcom_lpass_cpu_platform_probe().  Omitting it makes
qcom_snd_is_lpass_cpu_dai_link() return false on legacy APQ8016 DTBs,
disagreeing with qcom_snd_is_lpass_cpu_link().

[ ... ]

> diff --git a/sound/soc/qcom/sc8280xp.c b/sound/soc/qcom/sc8280xp.c
> index 2fdde4d2da37f..5287c0d57c2d8 100644
> --- a/sound/soc/qcom/sc8280xp.c
> +++ b/sound/soc/qcom/sc8280xp.c
> @@ -676,6 +676,18 @@ static void sc8280xp_add_be_ops(struct snd_soc_card =
*card)
>  	int i;
> =20
>  	for_each_card_prelinks(card, i, link) {
> +		/*
> +		 * lpass-cpu links are plain CPU <-> codec links like the
> +		 * Shikra QAIF ones, but their cpu dai ids overlap with the
> +		 * DSP ones.
> +		 */
> +		if (qcom_snd_is_lpass_cpu_dai_link(link)) {
> +			link->init =3D sc8280xp_lpass_snd_init;
> +			link->exit =3D sc8280xp_lpass_snd_exit;
> +			link->ops =3D &sc8280xp_lpass_ops;
> +			continue;
> +		}

[Severity: Low]
Is a second exported helper with a hardcoded compatible table needed here,
when commit "ASoC: qcom: identify lpass-cpu links by their cpu dai
component" already introduced qcom_snd_is_lpass_cpu_link()?

Maintaining a separate compatible list in common.c means any omitted or
future lpass-cpu compatible silently falls through to the DSP callbacks
with overlapping DAI IDs.  In sc8280xp.c, sc8280xp_lpass_ops and
sc8280xp_be_ops only differ in .hw_params, and ASoC only invokes
be_hw_params_fixup for DPCM backends (link->no_pcm =3D=3D 1).

Could sc8280xp_snd_init(), sc8280xp_snd_exit(), and
sc8280xp_snd_hw_params() dispatch via qcom_snd_is_lpass_cpu_link(rtd)
instead, avoiding the compatible table and the new exported symbol?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-topic-sm86=
50-lpass-cpu-fixes-v2-0-e7923adc2ccc@linaro.org?part=3D5
