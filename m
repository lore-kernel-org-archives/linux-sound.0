Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796733039;
	b=eRV1Xg6Bm08VwqNZG5kjB2ao8qvUNVnmNStOlWrzRHtk6qO5beZU6I6CaOeuz3qzxHxP
	 wwa1XZ8ZxF1WKwkS34kOdVKV9qL4BHYslziFZqIukeZTnq+RQD3TkPgboumdZbfsNCVRG
	 gzuCIRZaCujdRZdrzCAmNytpgteotrOk+J9c8aA6l5DQBf1C+wODeVlLgDP8qlJHg4/kq
	 7WncRATY6oC1meFAf9pX6pGdvwhANC9QYxdEt/ApwSaHQg3N1C1+Q+zXxEyrabT2b2st5
	 s6poabxGhC62vCeOp9tAEAIjoTfuKSgaZ9n49mTOuVrNKkqazkLgg/L5AhRv4/gAi+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796733039;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4jRjqOC8CHZ0lV9QLSIgepAxb/PGkoL9DJgozzszjOs=;
	b=Y/KaVTTDR+8yldui0h1YIn1dqoTLpaqxU94DkXngZDjn5gISc38ytlGQNPqHl+CcQr6U
	 c436K1+YSpzQUJoZVEqhTPaZTruQQY5dAUJpT9GOf+cShLIjzcwIGZopWtBsieQfvqX4q
	 lXgRsmRQTQSVzZMWyygFRMMnHgZtYmmJa127oh2UYi6cijktvRloP3Eee4HGPRQy3pB6e
	 Ni0QqS5/CTI82nhcIk17V1v/W4aeyhBJnh72MLNVHF/axfh4rkBKiU/6UGmxDk5X2fxZ7
	 KKfWnqpJmcq6H7IVLz8R9oS6EA7XCe4Y5RySpi/Om5J28uCZ/SdP5Zy/D/ijczpDapQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CQWWQZuT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADFA0606A68C
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 12:30:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CQWWQZuT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2E5551F00A11;
	Tue,  8 Dec 2026 12:30:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796733039;
	bh=4jRjqOC8CHZ0lV9QLSIgepAxb/PGkoL9DJgozzszjOs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CQWWQZuTHXzm60HHFByaEdLRlNgk/BAVP1KIl1IXIl5h+dmM0s7n3iciL6VRqzxIp
	 pjIlJDLS00ZsCS6XLr0+UdvnUmXKo2i1Ye2YwPahTs3kp/LbOCXaMLb9JJsV2Kwin7
	 fE2XqGA1pTBx1fZ7ZwtEEeOMFLZmUg0GWMTbjnCckf/K6YLMdNr+b5qaabd7An+lZy
	 0dkc409aUTf5zNu/3wyV40GDyPjZrY4L/m3jzo+5BldI8fHXm/wNbW4DCSaLWKwTDk
	 jTuZTpgiS2zCej4el4czE/KiqtxUO0b80bZ8g1f4xPEFPhudl13bQHFvYO2AVQ+tgy
	 3vpO+nJVlhu3g==
Message-ID: <sashiko-outbox-256464@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/4] ASoC: Intel: bytcr_rt5651: Disable jack detection
 on exit
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wong Steve" <shyckless@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261208111717.1433-5-shyckless@gmail.com>
References: <20261208111717.1433-1-shyckless@gmail.com>
 <20261208111717.1433-5-shyckless@gmail.com>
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
Date: Tue, 08 Dec 2026 12:30:38 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ASoC: rt5651: unbalanced disable_irq() via byt_rt5651_exit()
--

commit 8bd1ac157e762b7f964cd3c0be94df684606fca6
Author: Suyuan Wang <stevewong@hust.edu.cn>

ASoC: Intel: bytcr_rt5651: Disable jack detection on exit

This commit adds a byt_rt5651_exit() callback to the SSP2-Codec DAI link
to clear jack detection on the codec when a jack-detect source or
hp-detect GPIO is configured.

> diff --git a/sound/soc/intel/boards/bytcr_rt5651.c b/sound/soc/intel/boar=
ds/bytcr_rt5651.c
> index a307053fcfacc..91534febd332c 100644
> --- a/sound/soc/intel/boards/bytcr_rt5651.c
> +++ b/sound/soc/intel/boards/bytcr_rt5651.c
> @@ -709,6 +709,15 @@ static int byt_rt5651_init(struct snd_soc_pcm_runtim=
e *runtime)
>  	return 0;
>  }
> =20
> +static void byt_rt5651_exit(struct snd_soc_pcm_runtime *runtime)
> +{
> +	struct snd_soc_component *codec =3D snd_soc_rtd_to_codec(runtime, 0)->c=
omponent;
> +	struct byt_rt5651_private *priv =3D snd_soc_card_get_drvdata(runtime->c=
ard);
> +
> +	if (BYT_RT5651_JDSRC(byt_rt5651_quirk) || priv->hp_detect)
> +		snd_soc_component_set_jack(codec, NULL, NULL);
> +}

[Severity: Medium]
Can this trigger an unbalanced disable_irq() on rt5651->irq?

byt_rt5651_suspend() already clears the jack, and snd_soc_resume() runs
byt_rt5651_resume() asynchronously via card->deferred_resume_work.  If the
card is unbound while suspended or before deferred resume runs,
byt_rt5651_exit() calls rt5651_disable_jack_detect() a second time.

Because rt5651_i2c_probe() requests rt5651->irq with IRQF_NO_AUTOEN, the
extra disable_irq() raises the IRQ disable depth to 2.  Rebinding the
machine driver while the rt5651 codec stays bound then calls enable_irq()
only once, leaving jack-detect interrupts permanently disabled.

Returning early from rt5651_disable_jack_detect() when !rt5651->hp_jack,
matching rt5640_disable_jack_detect(), would prevent unbalanced disables.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208111717.1433=
-1-shyckless@gmail.com?part=3D4
