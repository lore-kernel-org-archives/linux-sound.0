Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798117173;
	b=31r5lc5wA9cKtMEIzN24khA+FBCqE45K5OKKra+LZbX/i6mpIwcWishlZEqzYnT6ScyB
	 7IlufT1/tkE0gNQEUPbMlRi/jdjkApL7P82Lhdez2GqW4Br6ZmI+w7k2FkbiqHtxKz8G4
	 pFTuwJKIOhc6svE0QD/1XI5tQPpafEaDvVMZQFfOOAWhIomZHvVV7vX38XprftFMxIfH1
	 eo+/Gvz+ClvWhzF2OWUhaWSvLSOCvRvddJcLce+ybfgtWuifd5uXVNyooyv53OJszphKJ
	 zTcUNY+5jgAk4S//nvHGzihrH8P31R3hCjxan9k5XB2EP8v7eZ4KhrOoejGt58euDsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798117173;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tpHT3ZfRKlsR2nL0mtVr4s8zzjuPOw1PrZB8w7+JL9U=;
	b=26kjADW8rzxVuEkgLWGR+T5edXptlaxKCp+Uc93wwjbnf2b+o0Nx3q9QCqcY2RLNWS1A
	 lT3MYbrLeRnFQyj/X8hr0mEc+h0BWZJaBrl5HMSoR/O5NpAlDqtazRPOFHrzzKp8pYla4
	 YB1gXHuNsCJGKhhEM6xO+hrcB4iYskBhAKA1apQTm8DjpvF3Xk3q9B+w1rFTijmf07Ufz
	 F7GHkAm2L90Roejab8lghJXLYU6HavxlGEVhb3YZofTZ8jO9GiqtQUI0KYQGEyG0WfQ3d
	 v5/Qby6e5fJfssldbguFGrD6vsI0grSdYJmUTUoLSw6L5wZaiaDZm9vn7c7D9zdHkZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=omJfQUl8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2759606A31A
	for <linux-sound@vger.kernel.org>; Thu, 24 Dec 2026 12:59:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=omJfQUl8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B8DB71F000D9;
	Thu, 24 Dec 2026 12:59:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798117172;
	bh=tpHT3ZfRKlsR2nL0mtVr4s8zzjuPOw1PrZB8w7+JL9U=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=omJfQUl8dFk9lYjb3eAl+rif/cGDo9Ntu64b4vwTwlX2ZKBFW66aD1e85e75939Zl
	 AuEArdeRIeES0EA7ebx1XF/Bew7q+fSdU33B9zlnm8DRMIDszNOon3sYDiBd1yPG7E
	 tE8u9KD30AZ2dRIf231soiDuctmAgF4VatsoF6pATnMh5IAoItho/TY6G0VQllkLLu
	 19guycWnOI1Z6VzE6vFvFP1pjy8GGTGZ7WZrn3HPU5vYKtV77uzvAYXCYfZWG3N8gQ
	 hSrlvmERc7jSRLg5OdbNPK/nhnUSfxKyvhgm/7hb5gWroFEhxpzNQkw8TJn8qD4mht
	 0kl9FhHUJFfKg==
Message-ID: <sashiko-outbox-287333@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 4/4] ASoC: tac5xx2-sdw: initialize volume registers
 to 0 dBFS on first probe
Reply-To: sashiko-reviews@lists.linux.dev
To: "Niranjan H Y" <niranjan.hy@ti.com>, linux-sound@vger.kernel.org
In-Reply-To: <20261224124434.881-4-niranjan.hy@ti.com>
References: <20261224124434.881-1-niranjan.hy@ti.com>
 <20261224124434.881-4-niranjan.hy@ti.com>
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
Date: Thu, 24 Dec 2026 12:59:32 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] ASoC: tac5xx2-sdw: deferred volume init exposes out-of-range
  mixer values
- [Medium] ASoC: tac5xx2-sdw: TOCTOU race in tac_init_volume() clobbers
  mixer writes
- [Medium] ASoC: tac5xx2-sdw: race with tac5xx2_set_jack() can skip
  tac5xx2_jack_init()
- [Low] ASoC: tac5xx2-sdw: missing Fixes trailer for commit cf82dd2183cb
--

commit 849e77004c1e058c8ae27fed03a0e8984d189849
Author: Niranjan H Y <niranjan.hy@ti.com>

> ASoC: tac5xx2-sdw: initialize volume registers to 0 dBFS on first probe
>
> The SDCA volume registers power on at 0x9c00 (-100 dBFS in Q7.8 format)
> which is below the mixer control range (-72 dBFS to +6 dBFS). Write 0x0
> (0 dBFS) to all volume registers on first probe so the HW starts unmuted
> on fresh system and is within the valid range and consistent with the
> regmap cache. Skip this update, if mixer control already updates it.
>
> Signed-off-by: Niranjan H Y <niranjan.hy@ti.com>

[Severity: Low]
This restores the first-probe DMIC and UAJ volume initialization removed by
commit cf82dd2183cb ("ASoC: tac5xx2-sdw: update default regmap registers").
Should this include:

  Fixes: cf82dd2183cb ("ASoC: tac5xx2-sdw: update default regmap registers")

> diff --git a/sound/soc/codecs/tac5xx2-sdw.c b/sound/soc/codecs/tac5xx2-sd=
w.c
> index 625ee2dca63ad..e379b91f700ae 100644
> --- a/sound/soc/codecs/tac5xx2-sdw.c
> +++ b/sound/soc/codecs/tac5xx2-sdw.c

[ ... ]

