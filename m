Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916050;
	b=BCJIB4NYoFWqopc/w1KaRTzGfi4eRsBHiSdiIsk/dVL0rAhYB09l8Ncyo+Fxh+bR1cqj
	 J7mlqCr41YkcedXjFEj9bdA2xkgICO8oa1pFKkJOmW3DriewwYD1ULSyWT3kQwKZMiFO7
	 dr6fx3DoKQ0086YKVHNs/WfghpebyuQZtHd9ziFtE471fERcT8mXS2OC8FpiEJyj84ngO
	 03u/D/JgPFIWRzNV3g+yj4S7qCuwf3robkYtY5SIlptc04pKQVu4KusZDiiHlrQeBRWjf
	 S2wh6SAQW2adKObFj8J4Bk/cMMAxczVGm41hQUEIR5bo+cCiqOp9H3mY3rFhOZRtKfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916050;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=MU/wTRVcWi5dvuiFk62JErXoyaDG/TmOiuYPI45KLPs=;
	b=PUSHHFeCVMJbpB84R1ex06dcQTb6lMtdfppFwxxKvWbEbsnkM1OAv1x6W9pygLaNMzBi
	 0fgEMszhHu8TrltE2C+yweCOeLgtXjZaQeohO81acFXg2m/gPN2X+5df7nB+UpGqoYQir
	 bloyhTkn13rjNcmBfAJKq566+IyPOAv6XhRLDJcKgV9yPVmJZZcDeCX/ddekssky46Y0v
	 hMANwodW41VbLW13F4J55Mtpd5wV4ddR0PLuoehgP0CUY8DDHlI7Tb61FjVWFumKoHabu
	 P1QEZhBIitqgGtOE2Z0qa5cFQ8tUJHT2xwtqFen3D5IlMYpIWpPjZkp2maWrHh5O0ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DLgzALSZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9102A606A31A;
	Thu, 10 Dec 2026 15:20:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DLgzALSZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3BD671F00936;
	Thu, 10 Dec 2026 15:20:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796916050;
	bh=MU/wTRVcWi5dvuiFk62JErXoyaDG/TmOiuYPI45KLPs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DLgzALSZ4fDNhjRV+Bxcf6TDqp82nGKmn3zTEfSwq1BWtkxqAoUHJmBR9YFBeq0xk
	 zRSuxYihQbDW1G47HoGrH2AtLuZHtUdQKZNv25XzDbhQIrIZDf/iCDSRkHKktgwoV9
	 YoXQ4l4TDLy73bspOrJwZwPlCkxDv4P57DVs4FejYgMBn84H/XGMvn8LWp2uOZaTGN
	 pB2tvOsPfLp6XHh+g1CM38hNpKWMhvhGYsJ89/88rYqqpxXM+0zywBuqFlG91LLzUD
	 I2upT5/TqeCprrx7jn3G8cK/Qo7nOKg0A3XVe2NDl1kT/qTsUg2y87S9CpJkzNXUqd
	 4LMWD8+RrBE1w==
Message-ID: <sashiko-outbox-261429@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 03/14] ASoC: qcom: sc8280xp: cleanup the WCD headset
 jack on lpass-cpu links exit
Reply-To: sashiko-reviews@lists.linux.dev
To: "Neil Armstrong" <neil.armstrong@linaro.org>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261210-topic-sm8650-lpass-cpu-fixes-v1-3-b90ed214e5f3@linaro.org>
References: <20261210-topic-sm8650-lpass-cpu-fixes-v1-0-b90ed214e5f3@linaro.org>
 <20261210-topic-sm8650-lpass-cpu-fixes-v1-3-b90ed214e5f3@linaro.org>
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
Date: Thu, 10 Dec 2026 15:20:49 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] ASoC: qcom: undefined qcom_snd_is_wcd_jack_link() breaks build
--

commit 00271626a41bb0660d1d9211151362a476464d15
Author: Neil Armstrong <neil.armstrong@linaro.org>

ASoC: qcom: sc8280xp: cleanup the WCD headset jack on lpass-cpu links exit

This commit adds an exit callback for the lpass-cpu links in the sc8280xp
machine driver to detach the WCD headset jack and reset jack_setup via
qcom_snd_wcd_jack_cleanup().

> diff --git a/sound/soc/qcom/sc8280xp.c b/sound/soc/qcom/sc8280xp.c
> index e6c95ff3e829c..ac3a807562c7b 100644
> --- a/sound/soc/qcom/sc8280xp.c
> +++ b/sound/soc/qcom/sc8280xp.c
> @@ -638,6 +638,14 @@ static int sc8280xp_lpass_snd_hw_params(struct snd_p=
cm_substream *substream,
>  	return 0;
>  }
> =20
> +static void sc8280xp_lpass_snd_exit(struct snd_soc_pcm_runtime *rtd)
> +{
> +	struct sc8280xp_snd_data *data =3D snd_soc_card_get_drvdata(rtd->card);
> +
> +	if (data->priv->wcd_jack)
> +		qcom_snd_wcd_jack_cleanup(rtd, &data->jack_setup);
> +}

[Severity: High]
Does qcom_snd_wcd_jack_cleanup() fail to compile because
qcom_snd_is_wcd_jack_link() is undefined?

qcom_snd_wcd_jack_cleanup(), added in commit "ASoC: qcom: sc8280xp:
cleanup the WCD headset jack on exit", calls qcom_snd_is_wcd_jack_link():

sound/soc/qcom/common.c:qcom_snd_wcd_jack_cleanup() {
	if (qcom_snd_is_wcd_jack_link(rtd))
		qcom_snd_headset_jack_cleanup(rtd);

	*jack_setup =3D false;
}

qcom_snd_is_wcd_jack_link() is neither declared nor defined anywhere in
the tree, so building sound/soc/qcom/common.c fails for any config with
CONFIG_SND_SOC_QCOM_COMMON enabled.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-topic-sm86=
50-lpass-cpu-fixes-v1-0-b90ed214e5f3@linaro.org?part=3D3
