Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796656004;
	b=P+2N6RAe3MQjrOgc8kuJ7VfRselnEEhwkELyHwHabZdGbujMHfO29HxZmKJD3o1VPSCm
	 4LKAXymQxjFlcEngYRA8/zhywWmnvKI9dL/9B3u8Aom7bE7ja1ehsp+zCeLwNZAZb35GM
	 +eRIYS6v3ddI7KnxJdFNUo/FECB+wC4YkQWG7irs5NTdlwcKue5IyovM6kZV1chBsPncQ
	 t5bNcGCTGl8sCpPP3Glihz7xgsurQN1k84Hg2fTLQNMfKcn0lCXWdDaOoWU6qz+EaKZAT
	 +x8bhBmYsgLSn415wnB0lMRl8y4kNVJfLRCwBmgk0gAuGhUHm35klhennkcaH+yz84g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796656004;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=f1jSPnacz9Om9Cp3K5gibqCQa+0qSzzBBtNUb6Z/9sg=;
	b=PbuEtEYCm+Iwc1t3SLCaJty8k5Le6e7nOzTVlMc7POL7Yn25WzlNey/qjatT3aA/aP6F
	 u9D7HRVIKXEDxYfcWUJP/O9eyu+S/g7Y6zcPp6rhmKBxBY55HCkHOMhv7wSa06Rn2LAuD
	 rlPImMEEpM0S44SSuHzOLr6SzZI5NfY20rxm+vP347EbjRfT+/6ipaJ6NZEDbTYbDlWo+
	 A3cbsetW8rWBEf6dmCF3em+2/5wuJ8JtevtcMXuh3OCOjydhZRNetSxNTW+QjZExLBmDW
	 zEpHzh7RsBg4JF/BQOxhzMITG91kruIYkJPiEDJvsurzB+hny8ZyTm+Ax8li6YZ+snw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fUENF51x;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 288DA606A690
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 15:06:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fUENF51x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA3B71F00A12;
	Mon,  7 Dec 2026 15:06:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796656003;
	bh=f1jSPnacz9Om9Cp3K5gibqCQa+0qSzzBBtNUb6Z/9sg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fUENF51xFLWXEVXMWLiFjbOSNlXvxC8IWkpOXVyuc/S93qeIGT5dX7LjZEd0xoiuG
	 +lbuuS99AV4TMrz8qpi/+8s8+AvzhFFSxTItTxC/YDYNuliZl1KPwAe5HclFoa1Q0r
	 OFjbPEVq2JoxpZFjTHZoHr/8iCxdFlL722XXcrY3IR775vBAwjBPy3kvPBHu6dRKjk
	 9BaAYvGKjg2eZOd8mUpdy1kY5du5Z5l0zq47hpT4jGQgmSDa2ntx0nyrx3yvMLRKGJ
	 i12JXFkgYcAxc8HpMTLjeXTHRQQYH0K4R2cumMp/5mpvg4fFnIzK54cZcLZHDxVVsZ
	 Tmn8clqSj3kyQ==
Message-ID: <sashiko-outbox-254317@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] ASoC: arizona: Disable jack detection when the
 component is removed
Reply-To: sashiko-reviews@lists.linux.dev
To: "Suyuan Wang" <shyckless@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261207-arizona-jack-remove-v2-2-1b6e02205b07@gmail.com>
References: <20261207-arizona-jack-remove-v2-0-1b6e02205b07@gmail.com>
 <20261207-arizona-jack-remove-v2-2-1b6e02205b07@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 15:06:43 +0000
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ASoC: arizona: arizona_jack_disable_jack_detect() skips
  runtime PM resume
- [Low] ASoC: arizona-jack: arizona_jack_disable_jack_detect() skips rev
  A 0x294 reset
--

commit a93edd1f1cbfde58a941721af6f566c86ee5ca33
Author: Suyuan Wang <stevewong@hust.edu.cn>

ASoC: arizona: Disable jack detection when the component is removed

This commit calls arizona_jack_set_jack(component, NULL, NULL) in the
component_remove callbacks of wm5102, wm5110, wm8997, and wm8998, and
switches their component registration from devm to explicit
snd_soc_register_component() and snd_soc_unregister_component() calls.

> diff --git a/sound/soc/codecs/wm5102.c b/sound/soc/codecs/wm5102.c
> index b52f1d30c3c05..38156a511f38f 100644
> --- a/sound/soc/codecs/wm5102.c
> +++ b/sound/soc/codecs/wm5102.c
> @@ -1982,6 +1982,8 @@ static void wm5102_component_remove(struct snd_soc_=
component *component)
>  {
>  	struct wm5102_priv *priv =3D snd_soc_component_get_drvdata(component);
> =20
> +	arizona_jack_set_jack(component, NULL, NULL);
> +
>  	wm_adsp2_component_remove(&priv->core.adsp[0], component);
> =20
>  	priv->core.arizona->dapm =3D NULL;

[Severity: Medium]
Can arizona_jack_disable_jack_detect() run while arizona->dev is
runtime-suspended in cache-only AoD mode?

When the sound card is unbound while audio is idle, arizona_runtime_suspend=
()
has already put arizona->regmap into cache-only mode, and unbinding the card
does not resume arizona->dev.  The Arizona AoD regmap_irq_chip descriptors =
do
not set runtime_pm =3D true either.

Unlike arizona_jack_enable_jack_detect(), arizona_jack_disable_jack_detect()
never takes a runtime PM reference on arizona->dev, and even drops the MICD
PM reference before clearing ARIZONA_MICD_CLAMP_CONTROL and ARIZONA_JD1_ENA.

As a result, clearing IRQ wakes, freeing the jack IRQs, and clearing
ARIZONA_JD1_ENA only hit the regmap cache.  Hardware jack detection and AoD
wakeups stay armed, and the parent MFD stays powered in AoD mode instead of
powering off.  The same applies to wm5110, wm8997, and wm8998.

Resuming arizona->dev in arizona_jack_disable_jack_detect() (handling -EACC=
ES
when arizona_dev_exit() has already disabled runtime PM) would flush these
writes to hardware and let runtime suspend power the chip off.

[Severity: Low]
Does calling arizona_jack_disable_jack_detect() on wm5102 rev A leave test
register 0x294 set to 0x0 when MICD is active at teardown?

When a headset is plugged in on wm5102 rev A (info->micd_reva set),
arizona_start_mic() writes 0x0 to register 0x294 and enables
ARIZONA_MICD_ENA, while arizona_stop_mic() normally restores 0x294 to 0x2.

On card or codec unbind, arizona_jack_disable_jack_detect() clears
ARIZONA_MICD_ENA directly without restoring register 0x294, leaving the
workaround active if the MFD does not fully power off.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-arizona-ja=
ck-remove-v2-0-1b6e02205b07@gmail.com?part=3D2
