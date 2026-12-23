Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797994204;
	b=OkOXbZEiw2qlKr91GCGc7Cv2CwF4pP4BjpquhWQ0LZ+D4P633RM5hGfb81x0AZFh/XrI
	 kQaXGPnsqZkgLg6KHquycKEWp54soo8x3DLgn0enRcXFiOzBls7Nl+pg6M0P17Dj21ipP
	 ae8xjbJ7GR/hh/LdQ9pA5TfmlnICdL8hocOj28uCrRbR6Jxc+g6k4rkKHKLYjhBuXLz2i
	 4Ez4brWMaAyfou3wQYebyGcvp4xwFujL3Acr4SfxnZmWf+5wvoVhSMwqJkx6FPWlvY6XM
	 peqjIritS1d6in55VwtIaalmh8VmNQrs9iXjVhcKZ7Yj8GMaobWnqmM6TRjjggw8E5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797994204;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=RaC9lY045JBk/G6qstZBV5JITJWAGZdaroiyS/A1K74=;
	b=1eESWytRjx9EDh2W5ii+F9E8WYMyRnLMUJlsl8OoDHzDGl1JYMgnZ4xleEa/ij4Neef+
	 22uq78eQeLLK949y6YxoiCJ0qSkbn0R6wvSTwEf0o73JcjUP4296ZhhJxhfRpTDCCkULQ
	 +Wgr2jLAWmH83xiLjPVX7etIYj1NYPTyPj9/l5brAjXkjMKi+S6eMwFP0f1oV84/bYfVU
	 nplDSKuQM8K7sR1sNItnj+RggISV9i7GqIX0WBN0PyNPU/Zw7GIAngliRW8Ia3RLZ/6A1
	 Qr5263QiWPMX5HqDBFwIj/0einJh0uE8msf5ej0j/9mQWlDpZk/RAExvg9SeFHXAa/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SaTZzw6s;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81FEF606A31A
	for <linux-sound@vger.kernel.org>; Wed, 23 Dec 2026 02:50:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SaTZzw6s
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 032851F000D9;
	Wed, 23 Dec 2026 02:50:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797994204;
	bh=RaC9lY045JBk/G6qstZBV5JITJWAGZdaroiyS/A1K74=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=SaTZzw6sh+Q+dlSdiUhoinTgs7WGrr+HVSGUodcBYPRLppHuGXJA8XAqLIK9rrsEb
	 43gzg3YCCQsXt37WpKahQKGji7cpnohom8WsQsAyUyRbLtpcQCiVrG3geBbPWgHPkb
	 IF7xCsXt/zHaPzii/gg6usZps6+SGZy168Xth87Tc/cj0ugrSPN0Ua71RzXh4P4mG+
	 f7cHkPGIJyCV6nc5OGiJapDdRuvt+22+VdiWOFZOFyvOTW+L5YM5lgTpx9GuI6PI6n
	 wcJtVHJkZDab5mbq7p0YcpMakEbCFYLVT38R7YZzqlPoVEdv2NHc6CAr6vCmGBobyL
	 Txp8V1B+WWBOg==
Message-ID: <sashiko-outbox-285288@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/4] ASoC: ts3a227e: Restore button detection after a
 headset swap
Reply-To: sashiko-reviews@lists.linux.dev
To: "Maurizio Casciano" <mauriziocasciano7@gmail.com>, linux-sound@vger.kernel.org
In-Reply-To: <20261223023842.1652671-3-mauriziocasciano7@gmail.com>
References: <20261223023842.1652671-1-mauriziocasciano7@gmail.com>
 <20261223023842.1652671-3-mauriziocasciano7@gmail.com>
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
Date: Wed, 23 Dec 2026 02:50:03 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ASoC: ts3a227e: stale KP_INTERRUPT bits applied after headset
  swap recovery
- [Medium] ASoC: ts3a227e: stack-local status_valid fails to persist
  across IRQs
--

commit 57b39704255c638d695d10f3c2f92353bdde4c84
Author: Maurizio Casciano <mauriziocasciano7@gmail.com>

ASoC: ts3a227e: Restore button detection after a headset swap

This commit checks KP_ENABLE in TS3A227E_REG_SETTING_2 when a repeated
detection still reports a microphone, clearing held buttons and re-enabling
key detection if removal cleared it. On a failed jack-state read, it clears
held buttons and marks the status invalid in ts3a227e_interrupt().

Link: https://www.ti.com/lit/ds/symlink/ts3a227e.pdf

