Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798032319;
	b=JckgmjRfrwyjJ5Jh5tifIoZKV/xSIFs68cv4Pc2yUR/mHfIBvuRKoQszVCAf+y2OrmYk
	 GsaGfprBYhq2arXWf4MJht0Ij8zgwyXNhRm6pIllXC7RaZs56+DzGAoEA2s5KQAB/lYXu
	 gQvWm4ENaFj4Uj6sUsR46ov24UOfRhtqlG5BcFBViOVc2VRDLFU6tzOm0IARO+TBJfHOd
	 fX68/AwTj+TKicoUMiFOBSauRfaDWO13jNXO/yR5NYu51tW2iLoU6GTgYQomhmHUu1ZyU
	 4vmhpDBFVD1jvAPvbuPiaWJNJ/FGMTdxkhwFRyjSu80Zam0rVFq2DN/fPJVbRh5XwxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798032319;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=bafnDtRKp3weT2VX+SZfjn02EeN8taw2XVSBMrQJkws=;
	b=zSghstXDF2M2DWfJikV9+AlMi3WMMKjuVcIHLFhaDDrVr4BrKs/DhAbo2Vn3DzsUyhO0
	 nmng2rqXZEqKxc4MkzjnbKW5fadmVgLwKRC3vsCRKX5L6CmUaHU/tkqsVoHgKfZg6z/30
	 0UFMI52UHkYz9laQJkhicnzqYZMIgcaaDPQ/cXTcH3eXSka183w3P+++V8x8QbsKgN9o+
	 ODoB8uL7iDT4e1TrJexPEOacvu6bAl344zJzlKS8ztwnVl4YerJyH/kzjX+OJs6b3n1EM
	 HhbaWpja8AALWL9X5Ua/CnCn16sLtQCHDYVP7NhXpJK1OhydJX6h+wNeULcueNUniFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IetQM7Pl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0212606A31A
	for <linux-sound@vger.kernel.org>; Wed, 23 Dec 2026 13:25:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IetQM7Pl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 87A281F000D9;
	Wed, 23 Dec 2026 13:25:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798032318;
	bh=bafnDtRKp3weT2VX+SZfjn02EeN8taw2XVSBMrQJkws=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=IetQM7PlyXUDYlkrq5UEjuqCGJ2p/gtRwx0Xu7N90u/EsFkaJvRjjnHWPCe37CYeT
	 k6p+lZ96UOzFd3s1xijrN6KdeB31BueiEgTVHoBJg0e9x0ytGri3oyLZ1dczVr3qyU
	 ied/J3Qg/e6U9AyWceu0hPtFr+pcn3NTRg7ngBQZBHLLzdSclVANntegGHQKEe6L9Z
	 pRkfk36OLqaxNno7jn1t7wr/aK0WqoeknC97rgtdxZKKr6F2RSIfw/4ZlGUTccGZqP
	 gAEYOTF0pXQUFjpGB5buEWTx9MrhxMto1Ux+wbzQXOCQWf+uqP+jIRNFl4NehoFDKG
	 XPGBDhg1KbEow==
Message-ID: <sashiko-outbox-286222@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/5] ASoC: ts3a227e: Check accessory reads before
 reporting jack state
Reply-To: sashiko-reviews@lists.linux.dev
To: "Maurizio Casciano" <mauriziocasciano7@gmail.com>, linux-sound@vger.kernel.org
In-Reply-To: <20261223131413.3654591-2-mauriziocasciano7@gmail.com>
References: <20261223131413.3654591-1-mauriziocasciano7@gmail.com>
 <20261223131413.3654591-2-mauriziocasciano7@gmail.com>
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
Date: Wed, 23 Dec 2026 13:25:18 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ASoC: ts3a227e: recheck flag cannot recover failed accessory
  read
- [Medium] ASoC: ts3a227e: IRQ_HANDLED on key read failure breaks IRQ
  throttling
--

commit 0c902d0d32250a385da00c89f7018191458e033e
Author: Maurizio Casciano <mauriziocasciano7@gmail.com>

ASoC: ts3a227e: Check accessory reads before reporting jack state

This commit checks TS3A227E_REG_ACCESSORY_STATUS read errors during probe
and interrupt handling, retrying failed accessory reads once and deferring
recovery via a recheck flag.  It also continues through ts3a227e_interrupt()
after a failed TS3A227E_REG_KP_INTERRUPT read so accessory state changes are
still reported.

