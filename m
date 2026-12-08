Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796735279;
	b=2G+Tlbqwu68hYiSCJOtjcV9t5gTR9foNVbQXl5+1GbPx++TAcaL0QOXY+cszxQScz45r
	 SGMpgcWsltalxCPAbDK07YxI78ougS7rjfhQFENN7J824NuzpeQXbnd+Bcoa/ugq59Jbs
	 PA6RUTIssJETrgWAWgsEIK3joAnCDcIgGzbFwD15U6ZPlFIcmnp1QLvsj9Z+ciI3dUDa2
	 fuD4vC09KQVANrkBNM/K3R0EwebFZpEx3TdR3LpHjLfOdEYe0LBxlnXNLNWG6cAzkhYnk
	 FVgJDIuHq5sbkZk4G5Jo7VJfFeB3DlqZvl2sql6fFJBXdCNgAN/fYgFteHwA6vcZ5hA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796735279;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=TtBs8KCN5ep/z1WjYCxhA465cJ1UcCWKru0VRp892GI=;
	b=IldrIQa8PHaM6QP85T1G50E06NWcW5okkvqMvDxRg3Y+AtgaPof7OBkKT8u5J6UPWFCu
	 VoAjuYZPgbNW4SNJM+VtBza19qVkzBLSHUBUa9r2EMSOzQOIOrF42S1Z0xy24M9eRjj3y
	 uOw/EDBMqqJ2zJ15rHHJU2QiYpGYHVFx4G8voXYa3fY35SLMdm4zzFlpZo9qhjfhZPEV8
	 EYaBzHwHTLl8m4AhYA+v/P/aFvwqJPgxfmT3ZWMyDtDGnkmIQ4ouU6Cc7b6V6jjH1p3s6
	 ABVPYi84r8OBqI94vJC/tlsPnOS85TWywHtS4QVBvo08vL5dLBUY9EBifxJNtxBGnww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D9HFo+HV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 880A9606A31D
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 13:07:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D9HFo+HV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E5FF1F0092B;
	Tue,  8 Dec 2026 13:07:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796735279;
	bh=TtBs8KCN5ep/z1WjYCxhA465cJ1UcCWKru0VRp892GI=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=D9HFo+HV+1HPG6arX5PBA22aGUcvPt6AfHsE5T+ptkWtCUi4tO/jyBisjkhNahvZ/
	 Kpu8VOEuQuT7hsjEPRdDpLkHGDX1q2SyMCji7Fdy7ntY10+r/8ReoZEFmOpKFIhZZy
	 n1jsUmlHRQ+rgK/BolC8nT05sNGrt6hzvZ69/DZjcp/Vpk9zHmefot9Xvg4UAGFVm6
	 m8740oPaqUS1EbF4X6uGVuABl11N7hdMcGPnNQaJW5FKtYtgLKBinlCnDJQ5rl3lwo
	 Z+/rp0rRLUf+BhReo6BogNg6l09nz2i89ofdZMFAlTALyjx8gfj/A0pjEi4jc1zQoZ
	 cBbXIkw19lG1A==
Message-ID: <sashiko-outbox-256575@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] ASoC: tac5xx2-sdw: use raw regmap for ACPI
 init-table writes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Niranjan H Y" <niranjan.hy@ti.com>, linux-sound@vger.kernel.org
In-Reply-To: <20261208125316.1322-2-niranjan.hy@ti.com>
References: <20261208125316.1322-1-niranjan.hy@ti.com>
 <20261208125316.1322-2-niranjan.hy@ti.com>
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
Date: Tue, 08 Dec 2026 13:07:58 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] ASoC: tac5xx2-sdw: missing select REGMAP_SOUNDWIRE causes link
  failure
- [High] ASoC: tac5xx2-sdw: raw_regmap init writes desync and get
  clobbered by regcache
- [Medium] ASoC: tac5xx2-sdw: unshared regmap locks allow concurrent MBQ
  interleaving
- [Low] ASoC: tac5xx2-sdw: unnamed tac_raw_regmap collides in regmap
  debugfs
--

commit 19506548af88cbdfe05dd824c4cb647fea723692
Author: Niranjan H Y <niranjan.hy@ti.com>

ASoC: tac5xx2-sdw: use raw regmap for ACPI init-table writes

This commit adds an uncached 8-bit SoundWire regmap and switches the
four sdca_regmap_write_init() calls in tac_io_init() to use it instead
of the cached MBQ regmap.

> diff --git a/sound/soc/codecs/tac5xx2-sdw.c b/sound/soc/codecs/tac5xx2-sd=
w.c
> index 6a658449decdf..66eb14ebeeec4 100644
> --- a/sound/soc/codecs/tac5xx2-sdw.c
> +++ b/sound/soc/codecs/tac5xx2-sdw.c

[ ... ]

