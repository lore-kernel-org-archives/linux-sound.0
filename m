Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796890416;
	b=zcIcjQnyOj1FmLfn5lZI7NoRU+aTfqc85Cx2lXQFkMbhm9Q6k2dpEatV1OOsdyVz9Ybg
	 kbCdOhJ08J8FUgGKoM1OQz4WYoQNmyeXSnEWHbpms8rH9KSPnPnAopSy3LZOp99oPC5yN
	 AIHNdwAxbnsd5ByRAbAWtzFI8qv87qK4kROCFSwKK7eHyuZtBfVr6Vt2UnLLhZEaSKbC3
	 B7dw1ro3xzk+NNXjq9B4EI100lR9Ytt8hhYr9+ackjuuMnVrffcg2olckOPUBEj0LASIr
	 V8QRdGZU5MYhvng3LVh5u+qx9pNMFkte8eGX99B5+nu5b8OYok1UtZqjZGtEE0W5lRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796890416;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PEVPrFpbrOjDrkipTawgINhlASX6sTpPl+NBLPnnXrE=;
	b=2IOO06ZxWKiVLuvd510hsNTWhhRofwEaNqHdJc4mtqcJGKydOxtJl2y/dimexl3CZARp
	 J8ZR8wwUFs/Ukuz+FmXy3d+u8mZvuXw7sdqvDOU3qthkmfZ8HJh/ee+RDG5eLY0f9FD1a
	 lVPtxioWkDw9qRVOEmT885JkU3QrvvxJznluxeZRcw3VRvqJNgdO8GsVrkE/CZnxe+Zm6
	 +bQNh3f4rU38fOl1/PBjXnxi7IdxyvPq4VQ/fWQqaR76G1n8ORoG7kMcG1u2XflXZEW58
	 tWWyw1YaVexzC/BL6NI7jNODPsFv2L0pVxIsdLhvxOlQQIljYUv0mezFJNVQudOwgXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gj+zP8A+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BFD0606A31A
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 08:13:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gj+zP8A+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A65641F00A04;
	Thu, 10 Dec 2026 08:13:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796890415;
	bh=PEVPrFpbrOjDrkipTawgINhlASX6sTpPl+NBLPnnXrE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gj+zP8A+jujB9r4TIK9QbdtScKTfx63L4CLhDAnlgiWqY3Chn4pFxbxl0t3tYQ2+u
	 VFG0u2U3HL+U5AowLNJXp8SKLk1uNv5Oeo1RmOsWMl4pemiUeDnuMef+QIZg6sA+qN
	 QRo6TyQkryhGG8dYGzGT+tiDjU4Xe2KZl/uBmCBo1c2A+COq4qiYaBGjrTWYVfHQQY
	 GYVg2uakqmaypWDMdFNfkzLtE7u1gfPMwGt45bPZXfY1MA878T0ADxBUr9VUUPgAaT
	 cijjRhnAjxG7YmzHdCfa3K3ak+8DEwH6VgMzZtQw2ieE+/oRKz/jGe600NMP1K9412
	 Gychp52htB43Q==
Message-ID: <sashiko-outbox-260502@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] ASoC: qcom: apq8016_sbc: configure codec DAI format
 and BCLK on QDSP6
Reply-To: sashiko-reviews@lists.linux.dev
To: "Devon Openheim" <devopenm@proton.me>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261210-apq8016-sbc-ext-codec-v1-2-99401bdd1121@proton.me>
References: <20261210-apq8016-sbc-ext-codec-v1-0-99401bdd1121@proton.me>
 <20261210-apq8016-sbc-ext-codec-v1-2-99401bdd1121@proton.me>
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
Date: Thu, 10 Dec 2026 08:13:35 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ASoC: qcom: unconditional codec set_sysclk in
  msm8916_qdsp6_dai_init()
--

commit cf77dd56c2cb9381dfc7d9b5b59f22559b897235
Author: Devon Openheim <devopenm@proton.me>

ASoC: qcom: apq8016_sbc: configure codec DAI format and BCLK on QDSP6

This commit configures the DAI format and system clock rate on every codec
DAI in msm8916_qdsp6_dai_init(), ignoring -ENOTSUPP.

> diff --git a/sound/soc/qcom/apq8016_sbc.c b/sound/soc/qcom/apq8016_sbc.c
> index 74eeb77dce349..61149321482e5 100644
> --- a/sound/soc/qcom/apq8016_sbc.c
> +++ b/sound/soc/qcom/apq8016_sbc.c
> @@ -189,8 +189,29 @@ static int qdsp6_dai_get_lpass_id(struct snd_soc_dai=
 *cpu_dai)
>  static int msm8916_qdsp6_dai_init(struct snd_soc_pcm_runtime *rtd)
>  {
>  	struct snd_soc_dai *cpu_dai =3D snd_soc_rtd_to_cpu(rtd, 0);
> +	struct snd_soc_dai *codec_dai;
> +	struct snd_soc_card *card =3D rtd->card;
> +	int i, rval;
> =20
>  	snd_soc_dai_set_fmt(cpu_dai, SND_SOC_DAIFMT_BP_FP);
> +
> +	for_each_rtd_codec_dais(rtd, i, codec_dai) {
> +		rval =3D snd_soc_dai_set_fmt(codec_dai,
> +					   SND_SOC_DAIFMT_CBC_CFC |
> +					   SND_SOC_DAIFMT_NB_NF | SND_SOC_DAIFMT_I2S);
> +		if (rval !=3D 0 && rval !=3D -ENOTSUPP) {
> +			dev_warn(card->dev, "Failed to set codec dai fmt: %d\n", rval);
> +			return rval;
> +		}
> +
> +		rval =3D snd_soc_dai_set_sysclk(codec_dai, 0, MI2S_BCLK_RATE,
> +					      SND_SOC_CLOCK_IN);
> +		if (rval !=3D 0 && rval !=3D -ENOTSUPP) {
> +			dev_warn(card->dev, "Failed to set codec dai sysclk: %d\n", rval);
> +			return rval;
> +		}
> +	}

[Severity: Medium]
Is it safe to call snd_soc_dai_set_sysclk() with clk_id 0 and MI2S_BCLK_RATE
on every codec DAI?

When a codec DAI has no ops->set_sysclk callback, snd_soc_dai_set_sysclk()
falls back to snd_soc_component_set_sysclk() instead of returning -ENOTSUPP.
On msm8916-modem-qdsp6 boards, this invokes the MCLK callback of
qcom,msm8916-wcd-digital-codec with 1.536 MHz before apq8016_dai_init() run=
s.

More generally, clk_id 0 in set_sysclk() is codec-specific rather than a
universal BCLK interface.  External codecs whose DAI or component
set_sysclk() expects MCLK or another clk_id (such as max98090 or cs35l35-pd=
m)
will return -EINVAL and abort card registration, or misconfigure MCLK.

This call should be scoped to codecs that actually expect BCLK via
snd_soc_dai_set_sysclk() with clk_id 0.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-apq8016-sb=
c-ext-codec-v1-0-99401bdd1121@proton.me?part=3D2
