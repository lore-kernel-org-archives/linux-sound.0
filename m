Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797994245;
	b=VYMcujxGtlGdM7GqtLawTJKLv1occ3gV04IbFS3n9VJpfQpYhm0xoPKanfjecWHD7vkm
	 0jk+f0PayU5Rz2F972+CpVjPD1Q76fa8d0CzLYEyxNtMrdPh7vsaQuujvUKDNz8oe2XTP
	 vRuwmopkpcYl25HfFsPeSJ7Q+qcEElps6VbWCRACkKpqehAxlpI4OJAKxYjO+Zam0pVl9
	 YWF9Fa0DnXHWcZHDJKukytl/zMmdoDZ1fl+JBeINiW7m7ES+uxVxh33x4gKJyt4najbsi
	 nn90sQBWeQjDiVCmW4SbTq0814YPH6JpU5UI/aH4tIx3ta0KduD0W5128kz4Mlq207g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797994245;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IV/Bx0S4Iuyqqv1ZWUda7dGpSmrcHECwhp97z8wewak=;
	b=StR0ZzdFUnUA0BAtwz3lJOz1W10Dmw7yDSfwZOAcPeybn/vMzifJVoumR0mq3ZhjyXmI
	 kPLIdKZ0Ziq/4Xtmf7TcqFjc5PAJsMmQRVk19gUQHHJXjStCshUHI76a2Ws4oKZ04cfOP
	 qnIym6ZNb0+9vsDbsgeGLXMIYfjSHL57B8PeALuAKWtxVkJfzfpWiKxOQqHOZ0MB9K2MZ
	 kVe8LX0zOc9ohBjQd4X23lyRaS3w7zwXCU8Wyu9y9jbwcUGH8S2HZm7SoCsbp3C/xckKE
	 EydGf43ulhviyDxK1xgxpsVzjO8yid4g1CtmgchiOo/nldUFFi3AQCdvfQy9MhWqP/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AfxBhtJL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32BCB606A31A
	for <linux-sound@vger.kernel.org>; Wed, 23 Dec 2026 02:50:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AfxBhtJL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A0B531F000D9;
	Wed, 23 Dec 2026 02:50:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797994244;
	bh=IV/Bx0S4Iuyqqv1ZWUda7dGpSmrcHECwhp97z8wewak=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=AfxBhtJLpUCpdpB07L1ZkT0lLbAKa1ExgY0PKkhhryLVVrnw4tih3KD5y1PQBD9BU
	 524SAsAt0XIRB8FC7By/z5itlxvO3pSY5Hijm4xlnH42xRM3Qzx66PSJuv1HpZ9ASA
	 VDXAnmgA/rr0VYlSlxQRK7OSBQqQqYqnp8vwCgcKnUFb5qNvxMycP1MXM6lOw9Hrhw
	 YegcIR5e0+OTYBpqBvGfrUMKWK/QmIsHDZFqFXn4anSqX00UkzhSq6dEZabfF7h1mL
	 vHhmfEhnDASONFIEFc2oZqnJIsn0KLD5Y0RG+F3gBnN7MRj8PyPM/TjasqAPY5IEo1
	 HZio6NmoTtKdg==
Message-ID: <sashiko-outbox-285289@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/4] ASoC: ts3a227e: Check accessory reads before
 reporting jack state
Reply-To: sashiko-reviews@lists.linux.dev
To: "Maurizio Casciano" <mauriziocasciano7@gmail.com>, linux-sound@vger.kernel.org
In-Reply-To: <20261223023842.1652671-2-mauriziocasciano7@gmail.com>
References: <20261223023842.1652671-1-mauriziocasciano7@gmail.com>
 <20261223023842.1652671-2-mauriziocasciano7@gmail.com>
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
Date: Wed, 23 Dec 2026 02:50:44 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ASoC: ts3a227e: probe error unwind leaves INTB unmasked and
  risks jack UAF
--

commit 78e9e9a2d79551c420db963573706facaf14a2f3
Author: Maurizio Casciano <mauriziocasciano7@gmail.com>

ASoC: ts3a227e: Check accessory reads before reporting jack state

This commit checks the regmap_read() return value for
TS3A227E_REG_ACCESSORY_STATUS in ts3a227e_i2c_probe() and
ts3a227e_interrupt(), retrying once on interrupt and failing probe on error.
It also discards key events when the status is invalid or no microphone is
present, and reports accessory changes even if reading the key interrupt
register fails.

> diff --git a/sound/soc/codecs/ts3a227e.c b/sound/soc/codecs/ts3a227e.c
> index dfd16ac19469f..509fe4385e64a 100644
> --- a/sound/soc/codecs/ts3a227e.c
> +++ b/sound/soc/codecs/ts3a227e.c
[ ... ]
> @@ -391,7 +419,9 @@ static int ts3a227e_i2c_probe(struct i2c_client *i2c)
>  			   ADC_COMPLETE_INT_DISABLE);
> =20
>  	/* Read jack status because chip might not trigger interrupt at boot. */
> -	regmap_read(ts3a227e->regmap, TS3A227E_REG_ACCESSORY_STATUS, &acc_reg);
> +	ret =3D regmap_read(ts3a227e->regmap, TS3A227E_REG_ACCESSORY_STATUS, &a=
cc_reg);
> +	if (ret)
> +		return ret;

[Severity: Medium]
Can this error return trigger a use-after-free on ts3a227e->jack if an
interrupt fires during devres teardown?

Earlier in ts3a227e_i2c_probe(), devm_request_threaded_irq() runs before
devm_snd_soc_register_component(), which can synchronously bind a waiting
machine driver and set ts3a227e->jack via ts3a227e_enable_jack_detect().

On error, devres unwinds in reverse order and frees the card's snd_jack and
DAPM context before releasing the interrupt, leaving ts3a227e->jack danglin=
g:

CPU0                                    CPU1
ts3a227e_i2c_probe()
  devm_request_threaded_irq()
  devm_snd_soc_register_component()
    ... -> ts3a227e_enable_jack_detect()
  /* clear INTB_DISABLE */
  regmap_read(ACCESSORY_STATUS) -> err
  devm_component_release()
    ... -> snd_jack_dev_free()
                                        ts3a227e_interrupt()
                                          ts3a227e_jack_report()
                                            snd_soc_jack_report()
                                              <-- use-after-free
  devm_irq_release()

This error path also leaves INTB_DISABLE cleared in
TS3A227E_REG_INTERRUPT_DISABLE after probe fails, so the active-low
open-drain pin can remain asserted on an unbound device.

Moving the initial TS3A227E_REG_ACCESSORY_STATUS read before requesting the
interrupt, registering the component, and clearing INTB_DISABLE would avoid
both issues.

Commit "ASoC: ts3a227e: Allow a codec to supply bias for headset buttons"
later in the series resolves this, but this patch carries Fixes tags and
should remain safe on its own for bisection and backporting.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223023842.1652=
671-1-mauriziocasciano7@gmail.com?part=3D1
