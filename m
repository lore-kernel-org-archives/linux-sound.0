Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798068913;
	b=TaMK96W3lKKUcMaGtuHhmY8B+T7JQEchGNHTkDp7ug4RjUZ1TBWZy5XLwpNWpLgQscV4
	 zA9v3nxtflYAHS8ldRsB5jH3zy0qdIb9f+IflxBaTfxeZDuCwUGNUefFgTNTQhhyNN+HF
	 U3gL7aemNtPFZVp6AhJd6K841ZGTL6RK5Qid85iQabQDzamMcuGlZrH9rTrDBVucH3sjL
	 n9ZBg3l/eChjNCbLvSOL3nixt9mTEVdlTzZS/7CUlap+wd1m0dKNcBt4YSwqYkyArIh04
	 N0bCaRtuqJleFDvqRKv/4m/DzJNKCUsluirna65CJtBv8pGBzwqvMOwF6lOSThIad/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798068913;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fQCL93i03MKPIUqhNH5R8hgYmHh/mgXl1hulKEmKMik=;
	b=pP9RrA+5MvjsYLwtUl+OKt7uo0/QE/rLYJq7ec6uerfkASe11hJA8bq2z7p0nRt9+kxJ
	 kXL3s/XYpkeWulZv93H6h+H7rNAin8K6eZC2T6++C6eN4m0SVSKMn9DBbEMbSak+xJlbb
	 hFSnOB0DS/2Ui900GSUNC65S7NQzWL8azHIRvobvlr/xM6XGnD50FL1ZabvAm8PfSvNqb
	 1f0pkzzrmRF2uoaOv08omtXntU/2sCAAlQnZj6OjpkN5Xec8dRAI8sK1qiJSCjcGDOlC7
	 lXmhi9rAEjXxsWjgRpXkcausockcNqs29jX8UiFVBaSCBqmdf9CmSZmZqs4x9Wfrn6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GSDu1Amx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 543AF606A31A
	for <linux-sound@vger.kernel.org>; Wed, 23 Dec 2026 23:35:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GSDu1Amx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DEE581F000DA;
	Wed, 23 Dec 2026 23:35:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798068913;
	bh=fQCL93i03MKPIUqhNH5R8hgYmHh/mgXl1hulKEmKMik=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=GSDu1AmxAsuCnBT68CzGcsQh2DguGICv4FJvYe98063VPHgV6uhMS9QgaEgsfhDMa
	 u9fha7fkZ//dzov8IC0RHOJQvkrONdqzFiIbPc93Slx4/1gp1+JlGBevo/CTgRuARc
	 h9teo7mYjFtPT0wQjIFJ+O1fSqvaO5aGpLkHE0moL32aErDz7QlqVpxVwU6Ko/47pK
	 kcW1xvh7T+FrQUztp/5zc5sSPoKUGnzdDQGfr25ZaDoGUD9jstIPSiXN2d0xi4dnU2
	 bzfBG3PWtJ70jGDkktJqpNSnm2xUthxM7z/KxfhaKAGnkhKCx6U8INHnEiLEfyDtiC
	 C3aqy0BMhtfYQ==
Message-ID: <sashiko-outbox-286655@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 5/5] ASoC: Intel: cht_rt5677: Sequence headset keys
 with codec bias
Reply-To: sashiko-reviews@lists.linux.dev
To: "Maurizio Casciano" <mauriziocasciano7@gmail.com>, linux-sound@vger.kernel.org
In-Reply-To: <20261223232038.1335323-6-mauriziocasciano7@gmail.com>
References: <20261223232038.1335323-1-mauriziocasciano7@gmail.com>
 <20261223232038.1335323-6-mauriziocasciano7@gmail.com>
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
Date: Wed, 23 Dec 2026 23:35:12 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ASoC: Intel: cht_rt5677: missing suspend_pre skips TS3A227E
  quiesce on SST
--

commit 1d02dee5fb32bd026f839585a3e01b368c4c03a4
Author: Maurizio Casciano <mauriziocasciano7@gmail.com>

ASoC: Intel: cht_rt5677: Sequence headset keys with codec bias

This commit connects TS3A227E headset button detection to the RT5677
microphone bias supply and adds jack pause/resume handling across
suspend, poweroff, and link teardown.

> diff --git a/sound/soc/intel/boards/cht_rt5677.c b/sound/soc/intel/boards=
/cht_rt5677.c
> index 48b5630468968..88775e8b075e6 100644
> --- a/sound/soc/intel/boards/cht_rt5677.c
> +++ b/sound/soc/intel/boards/cht_rt5677.c

[ ... ]

> @@ -426,6 +516,8 @@ static const struct snd_soc_card cht_rt5677_card =3D {
>  	.owner =3D THIS_MODULE,
>  	.num_links =3D ARRAY_SIZE(cht_rt5677_dailink),
>  	.num_aux_devs =3D 1,
> +	.late_probe =3D cht_rt5677_connect_jack,
> +	.resume_post =3D cht_rt5677_resume_post,
>  	.dapm_widgets =3D cht_rt5677_widgets,
>  	.num_dapm_widgets =3D ARRAY_SIZE(cht_rt5677_widgets),
>  	.dapm_routes =3D cht_rt5677_map,

[Severity: Medium]
Does omitting .suspend_pre here skip quiescing the TS3A227E when
suspending under legacy Atom SST?

On legacy SST, sst_soc_prepare() calls snd_soc_suspend() and
snd_soc_poweroff() directly during PM prepare, bypassing cht_rt5677_pm.
Without .suspend_pre, DAPM drops MICBIAS1 and RT5677 suspends while
TS3A227E is still active, racing its IRQs and bias checks with suspend.

Wiring .suspend_pre =3D cht_rt5677_suspend_pre would cover the SST path
and stay a no-op after cht_rt5677_quiesce() on SOF, since
ts3a227e_pause_jack() returns early when already paused.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223232038.1335=
323-1-mauriziocasciano7@gmail.com?part=3D5
