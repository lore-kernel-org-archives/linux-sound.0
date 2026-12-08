Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796730209;
	b=j1Inl+cMzd4zKdr4FRTf0kEognbgUbk99pmeVLXWW4U9n7AUSgXa20FrF2ZxJORzFE6h
	 XILFgLCKxQhuc/YxBk+Itss47jj/hzKKiHKJXWUDrqiBD31eElqZLJSBfSyfToNu84cvC
	 ujGtZ1DKD8Po9PSnQz60TotJrl5FURQRnxGhQVeZaeyzjfkCj/1EWIHdq71kBk2pjAHBK
	 mcgRE51oJSmAbgvyQ7dmH7YyUu+atzzbfgEj0RjowXC+nU8qiHdP3/sTHj4TUBVGze/Kv
	 YBGrsuEDd2Ml3mp/0LOmd2JrK+FViqVBX3Y0hm0bxlvuNX55HJ16q5+gdA8IMjoVZCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796730209;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=NEX7H81gEsc6P1b70+bjrUUV9H8I+9x3QSHCFw9JzvQ=;
	b=mMbHhn9tV2CyyRGPkX7C3zTMlOBVHABf3NO4aOD/ItYqiiUcpjccXIvSEZE4nssENF82
	 5hAsLw+IuZiAtisuuBGNEr/ReYwcSNOvxDE/ZGxcLy7J6Qf+W7l90Qqklk2zoqMdt54zc
	 w9CJMCV1KvdliUg4hYT+Fvk2SgxAIi3JMnISltNmhTNmfjxh7qnhMXybf5lsa4cQgOUPu
	 /955ZDpaSKcx3+3UBzIVMUStl4qqb+tN9kEzp7d9FOyDuO0tx9Ya0AjeZ/titaWeKJ8pJ
	 xP07DFetCpEi8MUcOE5r3o8FsycWAcBbKQvFNeDMraRg9RnwmhnNH+dfvV2Ubx1roVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JRtBoYbR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F456606A31D
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 11:43:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JRtBoYbR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 36C0D1F0092B;
	Tue,  8 Dec 2026 11:43:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796730209;
	bh=NEX7H81gEsc6P1b70+bjrUUV9H8I+9x3QSHCFw9JzvQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JRtBoYbRU58QPdYEqxfVJqcVjiBs0jGIcFK7MeejWdmuFYvG2CKGLHK2pGgmkT/eN
	 ByIuRZ+XaUOdkmKlheGGNbUkSIpJ0LyqnRc2OuVEtU1uwSmILQ5tGkAJ5zBFxi4PKj
	 iMYsCPPvS7QkYEapxLaAdQvHoNS1rjTgY0UKdjY2z8rgNwAyYmiHd5Nu2dO3LHDzM+
	 jxK9CJgbmImszNS1PZjX6iRfeFGPJ2JI2dN5xRJE72fPxC1yeTCmdyz6ODZgnu7ulx
	 BqsWQh+aWflJOqcIc7nS6vuTtBK4KRcbYkwcSe45jbWX+k5ajn59c/4wpf5vu50YqZ
	 Bq8yBH8UQrc6g==
Message-ID: <sashiko-outbox-256313@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/4] ASoC: Intel: bytcht_cx2072x: Disable jack detection
 on exit
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wong Steve" <shyckless@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261208111717.1433-2-shyckless@gmail.com>
References: <20261208111717.1433-1-shyckless@gmail.com>
 <20261208111717.1433-2-shyckless@gmail.com>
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
Date: Tue, 08 Dec 2026 11:43:28 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] ASoC: bytcht_cx2072x_exit() leaves cx2072x jack GPIO active,
  UAF on unbind
--

commit c068449e92f85e558d5bd408033f1f9b8e308f5e
Author: Suyuan Wang <stevewong@hust.edu.cn>

ASoC: Intel: bytcht_cx2072x: Disable jack detection on exit

This commit adds a byt_cht_cx2072x_exit() callback to the SSP2-Codec DAI
link that calls snd_soc_component_set_jack(codec, NULL, NULL) to disable
jack detection on card unbind.

> diff --git a/sound/soc/intel/boards/bytcht_cx2072x.c b/sound/soc/intel/bo=
ards/bytcht_cx2072x.c
> index 0a7e6d2e37cb0..ca7442fa5cfe5 100644
> --- a/sound/soc/intel/boards/bytcht_cx2072x.c
> +++ b/sound/soc/intel/boards/bytcht_cx2072x.c
> @@ -103,6 +103,13 @@ static int byt_cht_cx2072x_init(struct snd_soc_pcm_r=
untime *rtd)
>  	return 0;
>  }
> =20
> +static void byt_cht_cx2072x_exit(struct snd_soc_pcm_runtime *rtd)
> +{
> +	struct snd_soc_component *codec =3D snd_soc_rtd_to_codec(rtd, 0)->compo=
nent;
> +
> +	snd_soc_component_set_jack(codec, NULL, NULL);
> +}
> +

[Severity: High]
Does calling snd_soc_component_set_jack(codec, NULL, NULL) actually stop
the jack GPIO from reporting to byt_cht_cx2072x_headset?

In cx2072x_set_jack(), a NULL jack only disables the codec registers and
never releases cx2072x->jack_gpio:

sound/soc/codecs/cx2072x.c:cx2072x_set_jack() {
    ...
	if (!jack) {
		cx2072x_disable_jack_detect(codec);
		return 0;
	}
    ...
}

On machine-driver unbind, devm_snd_soc_card_bind_release() runs before
jack_devres_free_gpios() due to LIFO devres order on card->dev.  This
frees byt_cht_cx2072x_headset.jack before freeing the jack GPIO, leaving
a use-after-free window if gpio_work or the shared IRQ runs.

Unbinding the cx2072x I2C device triggers snd_soc_card_unbind() without
unbinding card->dev, so jack_devres_free_gpios() never runs.  The freed
cx2072x_priv (embedding jack_gpio) then remains referenced by a live IRQ,
PM notifier, and delayed work.

Also, cx2072x_disable_jack_detect() does not hold cx2072x->lock, so an
in-flight cx2072x_jack_status_check() can re-enable
CX2072X_UM_INTERRUPT_CRTL_E after exit.

Neither cx2072x_set_jack(NULL) nor jack_free_gpios() clears
cx2072x->jack_gpio.gpiod_dev, so rebinding bytcht_cx2072x while cx2072x
stays bound skips snd_soc_jack_add_gpios() and breaks jack detection.

This needs a companion change in cx2072x_set_jack() to call
snd_soc_jack_free_gpios(), clear jack_gpio.gpiod_dev, and disable jack
interrupts under cx2072x->lock when jack is NULL.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208111717.1433=
-1-shyckless@gmail.com?part=3D1
