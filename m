Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797212770;
	b=Uad0h1wI5Toyh0n0si1sX1aENnvDVTuQcARluQP+YlJwO9Oa/kxyJkytQBQTFE0ANBB+
	 4vpyoZRG/iYQJeOncNJYjOmlt2V2EOGc+SgzBU4r+Aafggelju81F2+lz8h9cggs+eltc
	 EMYMAancG5DXnh1cxgU50C0I3JLgcpi/ODCfSugUQ2l/tJkqTgtLdDuYGleic/NlHQQVm
	 F5tgCB5sm21SAVWXNQ2Vo+H29GHQuSb1FdyCHCKL8jllsFkWkqdTyvYpheTZsRO86TSwX
	 vKkgKD33zDUyT1PKz716kkTDueTi2x+25aGJ5IWWJJmI56+AfdgMJKsur3WxIUYgdZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797212770;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=M90HG+O68NDJ7YDpjYxnG/CrqvGAkSobrErq+gCXIsc=;
	b=EvH6G0iXMNDZMHArN6tUC+fcIqzeq0D3aOmLZ2o/22nCAG7RE9HB1fqrdSKpXXZUvFZY
	 voszxGBxoccNLlsK6WnvFdYIIslxSKl3sq6wvQcA9EtGvMbhH6MKhrF1/7N6WieDCH2Ue
	 MLmhER2kcExrI8odwzAc6FU7EM8Fv58kzJAZYpHauYD9t3Rq4NP2vPq0jScc1433QwYsw
	 Gd3PVesiv9LHqzhcXQrooFKwAyiob0fuuwKqZlfObO8BbWZfSVCQoENwO/bCWNuAKWnF+
	 dlKvRqLvsSZtyWae0plVEt5FeZjhDZBLK0FvdxIR8JCBuZ4mR151wOPgvPQmVoo6ZIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q9MjXbNm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 376C2606A31D
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 01:46:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q9MjXbNm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB5871F01563;
	Mon, 14 Dec 2026 01:46:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797212769;
	bh=M90HG+O68NDJ7YDpjYxnG/CrqvGAkSobrErq+gCXIsc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Q9MjXbNmwX2h3FsqsBb/DO6z1Yyr2MCWbfir9PnfczHXLqIecrnlFIJwtF8VdJ4+g
	 Bju5Di0nL/jMC7EBOYX7ZMlMY8VQRMppqG/nlmyLBCVyzmhYopsF2xDiMhQPZWydte
	 b0NReQfWQzZdZvY4cYKUOGdfNBXg6K1fhrRZkYP5afdC9ulU/hoO0JyvnTgNag2SZ7
	 1EbtT4uQWVUVx3nn51sC8MEtDMYd8gF2bboysuZKe0ByfauDepmc3cEftcVWy6/hMO
	 3DDsXlHK2NQOIcM/RnaI84FxiAQoLv6sA/TDm/t+Im7Yz46LuFyMIu2Bz1rcNfbXv6
	 kqj8zdbO81fnw==
Message-ID: <sashiko-outbox-267614@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 01/23] ASoC: ma5311: don't use
 snd_soc_dpcm_mutex_lock()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kuninori Morimoto" <kuninori.morimoto.gx@renesas.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <87y09sbqaq.wl-kuninori.morimoto.gx@renesas.com>
References: <87zeu8bqc0.wl-kuninori.morimoto.gx@renesas.com>
 <87y09sbqaq.wl-kuninori.morimoto.gx@renesas.com>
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
Date: Mon, 14 Dec 2026 01:46:09 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ASoC: ma5311: removing dpcm lock races reset with PCM/DAI
  callbacks
--

commit 917ea91520254d81c74c3994780e39ddb5230410
Author: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>

ASoC: ma5311: don't use snd_soc_dpcm_mutex_lock()

This commit removes the snd_soc_dpcm_mutex_lock() and
snd_soc_dpcm_mutex_unlock() calls from ma5311_reset_control_put().

> diff --git a/sound/soc/codecs/ma5311.c b/sound/soc/codecs/ma5311.c
> index d548fcd0267b4..0cc683177282f 100644
> --- a/sound/soc/codecs/ma5311.c
> +++ b/sound/soc/codecs/ma5311.c
> @@ -835,7 +835,6 @@ static int ma5311_reset_control_put(struct snd_kcontr=
ol *kcontrol,
>  	if (!slot_control)
>  		return -ENOENT;
> =20
> -	snd_soc_dpcm_mutex_lock(component->card);
>  	snd_soc_dapm_mutex_lock(dapm);
> =20
>  	if (ma5311->amp_power_status || ma5311->adc_power_status) {

[Severity: Medium]
Does removing snd_soc_dpcm_mutex_lock() allow ma5311_reset_control_put()
to race with PCM open and DAI configuration callbacks?

snd_soc_component_active() reads component->active, which ASoC updates
under card->pcm_mutex rather than dapm_mutex.  Without card->pcm_mutex,
a PCM stream can open and configure the DAI during the >100 ms GPIO
reset window before snd_soc_dapm_update_dai() takes dapm_mutex:

CPU0                              CPU1
ma5311_reset_control_put()
  snd_soc_dapm_mutex_lock()
  snd_soc_component_active() =3D=3D 0
  gpiod_set_value_cansleep(..., 1)
  msleep(50)
                                  soc_pcm_open()
                                    snd_soc_dpcm_mutex_lock()
                                    snd_soc_runtime_activate()
                                  soc_pcm_hw_params()
                                    ma5311_dai_hw_params()
                                      ma5311_setup_pll() <-- chip in reset
  gpiod_set_value_cansleep(..., 0)
  msleep(50)
  ma5311_reset()
    ma5311_restore_dai_config()   <-- races with dai_* updates

ma5311_dai_hw_params() and ma5311_setup_pll() ignore regmap write
errors while REGCACHE_FLAT updates the cache before I2C transfer, so
writes during reset silently diverge regcache from hardware and record
a stale ma5311->last_bclk.

Concurrent updates to ma5311->dai_* also race with
ma5311_restore_dai_config(), leaving an active stream with inconsistent
or wiped DAI and PLL registers.

If codec drivers should not take card->pcm_mutex directly, ma5311 needs
its own mutex and stream-active tracking across its DAI callbacks and
ma5311_reset_control_put().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/87zeu8bqc0.wl-kunin=
ori.morimoto.gx@renesas.com?part=3D1
