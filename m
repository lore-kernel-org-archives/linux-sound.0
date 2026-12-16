Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429831;
	b=AWj1vjIsID+8H7RWpJ90jQLLDhMb1LFiFbzJhgyjsha81BJdXAnehjMJnZVJ7bcpIp7q
	 DLYDRPSDYSvyPLWTtpzUs7vdmAc0igFXw22rYr+1GuWuZainYN2GqDFevH4hFcm0FIYnV
	 RB2UdFgv33G+LSMFrIngC6NrUZgTG84FznkpHYsh/mE8X1awhQtQscgazjWtuc2WgAF7R
	 Hfr2AZy3lQNkCTuKIQ4w144fQsgwMplKvZ6KoKZz4EUNEtVoPm/3jfilM20eG4Yk87aqp
	 XqqEACYSjzGcMaXBKGjEEWloHLdB64P+z4/A9pLQq9mqh4Q3otDbzV7f00Ya/1quT0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429831;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Ob5I9vo/RNvOdnT1egeaHLTAhL0nsJX0foTQJSdWlq8=;
	b=d4bk5EP00k3ixRnpKQhLwEmaZHOkjRmVzoEVtp/EQCVw+2F7q2E5GqA8TmA6wCPyBmng
	 4ThCGFa8mLW4i7rR5XhtDY9qHUhDRVYwAQw5ihkbakeMj/fJpuGeK3ljy0dS6jp3g0hyw
	 srZocU8MUJJXFZ2+Hg63KNqZFyVld2aiBWsy1IwotgvZaPeEl7DlQFLcmfTVbLrp9B+sp
	 TIfj/gTMTPll8rFwXtV/OkIB2tCe1wATdN/+frMlu5IafAoyena7X33NR61h00p1R/VmM
	 XSs5hmT/vlZJnuKLjmzFBkAor8edGo5+PPx9gftEjdZWUjF5t01IeR13dpT4hc5djkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SW+jWEuh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DDC5606A320
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 14:03:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SW+jWEuh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 22C801F00936;
	Wed, 16 Dec 2026 14:03:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797429831;
	bh=Ob5I9vo/RNvOdnT1egeaHLTAhL0nsJX0foTQJSdWlq8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SW+jWEuh4fM9TIsPBENn2V/n9NR7qrnu/tGu6o8cYQI7BXAsuEoN9gSiC5sOkCTm7
	 Za0dAp3n/7WQ1quLMlvOKOXHmowTnmJQkrI02Xd39vufP2zyORuGocYH51IaWnOGUP
	 Y6CN5ERH/I17ypOYMLvZ+4TpLCWniDoabllvwB/D+DtBAu8/2TyjVR3haBO+g68Ieg
	 UCBF0v7TzAXQjESA6QuLxij9m6MCQwXJY4wr0e+4Aq2Eu/bV62s7w8qWexI4UwWFjI
	 1k/Zg38dp1z+GS28duSqN8Jk35ebUl4TE7mbTXPmfJ/cTCMNQQJZjlvebZa0NdnBRo
	 q9CvZfGjnAFSw==
Message-ID: <sashiko-outbox-273150@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ASoC: mediatek: mt8195: Release legacy codec node
 references
Reply-To: sashiko-reviews@lists.linux.dev
To: "Minwoo Choi" <binast.c@proton.me>
Cc: =?utf-8?b?bGludXgtc291bmRAdmdlci5rZXJuZWwub3Jn?= <linux-sound@vger.kernel.org>
In-Reply-To: <do51ynm5yYBKv4mcvTDlUX5I--tlxWLc2YU_y7i8VharMpCjqYl1Y6YzXWp-Xlo-vhMxnQYTL3DePkJsOTbCxDvQmPW9Mai5Gfs6nLX-0q4=@proton.me>
References: <do51ynm5yYBKv4mcvTDlUX5I--tlxWLc2YU_y7i8VharMpCjqYl1Y6YzXWp-Xlo-vhMxnQYTL3DePkJsOTbCxDvQmPW9Mai5Gfs6nLX-0q4=@proton.me>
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
Date: Wed, 16 Dec 2026 14:03:50 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ASoC: mediatek: mt8195_legacy_put_nodes() leaves stale static
  of_node ptrs