> @@ -1570,6 +1584,26 @@ static void tac_sync_cache_from_raw_cache(struct t=
ac5xx2_prv *tac_dev, unsigned
>  	regmap_write(tac_dev->regmap, reg, lo | (hi << 8));
>  }
> =20
> +/* initialize volume to 0dB if user has not set */
> +static int tac_init_volume(struct tac5xx2_prv *tac_dev,
> +			   const struct reg_sequence *seq, int num_regs)
> +{
> +	unsigned int val;
> +	int i, ret;
> +
> +	for (i =3D 0; i < num_regs; i++) {
> +		if (!regmap_read(tac_dev->regmap, seq[i].reg, &val) &&
> +		    val !=3D TAC_VOLUME_PWR_ON)
> +			continue;
> +
> +		ret =3D regmap_write(tac_dev->regmap, seq[i].reg, seq[i].def);
> +		if (ret)
> +			return ret;
> +	}
> +
> +	return 0;
> +}

[Severity: Medium]
Can this read-modify-write in tac_init_volume() clobber a concurrent mixer
volume write?

tac_update_status() runs tac_io_init() with tac_dev->regmap in cache-only
mode under slave->sdw_dev_lock, while userspace mixer updates
(sdca_asoc_q78_put_volsw() -> q78_write() -> snd_soc_component_update_bits(=
))
only take regmap->lock and succeed immediately against the cache.  Because
regmap_read() and regmap_write() acquire regmap->lock separately, a mixer
write can land between them:

CPU0                                 CPU1
tac_update_status()
  regcache_cache_only(..., true)
  tac_io_init(..., first=3Dtrue)
    tac_init_volume()
      regmap_read(..., &val)
      /* sees TAC_VOLUME_PWR_ON */
                                     sdca_asoc_q78_put_volsw()
                                       q78_write()
                                         regmap_update_bits_base()
                                         /* writes user volume */
      regmap_write(..., 0)           <-- clobbers user volume
  regcache_cache_only(..., false)
  regcache_sync()                    <-- flushes 0 dBFS to HW

A volume restored by userspace (such as alsactl restore) during first attach
can be silently overwritten to 0 dBFS, or left unbalanced across a stereo
pair, and flushed to hardware by regcache_sync().

> @@ -1623,8 +1657,8 @@ static int tac_io_init(struct device *dev, struct s=
dw_slave *slave, bool first)
>  			tac_sync_cache_from_raw_cache(tac_dev, TAC_AMP_LVL_CFG0);
>  			tac_sync_cache_from_raw_cache(tac_dev, TAC_AMP_LVL_CFG1);
> =20
> -			ret =3D regmap_multi_reg_write(tac_dev->regmap, tac_spk_seq,
> -						     ARRAY_SIZE(tac_spk_seq));
> +			ret =3D tac_init_volume(tac_dev, tac_spk_seq,
> +					      ARRAY_SIZE(tac_spk_seq));
>  			if (ret) {
>  				dev_err(dev, "init writes failed, err=3D%d", ret);
>  				goto io_init_err;

[Severity: Medium]
Does deferring volume initialization to tac_io_init() expose out-of-range
mixer values to userspace?

tac_sdw_probe() initializes the regmap cache with 0x9c00 from
tac_reg_default[], puts regmap into cache-only mode, and calls tac_init() to
expose the volume kcontrols before tac_io_init() runs.  Reading a volume
control before the first SoundWire attach passes 0x9c00 to q78_read(), which
returns 65480 (0xffc8) -- outside the advertised [0, 156] range -- causing
write-back or alsactl restore to fail with -EINVAL in q78_validate().  When
tac_io_init() later writes 0, the exposed mixer values also change without
snd_ctl_notify().

Since tac_io_init() only writes to the cache-only regmap anyway, seeding 0x0
in tac_sdw_probe() right after regcache_cache_only(regmap, true) and before
tac_init() avoids exposing 65480 while still flushing 0 dBFS on
regcache_sync().

[ ... ]

> @@ -1652,6 +1695,13 @@ static int tac_io_init(struct device *dev, struct =
sdw_slave *slave, bool first)
>  		dev_dbg(dev, "uaj init done\n");
> =20
>  		if (first) {
> +			ret =3D tac_init_volume(tac_dev, tac_uaj_seq,
> +					      ARRAY_SIZE(tac_uaj_seq));
> +			if (ret) {
> +				dev_err(dev, "uaj vol init failed, err=3D%d\n", ret);
> +				goto io_init_err;
> +			}
> +
>  			if (tac_dev->hs_jack) {
>  				ret =3D tac5xx2_jack_init(tac_dev);
>  				if (ret) {

[Severity: Medium]
Can a race between tac_io_init() and tac5xx2_set_jack() leave jack and
button detection interrupts permanently disabled?

Commit "ASoC: tac5xx2-sdw: defer hw init flag after init completes" moved
tac_dev->first_hw_init_done =3D true to after tac_io_init() and
regcache_sync() in tac_update_status().  tac5xx2_set_jack() does not take
slave->sdw_dev_lock or any lock shared with tac_io_init(), so parallel sound
card registration and SoundWire attach can interleave:

CPU0                                      CPU1
tac_update_status()
  tac_io_init(..., first=3Dtrue)
    if (tac_dev->hs_jack)
    /* sees NULL, skips jack_init */
                                          tac5xx2_set_jack()
                                            tac_dev->hs_jack =3D hs_jack
                                            if (!tac_dev->first_hw_init_don=
e)
                                              return 0  <-- skips jack_init
  regcache_sync()
  tac_dev->first_hw_init_done =3D true

Neither path calls tac5xx2_jack_init(), leaving SDW_SCP_SDCA_INTMASK2 and
SDW_SCP_SDCA_INTMASK3 disabled for the rest of the boot session.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224124434.881-=
1-niranjan.hy@ti.com?part=3D4
