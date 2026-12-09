Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796808267;
	b=DgeXSG4SjGKDh8rTJY5bujKD/wi1u+NH+RVLkahOes6X51NldFdAsgnR4umgHynUVasa
	 JmoyOzaEblzkdoZyYjIWq0mTkbXTuGXQUBPzlI5np0EpKnh5wlvdvS374Te3Qm7ywIWsn
	 nTs5r6VWOqFQslZ4CXaAKt9aCFKeLO4Oir9FU3Ym1a1IkzRuEZOIEmOUmQ6Hy3C8oFNcp
	 Fr4Q5TRmUebGGJxD3VkAF3S5SoIc9h9kcVFUxY1eyjcqjxObSQc9lcDEiwkbYQHfvcnay
	 S2537MDnAJSiYyzr7mIsTwyiVPcR2zuTgV03khV24/A94lLOBe9UovGUTM0xrDmRthQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796808267;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zL+smS4L1f7WF/wgbqfquzggrG/T7KYIrYHctwxIVJA=;
	b=bqUd1a7s0jv/YZ3TL7jf8X71OP4EIE/7tSLISbl1DzjylBkRJX5mX1ToSx4U+LiETvT6
	 sLQCpSuLy9hiMM7QDgAExfOgKqyCNSkFR44ktla70LLf+yJWIuaMbKbvUFiCaKzgY2yKJ
	 CHGxainyCqpCQ98TThx59J24UXq8D87M6ygjzVW7LV020Pt/L4Oh2l0tajUVBpLuFESZQ
	 aQvgCyMtvaSfI4xBPKXFoi1jGpyAwV/BXELhWMVRK0mJ2lDRkK05UVI0Ih8xcKcSBaMjJ
	 ok0xbNQhwjukU/kq7UEf4HgfJXfTF41kGS6deDhM02VJxENOwqWq3nGUqI9qQ5AoX6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="dtQH/4LE";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01BF1606A31D
	for <linux-sound@vger.kernel.org>; Wed,  9 Dec 2026 09:24:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dtQH/4LE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7AFAE1F0092B;
	Wed,  9 Dec 2026 09:24:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796808266;
	bh=zL+smS4L1f7WF/wgbqfquzggrG/T7KYIrYHctwxIVJA=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=dtQH/4LEf3kNvUoaDCBTMHt9OMavwymavWeuoYJTQDpn7SqetBOpPe6xpYClyf/Cp
	 tIrU/vuQRLPUlU06s3eoVTUj4kpkwx9kTMZI5QjO+dMvbFBdz+86T8MWaX4aUOpwnV
	 Grm1Zt7hQLQTWmuoXaL038hz9CdiS87XidihjmZfZsHgASYheVcX17vedX3Jb/Goxr
	 /ihSD7xlvZmbX7U0Afj1m9wJJlx3L6kWM4K48rkRNVMubGoC7lirfSXFkzqLZJlL93
	 1HNC8zR/d9h7ZwxG1TTETZw+us4Ghvb8biczmXlSGhfD1MYrKc746sYPUaGONhAWRH
	 MhorMiEgqy0Ag==
Message-ID: <sashiko-outbox-258386@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] ASoC: tac5xx2-sdw: use raw regmap for ACPI
 init-table writes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Niranjan H Y" <niranjan.hy@ti.com>, linux-sound@vger.kernel.org
In-Reply-To: <20261209084753.2533-1-niranjan.hy@ti.com>
References: <20261209084753.2533-1-niranjan.hy@ti.com>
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
Date: Wed, 09 Dec 2026 09:24:26 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] ASoC: tac5xx2-sdw: tac_io_init() overwrites Amp Volume cache
  on re-attach
- [Medium] ASoC: tac5xx2-sdw: unused TAC_GAIN_REG defaults clobber ACPI
  init values
- [Medium] ASoC: tac5xx2-sdw: tac_io_init() sets hw_init before exiting
  cache_only
- [Medium] ASoC: tac5xx2-sdw: tac_update_status() cache_only guard races
  with PM resume
- [Medium] ASoC: tac5xx2-sdw: tac_io_init() leaves SDCA regmap cache
  stale
- [Low] ASoC: tac5xx2-sdw: tac_raw_regmap comment falsely claims
  probe-only usage
--

commit 7838ddbaf60104dfb34985491952685feb89dddf
Author: Niranjan H Y <niranjan.hy@ti.com>

ASoC: tac5xx2-sdw: use raw regmap for ACPI init-table writes

