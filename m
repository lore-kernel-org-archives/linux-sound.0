Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796858016;
	b=wu3NppHGCIH4/0ZcgWKzShoBHub83YRK/roR6oMEaExD1kSY5Ui1EHcn5a61FVKhGt3a
	 oBbsbPwvaUw66Y7IZw04l89iV/8qwePHwEjNUThlFKtjQms6Xhcl3mxXFyX2LMGQwOxdN
	 Uc49nvqszucVNQyQI9OGj55b9Ai3TZJgCxOAqJHvozaaTgMCu1Vknh+fThuzUEMQTWybv
	 UFbYKEPREkngGHTeuAuZei0keJuDoDEkigx3raKbf18Kb5C2llDhw1zuNps2ABI2LjyHh
	 BPuJDHWP/ba6L5Io3Sgv/ceV21tGwOvxOfK7XyxZ/x3WQEFsz/j/d92AlLNsByuxDYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796858016;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XW3mu+L0tkzcrouWI0XT8Q0+Y6nTW8JSsrJd/FCVNJs=;
	b=iRscMEFD33M3IedHaC0zVUaFW567QEDvn0FnCVN/liV7DwWijGpX8JK49AoKw+LpYhoG
	 7LJGokv6M4LgF3+/fUr1J+LiZRK1J3rDmJBatDlMe6RwJiGxfRgdOTEegwmW5yEOwZGGf
	 djXQT8oFxYTp4FePjVa8beCD/wjrJrleO8Lb0OTP99oFD3GpH+IAhZy7qlfWJ5Tuw2bnQ
	 mUO+Nxq4Z5+S7ftsn3R42qVg5U77jt+8qVekQWiK1egl2v2MCFiHjOSUpSgILe6x8ExVO
	 FW8ceg1whzFM9l2CM+2QEa3367RgPi02ik9a1Ay88tZ044elSqX0pYFN+MWCNiZ/EBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lNfSMCii;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B6AD606A31A
	for <linux-sound@vger.kernel.org>; Wed,  9 Dec 2026 23:13:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lNfSMCii
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C738F1F0092B;
	Wed,  9 Dec 2026 23:13:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796858015;
	bh=XW3mu+L0tkzcrouWI0XT8Q0+Y6nTW8JSsrJd/FCVNJs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lNfSMCiiMbA9rlIOR0l3Oto2caxKD4Fq33xqVOsJeCJLpqQ0ZgpcKbw/T+9Avm3nB
	 W/ua6hVNDyB0yn9B/8TfITa+WVvG+cNds9c0RmL2pwolV8itu1/dcPJoQYVC7qRSzF
	 pIjl3NV17tCdb5k2wya4rqKpwvJbOYnuhg7p7cUx9sUq31ptvadXr5UazYGoqVW5Q9
	 3lPgan/g3zEa+pZI+jH/Kc29JJmEz2odfIxKxfe0iT9FhfPATllUKvN/PaUld80m59
	 W4jO3wsncov2nCcwG2DvL2t3Pl5xBilz0rQlpCr2KJ3xsb0SnCz6w2m0KVeTAQMz5z
	 7HCn4YkP8q/og==
Message-ID: <sashiko-outbox-259858@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/5] ALSA: hda: Add MAX98390 side codec driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Stephan Lensky" <linux@slensky.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261209225539.41646-4-linux@slensky.com>
References: <20261209225539.41646-1-linux@slensky.com>
 <20261209225539.41646-4-linux@slensky.com>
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
Date: Wed, 09 Dec 2026 23:13:35 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ALSA: hda/max98390: global_disable_time captured before
  regmap_write()
--

commit 3d960b395fef2bf3ddabb9376814129d22c5cbed
Author: Stephan Lensky <linux@slensky.com>

ALSA: hda: Add MAX98390 side codec driver

This commit adds an HD-audio side codec driver and I2C binding for the Maxim
MAX98390 smart amplifier, hooking into HDA playback open/close events and
loading optional DSM tuning firmware.

Link: https://github.com/thesofproject/linux/pull/5616

> diff --git a/sound/hda/codecs/side-codecs/max98390_hda.c b/sound/hda/code=
cs/side-codecs/max98390_hda.c
> new file mode 100644
> index 0000000000000..2cf370367e956
> --- /dev/null
> +++ b/sound/hda/codecs/side-codecs/max98390_hda.c
> @@ -0,0 +1,433 @@

[ ... ]

> +static int max98390_hda_set_global_enable(struct max98390_hda_priv *priv=
, bool enable)
> +{
> +	if (!enable)
> +		priv->global_disable_time =3D ktime_get();
> +
> +	return regmap_write(priv->regmap, MAX98390_R23FF_GLOBAL_EN,
> +			    enable ? MAX98390_GLOBAL_EN_MASK : 0);
> +}
> +
> +static int max98390_hda_set_speaker_enable(struct max98390_hda_priv *pri=
v, bool enable)
> +{
> +	unsigned int val =3D MAX98390_HDA_AMP_EN_DEM;
> +	s64 elapsed_us;
> +
> +	if (enable) {
> +		val |=3D MAX98390_AMP_EN_MASK;
> +	} else {
> +		elapsed_us =3D ktime_us_delta(ktime_get(), priv->global_disable_time);
> +		if (elapsed_us < MAX98390_HDA_AMP_OFF_DELAY_US)
> +			fsleep(MAX98390_HDA_AMP_OFF_DELAY_US - elapsed_us);
> +	}
> +
> +	return regmap_write(priv->regmap, MAX98390_R203A_AMP_EN, val);
> +}

[Severity: Medium]
Should priv->global_disable_time be recorded after regmap_write() succeeds
rather than before?

Because priv->regmap is an I2C regmap, regmap_write() can sleep on locks or
the bus transfer before MAX98390_R23FF_GLOBAL_EN clears in hardware.  That
delay is subtracted from the 50 ms wait in max98390_hda_set_speaker_enable(=
),
so MAX98390_R203A_AMP_EN can clear too early and cause audible pops.

Recording the timestamp before the write also overwrites global_disable_time
even when regmap_write() fails.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209225539.4164=
6-1-linux@slensky.com?part=3D3