- [Low] ASoC: mediatek: mt8195: missing Fixes tag for codec_node
  reference leak
--

commit 14940f9988af5de795962697c321899239fb4650
Author: Minwoo Choi <binast.c@proton.me>

> ASoC: mediatek: mt8195: Release legacy codec node references
>
> The legacy MT8195 sound card probe obtains codec, DP, and HDMI OF nodes
> but never drops their references. Keep the references while the DAI
> links can be used for a deferred card bind, then release them after
> the device-managed card is unregistered.
>
> Register one device-managed cleanup action for the three nodes. This
> also releases them if card registration fails.
>
> An x86_64 QEMU KUnit test ran the legacy probe with synthetic nodes.
> Each node's put count changed from zero to one at devres cleanup.
>
> OpenAI Codex assisted with source analysis, code and commit-message
> drafting, and KUnit test preparation. KUnit was run in QEMU.
>
> Fixes: 6718e1ed93cc ("ASoC: mediatek: mt8195: Migrate to mtk_soundcard_co=
mmon_probe")
>
> Signed-off-by: Minwoo Choi <binast.c@proton.me>

[Severity: Low]
Commit e70b8dd26711 ("ASoC: mediatek: mt8195: Remove afe-dai component and
rework codec link") originally introduced the codec_node lookups without a
matching of_node_put(), while commit 6718e1ed93cc ("ASoC: mediatek: mt8195:
Migrate to mtk_soundcard_common_probe") moved them and introduced the
dp_node and hdmi_node leaks.  Should this also include:

  Fixes: e70b8dd26711 ("ASoC: mediatek: mt8195: Remove afe-dai component an=
d rework codec link")

> diff --git a/sound/soc/mediatek/mt8195/mt8195-mt6359.c b/sound/soc/mediat=
ek/mt8195/mt8195-mt6359.c
> index 0040787df22fd..90ed77a95b8d4 100644
> --- a/sound/soc/mediatek/mt8195/mt8195-mt6359.c
> +++ b/sound/soc/mediatek/mt8195/mt8195-mt6359.c
> @@ -1272,16 +1272,36 @@ static int mt8195_dai_link_fixup(struct snd_soc_p=
cm_runtime *rtd,
>  	return ret;
>  }
> =20
> +struct mt8195_legacy_node_refs {
> +	struct device_node *codec;
> +	struct device_node *dp;
> +	struct device_node *hdmi;
> +};
> +
> +static void mt8195_legacy_put_nodes(void *data)
> +{
> +	struct mt8195_legacy_node_refs *refs =3D data;
> +
> +	of_node_put(refs->codec);
> +	of_node_put(refs->dp);
> +	of_node_put(refs->hdmi);
> +}

[Severity: Medium]
Does mt8195_legacy_put_nodes() leave stale of_node pointers in the static
dai_link->codecs arrays?

mt8195_mt6359_legacy_probe() mutates the file-scope static COMP_DUMMY()
codec arrays for DPTX_BE, ETDM3_OUT_BE, ETDM1_OUT_BE, and ETDM2_IN_BE,
setting codecs->of_node and clearing codecs->name to NULL.  Dropping the
references on unbind or probe failure leaves those pointers behind.

If a later non-legacy probe omits any of those links from DT,
clean_card_reference() -> snd_soc_of_put_dai_link_codecs() calls
of_node_put() again on each stale of_node (twice for codec_node), causing
refcount underflow and use-after-free under CONFIG_OF_DYNAMIC.

A later legacy probe with a missing node also skips resetting
dai_link->codecs, so snd_soc_is_matching_component() matches against the
released pointer instead of falling back to the dummy codec.  Restoring
the COMP_DUMMY() fields on cleanup would avoid leaving stale state.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/do51ynm5yYBKv4mcvTD=
lUX5I--tlxWLc2YU_y7i8VharMpCjqYl1Y6YzXWp-Xlo-vhMxnQYTL3DePkJsOTbCxDvQmPW9Ma=
i5Gfs6nLX-0q4=3D@proton.me?part=3D1