This commit adds an uncached 8-bit raw SoundWire regmap for ACPI
function init-table writes, trims tac_reg_default[], and keeps the MBQ
regmap in cache-only mode during tac_io_init().

> diff --git a/sound/soc/codecs/tac5xx2-sdw.c b/sound/soc/codecs/tac5xx2-sd=
w.c
> index 6a658449decdf..6e268c3c254f8 100644
> --- a/sound/soc/codecs/tac5xx2-sdw.c
> +++ b/sound/soc/codecs/tac5xx2-sdw.c
> @@ -159,234 +160,8 @@ struct tac5xx2_prv {
>  };
> =20
>  static const struct reg_default tac_reg_default[] =3D {

[ ... ]

> +	{TAC_AMP_LVL_CFG0, 0x8},
> +	{TAC_AMP_LVL_CFG1, 0x8},
>  	/* SA */
>  	{TAC_MUTE_REG(SA, FU21, LEFT), 0x1},
>  	{TAC_MUTE_REG(SA, FU21, RIGHT), 0x1},

[Severity: Medium]
Can the six unused TAC_GAIN_REG entries left in tac_reg_default[]
overwrite ACPI init-table gain settings during regcache_sync()?

TAC_GAIN_REG(SA, FU23, LEFT/RIGHT), TAC_GAIN_REG(SM, FU113, LEFT/RIGHT),
and TAC_GAIN_REG(SM, FU11, LEFT/RIGHT) remain defaulted to 0x0 even
though no mixer control, DAPM widget, or driver write references them.
Because sdca_regmap_write_init() now bypasses tac_dev->regmap,
regcache_sync() after tac_io_init() can flush 0x0000 over platform gain
calibration programmed by the ACPI init-table.

[ ... ]

> @@ -581,6 +356,25 @@ static const struct regmap_config tac_regmap =3D {
>  	.use_single_write =3D true,
>  };
> =20
> +/*
> + * Raw 8-bit regmap for ACPI init-table writes =E2=80=94 bypasses MBQ se=
quencing.
> + *
> + * disable_locking is set intentionally: this regmap is used exclusively
> + * during probe for sequential ACPI init-table writes and is never acces=
sed
> + * concurrently, so locking overhead is unnecessary.  As a side effect,
> + * disable_locking suppresses debugfs registration for this regmap, which
> + * is desirable since reads without MBQ sequencing would corrupt the high
> + * byte of any MBQ register.
> + */
> +static const struct regmap_config tac_raw_regmap =3D {

[Severity: Low]
Is this comment accurate in claiming raw_regmap is only used during
probe?

tac_io_init() runs from tac_update_status(), which executes
asynchronously when the slave attaches and again at runtime after every
SDW_SLAVE_UNATTACHED transition.  What actually serializes raw_regmap
accesses is slave->sdw_dev_lock held by the SoundWire core around
update_status() callbacks.

[ ... ]

> @@ -1813,6 +1608,15 @@ static int tac_io_init(struct device *dev, struct =
sdw_slave *slave, bool first)
>  		}
>  		dev_dbg(dev, "smartamp init done\n");
> =20
> +		/*
> +		 *Align amp gain cache with init-table values so regcache_sync
> +		 * does not overwrite them.
> +		 */
> +		if (!regmap_read(tac_dev->raw_regmap, TAC_AMP_LVL_CFG0, &val))
> +			regmap_write(tac_dev->regmap, TAC_AMP_LVL_CFG0, val);
> +		if (!regmap_read(tac_dev->raw_regmap, TAC_AMP_LVL_CFG1, &val))
> +			regmap_write(tac_dev->regmap, TAC_AMP_LVL_CFG1, val);
> +
>  		if (first) {

[Severity: Medium]
Does syncing TAC_AMP_LVL_CFG0 and TAC_AMP_LVL_CFG1 outside the if (first)
guard overwrite user Amp Volume settings on re-attach?

On SDW_SLAVE_UNATTACHED, tac_update_status() clears hw_init while keeping
first_hw_init_done set, so re-attach calls tac_io_init() with
first =3D=3D false.  sdca_regmap_write_init() resets those registers in
hardware to the ACPI init-table defaults, and these unconditional reads
and writes then clobber the cached user Amp Volume before regcache_sync()
can restore it.  Restricting this sync to if (first) would match how
tac_spk_seq is handled below.

[ ... ]

> @@ -1834,7 +1638,7 @@ static int tac_io_init(struct device *dev, struct s=
dw_slave *slave, bool first)
>  	}
> =20
>  	if (tac_dev->uaj_func_data) {
> -		ret =3D sdca_regmap_write_init(dev, tac_dev->regmap,
> +		ret =3D sdca_regmap_write_init(dev, tac_dev->raw_regmap,
>  					     tac_dev->uaj_func_data);

[Severity: Medium]
Does writing the function init-tables through raw_regmap leave
tac_dev->regmap's cache stale for the remaining SDCA defaults?

Only TAC_AMP_LVL_CFG0 and TAC_AMP_LVL_CFG1 are read back into
tac_dev->regmap, while 34 SDCA control defaults remain in
tac_reg_default[].  Because regcache_mark_dirty() sets no_sync_defaults,
regcache_sync() skips registers still holding their default value,
leaving the cache out of sync with hardware values written by the ACPI
init-table.

As a result, ALSA reads such as UAJ Playback/Capture Volume report stale
defaults, and regmap_update_bits() in volume controls and DAPM widgets
skips hardware writes whenever the requested value matches the stale
cached default.  Dropping cached defaults with regcache_drop_region()
after init-table writes, as the SDCA class driver does, would avoid
this desynchronization.

[ ... ]

> @@ -1901,13 +1705,16 @@ static int tac_update_status(struct sdw_slave *sl=
ave,
>  	pm_runtime_get_noresume(tac_dev->dev);
> =20
>  	regcache_mark_dirty(tac_dev->regmap);
> -	regcache_cache_only(tac_dev->regmap, false);
> +
> +	/* Keep MBQ regmap cached during io_init to avoid race with raw_regmap.=
 */
> +	regcache_cache_only(tac_dev->regmap, true);
>  	ret =3D tac_io_init(&slave->dev, slave, first);
>  	if (ret) {
>  		dev_err(dev, "Device initialization failed: %d\n", ret);
>  		goto err_out;
>  	}
> =20
> +	regcache_cache_only(tac_dev->regmap, false);
>  	ret =3D regcache_sync(tac_dev->regmap);
>  	if (ret)
>  		dev_warn(dev, "Failed to sync regcache after init: %d\n", ret);

[Severity: Medium]
Can tac_sdw_hw_params() race with cache_only still enabled because
tac_io_init() sets tac_dev->hw_init =3D true before returning?

CPU0                              CPU1
tac_update_status()
  regcache_cache_only(..., true)
  tac_io_init()
    tac_dev->hw_init =3D true
                                  tac_sdw_hw_params()
                                    if (!tac_dev->hw_init) // false
                                    tac_clear_latch()
                                      regmap_update_bits(TAC_INT_CFG)
                                        <-- -EBUSY (volatile + cache_only)
  regcache_cache_only(..., false)
  regcache_sync()

tac_sdw_hw_params() only checks tac_dev->hw_init and does not take
slave->sdw_dev_lock, and runtime PM resume is skipped if the device is
already RPM_ACTIVE (for example during a re-attach while a stream is
open).  Under cache_only, volatile TAC_INT_CFG and TAC_SDCA_ACTUAL_PS
reads fail with -EBUSY, and the volatile TAC_SDCA_REQUESTED_PS write is
silently dropped so polling fails with -ETIMEDOUT.  Moving
tac_dev->hw_init =3D true after regcache_cache_only(tac_dev->regmap, false)
and regcache_sync() closes this window.

[Severity: Medium]
Does setting cache_only here actually prevent MBQ regmap traffic from
racing with raw_regmap during tac_io_init()?

CPU0                              CPU1
sdw_bus_probe()
  tac_update_status()
    pm_runtime_set_active()       // fails -EAGAIN, stays RPM_SUSPENDED
    first_hw_init_done =3D true
    regcache_cache_only(..., true)
    tac_io_init()
      sdca_regmap_write_init(raw)
                                  pm_runtime_resume()
                                    tac5xx2_sdca_dev_resume()
                                      sdw_slave_wait_for_init() // done
                                      regcache_cache_only(..., false)
                                      regcache_sync()
                                        <-- concurrent MBQ + raw I/O

When the slave enumerates before tac_sdw_probe(),
sdw_handle_slave_status() already signals initialization_complete, and
pm_runtime_set_active() fails with -EAGAIN because pm_runtime_enable()
already ran.  A concurrent runtime resume then clears cache_only and runs
regcache_sync() without slave->sdw_dev_lock while tac_io_init() is
issuing lockless paired 8-bit MBQ writes on raw_regmap, corrupting the
latched high byte (or hitting WARN_ON(map->cache_only) in regcache_sync()
on a runtime re-attach).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209084753.2533=
-1-niranjan.hy@ti.com?part=3D1