> diff --git a/sound/soc/codecs/ts3a227e.c b/sound/soc/codecs/ts3a227e.c
> index 509fe4385e64a..38776506fae93 100644
> --- a/sound/soc/codecs/ts3a227e.c
> +++ b/sound/soc/codecs/ts3a227e.c
> @@ -182,25 +182,40 @@ static int ts3a227e_read_state(struct ts3a227e *ts,=
 unsigned int reg,
>  	return ret;
>  }
> =20
> -static void ts3a227e_new_jack_state(struct ts3a227e *ts3a227e, unsigned =
acc_reg)
> +static int ts3a227e_new_jack_state(struct ts3a227e *ts, unsigned int acc)
>  {
> -	bool plugged, mic_present;
> -
> -	plugged =3D !!(acc_reg & JACK_INSERTED);
> -	mic_present =3D plugged && !!(acc_reg & EITHER_MIC_MASK);
> +	unsigned int setting;
> +	bool mic;
> +	int ret;
> =20
> -	ts3a227e->plugged =3D plugged;
> +	ts->plugged =3D acc & JACK_INSERTED;
> +	mic =3D ts->plugged && (acc & EITHER_MIC_MASK);
> +	if (mic =3D=3D ts->mic_present) {
> +		if (!mic)
> +			return 0;
> +
> +		/*
> +		 * Removal clears KP_ENABLE. If a replacement headset was
> +		 * detected before the IRQ ran, both states have a mic but
> +		 * the old button state is invalid.
> +		 */
> +		ret =3D ts3a227e_read_state(ts, TS3A227E_REG_SETTING_2, &setting);
> +		if (ret)
> +			return ret;
> +		if (setting & KP_ENABLE)
> +			return 0;
> +	}
> =20
> -	if (mic_present !=3D ts3a227e->mic_present) {
> -		ts3a227e->mic_present =3D mic_present;
> -		ts3a227e->buttons_held =3D 0;
> -		if (mic_present) {
> -			/* Enable key press detection. */
> -			regmap_update_bits(ts3a227e->regmap,
> -					   TS3A227E_REG_SETTING_2,
> -					   KP_ENABLE, KP_ENABLE);
> -		}
> +	ts->mic_present =3D mic;
> +	ts->buttons_held =3D 0;
> +	if (mic) {
> +		ret =3D regmap_update_bits(ts->regmap, TS3A227E_REG_SETTING_2,
> +					 KP_ENABLE, KP_ENABLE);
> +		if (ret)
> +			dev_err(ts->dev, "failed to enable keys: %d\n", ret);
>  	}
> +
> +	return 0;
>  }

[Severity: Medium]
Can stale PRESS_MASK bits in TS3A227E_REG_KP_INTERRUPT from the removed
headset still be applied after headset-swap recovery?

If a press or unplug bounce latches PRESS_MASK(i) while the IRQ is
disabled, removal clears KP_ENABLE without clearing that latch and prevents
any release event. On swap recovery, ts3a227e_new_jack_state() zeroes
buttons_held and returns 0 without signaling the reset.

Back in ts3a227e_interrupt(), both status_valid and mic_present are true,
so the stale PRESS_MASK(i) bit read from TS3A227E_REG_KP_INTERRUPT is
applied to buttons_held and stays stuck pressed on the new headset.
Signaling the reset would let the handler clear the latch and drop the bits.

[ ... ]

> @@ -222,13 +237,13 @@ static irqreturn_t ts3a227e_interrupt(int irq, void=
 *data)
>  	if (int_reg & (DETECTION_COMPLETE_EVENT | INS_REM_EVENT)) {
>  		ret =3D ts3a227e_read_state(ts3a227e, TS3A227E_REG_ACCESSORY_STATUS,
>  					  &acc_reg);
> +		if (!ret)
> +			ret =3D ts3a227e_new_jack_state(ts3a227e, acc_reg);
>  		if (ret) {
> -			dev_err(dev, "failed to read accessory status: %d\n", ret);
> +			dev_err(dev, "failed to read jack state: %d\n", ret);
>  			/* Release stale buttons without guessing the jack type. */
>  			ts3a227e->buttons_held =3D 0;
>  			status_valid =3D false;
> -		} else {
> -			ts3a227e_new_jack_state(ts3a227e, acc_reg);
>  		}
>  	}

[Severity: Medium]
Does clearing status_valid here actually discard unverified keys until the
next successful detection, as the commit message describes?

status_valid is a stack-local variable initialized to true on every call to
ts3a227e_interrupt(), while mic_present stays true on a failed read. If a
transient I2C error clears TS3A227E_REG_INTERRUPT but fails both the
jack-state and key-interrupt reads, the level-triggered IRQ fires again.

Once I2C recovers, the next interrupt sees int_reg =3D=3D 0, starts with
status_valid =3D=3D true and stale mic_present =3D=3D true, and applies the
unverified key bits to buttons_held. Tracking status_valid in struct
ts3a227e until ts3a227e_new_jack_state() succeeds would fix this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223023842.1652=
671-1-mauriziocasciano7@gmail.com?part=3D2
