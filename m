Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798032287;
	b=RqYERfvj9KJxMWdX85wYvkpHgAmkrihouhPnfExAXtYOsiXynCYgVZWswi3PJ0u4ewJa
	 3HEovTHdKUFj1gvF+9df4MdStvIS9mU8THNWbO8x0nT690OMafYWKTbg9Mj0FeElm1r++
	 +QbVQOB4OHcNt1MAlSogatAWbYlYURIL92pzyzqmdIwGxekUb27c3kgj55lOENoFkI1kb
	 P7E3Auinjo1vhTi5rGulQ4mUjQT7rJEVRJEDCZxWJkT5sOnSICO8OhoXCuV62XsAP5UsP
	 +uerKLect1VymEQez9qhoq0KwJUgNiygUITWTQd1kf0hwdBpDJbC4fnkCgpnaBnX/7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798032287;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=aFXAAhdkwmg57dFzaGIgC0A7yWgeuH6TkCxmq4mt+aI=;
	b=NV+4FXNwEuMuzrT3n7EdLhiB4hRf1GHizQP1AOHVjoVwXcZyyZJ+c8Il99JgdoiHUTTx
	 K3C3slDsmR+yMxdaZw88RBfg5BP7bfDW6wckqS1B/CWRuBeECFHOkNSiZYrlCipp91A5l
	 PObTjINpCZFjOPESbSbpjQpHkLnSOr6OOz9ROtuYzBBeMTnfPsm94f0iiSFnx5C9zlGZE
	 KSCAaPgcSzHhYGvr4F8exg6mdo4Nhx1ayymoRWAI/EtpueacM8gVOYpEtAr5cb0OD++l0
	 zLLNq0mSvkv/8Q765mt2epVYIfMAtGD38w6XO0qf90TkCtwuKEEjeFXp7ixuJ5UhzcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SvAj1jK8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 496DD606A31A
	for <linux-sound@vger.kernel.org>; Wed, 23 Dec 2026 13:24:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SvAj1jK8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 08CA01F000D9;
	Wed, 23 Dec 2026 13:24:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798032287;
	bh=aFXAAhdkwmg57dFzaGIgC0A7yWgeuH6TkCxmq4mt+aI=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=SvAj1jK8FWJrM4+iSwiIkmxfQJUST6u6n3n0/p1rrLZw7oYZ2FqYdAFj1uaGu1dkk
	 IKkIIuZzxNQluFYMN2m1RUe42whDe6kEbIRhsOwiJDmyYjMPr6vx119MCZC4IihSW5
	 a3YUUxowhYwguFl2+bbt/lwE/jap1Irh2Oo65rnyVjpI0Fa2kVordsNzB94xxibUK3
	 W1AcbUfcF7LaC+wO5Wo1aeH6QxhINrHygo56avQHLLQYO3NgY+5WXpJQku9x5VRbBN
	 UHXZrL+eL2sVBDDTVN74MM/KD1cc6npGxlNAV+eAFXPGy5MnvY2rUNVbPrs23iwAYc
	 ew+rHnWVQdrBg==
Message-ID: <sashiko-outbox-286221@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/5] ASoC: ts3a227e: Restore button detection after a
 headset swap
Reply-To: sashiko-reviews@lists.linux.dev
To: "Maurizio Casciano" <mauriziocasciano7@gmail.com>, linux-sound@vger.kernel.org
In-Reply-To: <20261223131413.3654591-3-mauriziocasciano7@gmail.com>
References: <20261223131413.3654591-1-mauriziocasciano7@gmail.com>
 <20261223131413.3654591-3-mauriziocasciano7@gmail.com>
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
Date: Wed, 23 Dec 2026 13:24:46 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ASoC: ts3a227e: recheck cannot trigger after KP_ENABLE update
  failure
--

commit b317898a5098f443bf0379cd46b8e680fca6778b
Author: Maurizio Casciano <mauriziocasciano7@gmail.com>

ASoC: ts3a227e: Restore button detection after a headset swap

This commit checks KP_ENABLE in TS3A227E_REG_SETTING_2 when a microphone
is still present after an insertion or detection interrupt, re-enables
key press detection while discarding stale button events, and sets
recheck on I2C errors.

Link: https://www.ti.com/lit/ds/symlink/ts3a227e.pdf

> diff --git a/sound/soc/codecs/ts3a227e.c b/sound/soc/codecs/ts3a227e.c
> index c65b84f492735..108cf95c6b6e7 100644
> --- a/sound/soc/codecs/ts3a227e.c
> +++ b/sound/soc/codecs/ts3a227e.c

[ ... ]

> +	ts->mic_present =3D mic;
> +	ts->buttons_held =3D 0;
> +	if (mic) {
> +		ret =3D regmap_update_bits(ts->regmap, TS3A227E_REG_SETTING_2,
> +					 KP_ENABLE, KP_ENABLE);
> +		if (ret)
> +			return ret;
>  	}
> +
> +	return 1;
>  }
> =20
>  static irqreturn_t ts3a227e_interrupt(int irq, void *data)
> @@ -224,14 +240,16 @@ static irqreturn_t ts3a227e_interrupt(int irq, void=
 *data)
>  		ts3a227e->recheck =3D false;
>  		ret =3D ts3a227e_read_state(ts3a227e, TS3A227E_REG_ACCESSORY_STATUS,
>  					  &acc_reg);
> -		if (ret) {
> -			dev_err(dev, "failed to read accessory status: %d\n", ret);
> +		if (!ret)
> +			ret =3D ts3a227e_new_jack_state(ts3a227e, acc_reg);
> +		if (ret > 0)
> +			discard =3D true;
> +		if (ret < 0) {
> +			dev_err(dev, "failed to update jack state: %d\n", ret);
>  			/* Release stale buttons without guessing the jack type. */
>  			ts3a227e->buttons_held =3D 0;
>  			ts3a227e->recheck =3D true;
>  			discard =3D true;
> -		} else {
> -			ts3a227e_new_jack_state(ts3a227e, acc_reg);
>  		}
>  	}

[Severity: Medium]
Can setting ts3a227e->recheck recover if regmap_update_bits() fails to
set KP_ENABLE?

By this point ts3a227e_interrupt() has already cleared
TS3A227E_REG_INTERRUPT, and it goes on to clear TS3A227E_REG_KP_INTERRUPT.
With ADC_COMPLETE_INT_DISABLE set in ts3a227e_i2c_probe() and KP_ENABLE
still clear in hardware, button presses will not assert another interrupt.

As a result, recheck never runs and headset button detection stays
disabled until the headset is physically unplugged and reinserted.
Retrying the TS3A227E_REG_SETTING_2 update or scheduling delayed recovery
work would avoid leaving button detection dead on a transient I2C error.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223131413.3654=
591-1-mauriziocasciano7@gmail.com?part=3D2