> @@ -581,6 +582,15 @@ static const struct regmap_config tac_regmap =3D {
>  	.use_single_write =3D true,
>  };
> =20
> +/* Raw 8-bit regmap for ACPI init-table writes =E2=80=94 bypasses MBQ se=
quencing */
> +static const struct regmap_config tac_raw_regmap =3D {
> +	.reg_bits =3D 32,
> +	.val_bits =3D 8,
> +	.max_register =3D 0x47FFFFFF,
> +	.use_single_read =3D true,
> +	.use_single_write =3D true,
> +};

[Severity: Medium]
Can concurrent MBQ accesses on tac_dev->regmap and tac_dev->raw_regmap
interleave on the SoundWire bus?

Neither tac_raw_regmap nor tac_regmap shares a lock, so each creates its
own internal mutex.  In tac_update_status(), regcache_cache_only() is
cleared before tac_io_init() runs sdca_regmap_write_init() on
raw_regmap, allowing live MBQ traffic from ALSA controls or DAPM to
interleave with the paired 8-bit init-table writes:

CPU0 (tac_update_status)          CPU1 (ALSA kcontrol)
regcache_cache_only(regmap, false)
tac_io_init()
  sdca_regmap_write_init(raw_regmap)
    regmap_write(MBQ_CTL(reg), hi)
                                  regmap_sdw_mbq_write_impl()
                                    sdw_write_no_pm(MBQ_CTL(r2), hi2)
                                    sdw_write_no_pm(r2, lo2)
    regmap_write(reg, lo)  <-- latches hi2 instead of hi

This can corrupt the peripheral's MBQ holding register and write the
wrong 16-bit value.  Sharing a single mutex across both regmaps via
.lock, .unlock, and .lock_arg would serialize the bus transfers.

[Severity: Low]
Will leaving .name unset here cause a debugfs directory collision with
tac_regmap?

Both tac_raw_regmap and tac_regmap omit .name and are attached to
&peripheral->dev in tac_sdw_probe(), with raw_regmap registered first.
When CONFIG_DEBUG_FS is enabled, regmap_debugfs_init() falls back to
dev_name(map->dev) for both, so raw_regmap claims the directory and
tac_dev->regmap fails with -EEXIST, logging an error on every probe and
leaving the primary cached regmap without debugfs entries.  Setting a
distinct .name on tac_raw_regmap avoids the collision.

[ ... ]

> @@ -1805,7 +1815,7 @@ static int tac_io_init(struct device *dev, struct s=
dw_slave *slave, bool first)
>  	}
> =20
>  	if (tac_dev->sa_func_data) {
> -		ret =3D sdca_regmap_write_init(dev, tac_dev->regmap,
> +		ret =3D sdca_regmap_write_init(dev, tac_dev->raw_regmap,
>  					     tac_dev->sa_func_data);

[Severity: High]
Does writing the ACPI init tables through raw_regmap leave
tac_dev->regmap's cache out of sync and cause regcache_sync() to clobber
those registers?

All four sdca_regmap_write_init() calls in tac_io_init() now bypass
tac_dev->regmap's REGCACHE_MAPLE cache, which is pre-populated from
tac_reg_default with no_sync_defaults unset.  Immediately afterward,
tac_update_status() flushes the cache back to hardware (and
tac5xx2_sdca_dev_resume() does the same on every resume):

sound/soc/codecs/tac5xx2-sdw.c:tac_update_status() {
	...
	regcache_mark_dirty(tac_dev->regmap);
	regcache_cache_only(tac_dev->regmap, false);
	ret =3D tac_io_init(&slave->dev, slave, first);
	...
	ret =3D regcache_sync(tac_dev->regmap);
}

Any ACPI init-table register overlapping tac_reg_default is overwritten
back to its hardcoded default on attach and resume, defeating the init
table for those MBQ and 8-bit controls.  The stale cache entries also
cause stale reads and clobbered bitfields when regmap_update_bits()
runs on tac_dev->regmap.

[ ... ]

> @@ -2044,6 +2054,11 @@ static s32 tac_sdw_probe(struct sdw_slave *periphe=
ral,
>  	tac_dev->rev_id =3D 0x0;
>  	dev_set_drvdata(dev, tac_dev);
> =20
> +	tac_dev->raw_regmap =3D devm_regmap_init_sdw(peripheral, &tac_raw_regma=
p);
> +	if (IS_ERR(tac_dev->raw_regmap))
> +		return dev_err_probe(dev, PTR_ERR(tac_dev->raw_regmap),
> +				     "Failed to init raw regmap");

[Severity: High]
Should SND_SOC_TAC5XX2_SDW in sound/soc/codecs/Kconfig also select
REGMAP_SOUNDWIRE?

SND_SOC_TAC5XX2_SDW currently selects only REGMAP_SOUNDWIRE_MBQ, but
devm_regmap_init_sdw() depends on regmap-sdw.o under
CONFIG_REGMAP_SOUNDWIRE.  Configurations that enable
SND_SOC_TAC5XX2_SDW without another driver selecting REGMAP_SOUNDWIRE
will fail to link with an undefined reference to
__devm_regmap_init_sdw.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208125316.1322=
-1-niranjan.hy@ti.com?part=3D2