> diff --git a/sound/soc/codecs/ts3a227e.c b/sound/soc/codecs/ts3a227e.c
> index dfd16ac19469f..c65b84f492735 100644
> --- a/sound/soc/codecs/ts3a227e.c
> +++ b/sound/soc/codecs/ts3a227e.c

[ ... ]

> @@ -205,18 +220,35 @@ static irqreturn_t ts3a227e_interrupt(int irq, void=
 *data)
>  		return IRQ_NONE;
>  	}
> =20
> -	if (int_reg & (DETECTION_COMPLETE_EVENT | INS_REM_EVENT)) {
> -		regmap_read(regmap, TS3A227E_REG_ACCESSORY_STATUS, &acc_reg);
> -		ts3a227e_new_jack_state(ts3a227e, acc_reg);
> +	if (discard || (int_reg & (DETECTION_COMPLETE_EVENT | INS_REM_EVENT))) {
> +		ts3a227e->recheck =3D false;
> +		ret =3D ts3a227e_read_state(ts3a227e, TS3A227E_REG_ACCESSORY_STATUS,
> +					  &acc_reg);
> +		if (ret) {
> +			dev_err(dev, "failed to read accessory status: %d\n", ret);
> +			/* Release stale buttons without guessing the jack type. */
> +			ts3a227e->buttons_held =3D 0;
> +			ts3a227e->recheck =3D true;
> +			discard =3D true;
> +		} else {
> +			ts3a227e_new_jack_state(ts3a227e, acc_reg);
> +		}
>  	}

[Severity: Medium]
Can setting ts3a227e->recheck actually recover a failed accessory read?

TS3A227E_REG_INTERRUPT is read-to-clear, so the interrupt is already
acknowledged and INTB deasserted before ts3a227e_read_state() performs its
two back-to-back reads with no delay.  Waiting passively for a later
interrupt cannot recover across normal transitions: unplug and 3-pole
insertion generate no key interrupts, and on 4-pole insertion skipping
ts3a227e_new_jack_state() leaves KP_ENABLE disabled in
TS3A227E_REG_SETTING_2 so headset buttons cannot fire an interrupt either.

As a result, jack state remains stuck until the user physically unplugs or
replugs the headset.  In addition, setting ts3a227e->recheck when reading
TS3A227E_REG_KP_INTERRUPT fails leaves it armed if no key was latched,
silently discarding the next legitimate button press long after the fault.

Scheduling a bounded delayed_work (cancelled on suspend and remove) to
re-poll TS3A227E_REG_ACCESSORY_STATUS would allow recovery without waiting
for another physical event.

> =20
>  	/* Report any key events. */
>  	ret =3D regmap_read(regmap, TS3A227E_REG_KP_INTERRUPT, &kp_int_reg);
>  	if (ret) {
>  		dev_err(dev, "failed to clear key interrupt ret=3D%d\n", ret);
> -		return IRQ_NONE;
> +		/* The latch may still contain events from this interrupt. */
> +		ts3a227e->recheck =3D true;
> +		ts3a227e->buttons_held =3D 0;
> +		kp_int_reg =3D 0;
>  	}

[Severity: Medium]
Does falling through to IRQ_HANDLED after a failed TS3A227E_REG_KP_INTERRUPT
read defeat spurious-IRQ throttling?

ts3a227e_i2c_probe() requests the interrupt with IRQF_TRIGGER_LOW |
IRQF_ONESHOT, and TS3A227E_REG_KP_INTERRUPT is read-to-clear, so a failed
read leaves INTB asserted low and immediately re-triggers the IRQ thread
when unmasked.  Returning IRQ_HANDLED increments desc->threads_handled, so
note_interrupt() never disables the stuck level-triggered IRQ.

When TS3A227E_REG_INTERRUPT reads 0 while TS3A227E_REG_KP_INTERRUPT keeps
failing, this regression creates an unbounded IRQ storm that saturates the
I2C bus with repeated TS3A227E_REG_ACCESSORY_STATUS reads via recheck,
floods the kernel log with unratelimited dev_err() messages, and repeatedly
runs ts3a227e_jack_report().

Returning IRQ_NONE when reading TS3A227E_REG_KP_INTERRUPT fails and int_reg
is 0 would preserve spurious-IRQ shutdown while still reporting an
acknowledged accessory change.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223131413.3654=
591-1-mauriziocasciano7@gmail.com?part=3D1
