Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798181196;
	b=a49H3grHH0I1eRTIKpt242ODCynfVv5HmLvE7r7MFY+ky+qMfVj7JeMYBR2HTntgTFy3
	 xfhfq7NPcYJo9/nCGYj1KOUrEQN4baOa6exmrv8F5N1xcihF7Rn5blvwJiRXNxPwyIZN3
	 LI53qT0CHpUPryqyErA4POKKG0EESN8wV9O/I23Yt++HIAKZnZrvvWmABGnAFqut2kYZM
	 +5Ljwnq1hHj1wCJGhhF0CQ8iOEecoS/OcSyme+AB/AMo+G7xTBjDWMBdvislSgxpisuLh
	 0AyWN/NFhuqP0lad9QF/uLj2qsm2WsZYvZFsH2Z2rhhXnfDFD1tC59QIS6qReACbiEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798181196;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=UbMluzy7a6ccOQILTzyuJJRzVjRb9pgMEucgLJpEwlY=;
	b=ssgyh2ffyux55Q/sc+Jhc08OW1kape3vj6hEv8FXqi846gC8UFLhpaJpzYsC2wJcpJDz
	 umUtQunPE28SnQ0JH0DO9cOXmqq0GABjby2SVIwZAId1tmNpdZo+h8rcxyoQgwslKFj3z
	 oM0T31A2LDwfDVMVCq57XnMAg1kgZdzwmfP4jHZXVaK0zKfg0cj75SfXgya3f1bW1Oe4J
	 02xWoAP/fNRhJny8CE4xUR7NN6Wz5+eQtbIbKGWhQ+x25b/W43r9GunSM/djOGggDC31P
	 +s7ZlVYIfsrWkHkeoF7qL65CdFPdDkbV6wrd+zgprp4eerIwqCH23YJLJAI1EUkjSug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MGllpXfh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A8C6606A31A
	for <linux-sound@vger.kernel.org>; Fri, 25 Dec 2026 06:46:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MGllpXfh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC40E1F000DA;
	Fri, 25 Dec 2026 06:46:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798181196;
	bh=UbMluzy7a6ccOQILTzyuJJRzVjRb9pgMEucgLJpEwlY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MGllpXfhRH5el2yQN+tJHe2FYcKwsdSbhluz85Okwl7khCfPqs9tUklqPPRtOBnlY
	 fW1mPr5dOqn5+0ey+9jzqNZHyPRwbuPLOQ+UNJtvHKuKWWCcdcXWXlzUZtPGW/v0Xz
	 K/6GJOOkpHrdnOITTaXhTNXzn8wUT3/RQTM1SUgddyadj3kxH/mdRIOXr+DdgU5+i4
	 O3QvPyoHuOYZ/gj4YkxZUDc2ZGqPY/xOFJ7k7JUOPobs70zUvKUsNBS6AGPcyNwDu+
	 2GefYuMBKDXjmREUPO3ie8W9k7MO98f8s13jtcbDTKUhGmQMyae7XIsGBHxfus7kLS
	 eo7jAAJpdnqQA==
Message-ID: <sashiko-outbox-287956@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ASoC: rt715-sdca: Fix event generation in gain and
 switch put
Reply-To: sashiko-reviews@lists.linux.dev
To: "HyeongJun An" <sammiee5311@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261225062710.716222-1-sammiee5311@gmail.com>
References: <20261225062710.716222-1-sammiee5311@gmail.com>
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
Date: Fri, 25 Dec 2026 06:46:34 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ASoC: rt715-sdca: gain put callbacks duplicate
  regmap_update_bits_check()
--

commit ad28cd99f3f96b74fe0d779def717ca7f7382e9d
Author: HyeongJun An <sammiee5311@gmail.com>

ASoC: rt715-sdca: Fix event generation in gain and switch put

This commit replaces the shared per-callback cache arrays in rt715-sdca with
register comparisons in the gain put callbacks and uses the
snd_soc_component_update_bits() return value in the switch put callback.

> diff --git a/sound/soc/codecs/rt715-sdca.c b/sound/soc/codecs/rt715-sdca.c
> index 503c7715843ea..26329c65b3523 100644
> --- a/sound/soc/codecs/rt715-sdca.c
> +++ b/sound/soc/codecs/rt715-sdca.c
> @@ -127,6 +127,23 @@ static inline unsigned int rt715_sdca_get_gain(unsig=
ned int reg_val,
>  	return reg_val;
>  }
> =20
> +/*
> + * Report whether writing @val to @reg changes the gain, by comparing it
> + * with the current register value of this control.
> + */
> +static int rt715_sdca_gain_changed(struct rt715_sdca_priv *rt715,
> +				   unsigned int reg, unsigned int val)
> +{
> +	unsigned int old;
> +	int ret;
> +
> +	ret =3D regmap_read(rt715->mbq_regmap, reg, &old);
> +	if (ret < 0)
> +		return ret;
> +
> +	return old !=3D val;
> +}
> +
>  /* SDCA Volume/Boost control */
>  static int rt715_sdca_set_amp_gain_put(struct snd_kcontrol *kcontrol,
>  		struct snd_ctl_elem_value *ucontrol)
> @@ -139,17 +156,13 @@ static int rt715_sdca_set_amp_gain_put(struct snd_k=
control *kcontrol,
>  	int ret;
> =20
>  	for (i =3D 0; i < 2; i++) {
> -		if (ucontrol->value.integer.value[i] !=3D rt715->kctl_2ch_orig[i]) {
> -			k_changed =3D 1;
> -			break;
> -		}
> -	}
> -
> -	for (i =3D 0; i < 2; i++) {
> -		rt715->kctl_2ch_orig[i] =3D ucontrol->value.integer.value[i];
>  		gain_val =3D
>  			rt715_sdca_vol_gain(ucontrol->value.integer.value[i], mc->max,
>  				mc->shift);
> +		ret =3D rt715_sdca_gain_changed(rt715, mc->reg + i, gain_val);
> +		if (ret < 0)
> +			return ret;
> +		k_changed |=3D ret;
>  		ret =3D regmap_write(rt715->mbq_regmap, mc->reg + i, gain_val);

[Severity: Low]
Can rt715_sdca_gain_changed() and the following regmap_write() be replaced
with regmap_update_bits_check(rt715->mbq_regmap, reg, 0xffff, gain_val,
&changed) here and in the 4ch and 8ch put callbacks?

Calling regmap_write() unconditionally still performs two SoundWire bus
writes per unchanged 16-bit channel (or marks the cache dirty when in
cache-only mode), for example during alsactl restore.  Using
regmap_update_bits_check() drops the custom helper, performs the
read-compare-write under the regmap lock, and skips bus writes on unchanged
channels, matching rt715_sdca_put_volsw().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225062710.7162=
22-1-sammiee5311@gmail.com?part=3D1
