Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798117295;
	b=I6iqp0OXwRub0n9VuO0xymDQ0gkgOk0303CSwSEEvANvqkYQmT1/tAj1Vohw5Awi5LVa
	 A9rOxqwvuXeEDCSO7+MU7D0cfsEwAJO6qRMihSEqe4zYsD4vuYNg9qC0VCdq7dJ9/u6nF
	 Yf8xsYR45q9H4ABCU6NaAnChw+RwImaDRld0yY+22y5SsJJu++EhkpQvSpwbM+qnEs2X7
	 A7tdLYO6lZpgvt2kFne8q2B8dstkinTZ8EijVmZOt5NHK1GD/r/xHbxzC2zB8LNXLkqUM
	 rmuCIDt7ijCj7XZ6dTxwpw63CBiMyh0TlA09UhQcz2thxxXEXz5F9RTMme+3AHQo+xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798117295;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fIwLTWON4D0dkX7MYHOk8o+MiTpBI2P4cjhbQnfMRTM=;
	b=X7eZnRKFMhyW0Iohbc+qnWqIQnfld6YTqP6JGT06XJ8HYBLLhjtd9NNs07Cz1eX9Dtui
	 +USl1dE78WFW3z1htNzp3qBEvOJlvYPRUxZ1Px6fmMBGIk2s3RZfmPlWEqn63HU3BtmIs
	 MrlZ9nDDGdFywxtIqoRvbzSgZYuAjVzuN+50zZoITtD2NYtzjcj8P4IIxp4jOgxXY7Mg2
	 Sfv3Hs50auSY8vS5lsx35R2Zzz5sNfSdbW0z4gKoVzIUg7mcVRzFo867tm3zgo/BTQwsp
	 ZW2mVlNoleQocuc82gZEqQjYBKtTQdcNbjeoi/MWJoAZKz1hiYW9qUr45iuJkUMIgAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fx79gCHK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20460606A31A
	for <linux-sound@vger.kernel.org>; Thu, 24 Dec 2026 13:01:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fx79gCHK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE21E1F000D9;
	Thu, 24 Dec 2026 13:01:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798117295;
	bh=fIwLTWON4D0dkX7MYHOk8o+MiTpBI2P4cjhbQnfMRTM=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=fx79gCHK5C2WtwBxjdazJQzJhvfMb1mXFrgYtL5oFtEkADdBdFw5NUeMxLubT5lFy
	 IgP7F/r22YF4EVKQZ75mnk/185ngXyxz4UFCPGH8GWIsd90egYgwYdeQScn38ZoLpI
	 1DK3cG4letI9v7uvsijZF36OjrIvLi7XguhVq5XadPigQX1gzZ1ti7t+bJRuX1ogQh
	 26MpHlE/b3xiAUklcMXZo0FHYLa1r5aNjqRHDiIkK/sYxN66/koGS2FYbfDnut55Rx
	 c/9In60qs6uVvSjJV/aq9wrzaLrGw2pWgz+zsLABRK/sAjDtT06w8apMR8kTsHn9IS
	 n6twVDLExwJkg==
Message-ID: <sashiko-outbox-287335@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/4] ASoC: tac5xx2-sdw: use raw regmap for ACPI
 init-table writes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Niranjan H Y" <niranjan.hy@ti.com>, linux-sound@vger.kernel.org
In-Reply-To: <20261224124434.881-2-niranjan.hy@ti.com>
References: <20261224124434.881-1-niranjan.hy@ti.com>
 <20261224124434.881-2-niranjan.hy@ti.com>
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
Date: Thu, 24 Dec 2026 13:01:34 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] ASoC: tac5xx2-sdw: tac_update_status() error paths leave
  cache_only disabled
- [Medium] ASoC: tac5xx2-sdw: ignored errors in
  tac_sync_cache_from_raw_cache()
- [Medium] ASoC: tac5xx2-sdw: tac5xx2_sdca_dev_resume() races with
  tac_io_init()
- [Medium] ASoC: tac5xx2-sdw: fatal regcache_sync() on absent SDCA
  function registers
--

commit f7d6435464d439bc210c4a15407483237a0e5bc0
Author: Niranjan H Y <niranjan.hy@ti.com>

ASoC: tac5xx2-sdw: use raw regmap for ACPI init-table writes

This commit adds a raw 8-bit non-MBQ regmap for ACPI init-table writes and
REV_ID reads so paired 8-bit writes do not corrupt MBQ high bytes. It also
keeps the MBQ regmap in cache-only mode during tac_io_init(), prunes
non-mixer entries from tac_reg_default[], syncs TAC_AMP_LVL_CFG0/1 into
the MBQ cache on first probe, and aborts init if regcache_sync() fails.

> diff --git a/sound/soc/codecs/tac5xx2-sdw.c b/sound/soc/codecs/tac5xx2-sd=
w.c
> index 77011387eefc7..859cdc5fde25e 100644
> --- a/sound/soc/codecs/tac5xx2-sdw.c
> +++ b/sound/soc/codecs/tac5xx2-sdw.c

[ ... ]

> @@ -1768,6 +1554,20 @@ static void tac_generate_fw_name(struct sdw_slave =
*slave, char *name, size_t siz
>  			  part_id, bus->link_id, unique_id);
>  }
> =20
> +static void tac_sync_cache_from_raw_cache(struct tac5xx2_prv *tac_dev, u=
nsigned int reg)
> +{
> +	unsigned int lo, hi =3D 0;
> +
> +	if (regmap_read(tac_dev->raw_regmap, reg, &lo))
> +		return;
> +
> +	if (tac_sdca_mbq_size(tac_dev->dev, reg) > 1 &&
> +	    regmap_read(tac_dev->raw_regmap, SDW_SDCA_MBQ_CTL(reg), &hi))
> +		return;
> +
> +	regmap_write(tac_dev->regmap, reg, lo | (hi << 8));
> +}

[Severity: Medium]
Should tac_sync_cache_from_raw_cache() return an error instead of silently
ignoring failures?

raw_regmap has no cache, so regmap_read() performs a live SoundWire transfer
that can fail, and regmap_write() into the maple cache can also fail. If
either fails on TAC_AMP_LVL_CFG0 or TAC_AMP_LVL_CFG1 during first probe,
tac_io_init() still succeeds and the following regcache_sync() writes the
0x8 default (+21 dB on the inverted Amp Volume control) back to hardware,
overwriting the ACPI init-table limit.

Returning int and jumping to io_init_err on failure would match the rest of
tac_io_init().

[ ... ]

> @@ -1898,16 +1705,21 @@ static int tac_update_status(struct sdw_slave *sl=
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

[Severity: Medium]
Can tac5xx2_sdca_dev_resume() clear cache_only while tac_io_init() is using
raw_regmap?

tac_update_status() runs under slave->sdw_dev_lock, but
tac5xx2_sdca_dev_resume() does not hold slave->sdw_dev_lock or any driver
mutex. Once resume gets past sdw_slave_wait_for_init() (for example when
resuming from clock-stop mode 1 where initialization_complete is still
signaled), a concurrent unattach/re-attach can enter tac_io_init() while
resume clears cache_only:

CPU0 (resume)                     CPU1 (bus status)
tac5xx2_sdca_dev_resume()
  sdw_slave_wait_for_init()
                                  tac_update_status(ATTACHED)
                                    regcache_cache_only(regmap, true)
                                    tac_io_init()
                                      sdca_regmap_write_init(raw_regmap)
  regcache_cache_only(regmap, false)
  regcache_sync(regmap)
    <-- races with raw_regmap MBQ writes

Interleaving MBQ regmap transfers with the lockless paired 8-bit raw_regmap
writes in sdca_regmap_write_init() can corrupt the MBQ high byte on the bus.

> +	regcache_cache_only(tac_dev->regmap, false);
>  	if (ret) {
>  		dev_err(dev, "Device initialization failed: %d\n", ret);
>  		goto err_out;
>  	}

[Severity: Medium]
Do the error paths here and on regcache_sync() below leave cache_only
disabled while hw_init stays false?

On either failure, tac_update_status() jumps to err_out and autosuspends the
device with cache_only still false. Because tac5xx2_sdca_dev_suspend()
returns early when !tac_dev->hw_init, it does not re-enable cache_only, so
later ALSA mixer or DAPM accesses issue live SoundWire transactions against
an uninitialized or suspended slave instead of hitting the cache.

Clearing cache_only only after tac_io_init() succeeds and restoring
regcache_cache_only(tac_dev->regmap, true) if regcache_sync() fails would
avoid this.

>  	ret =3D regcache_sync(tac_dev->regmap);
> -	if (ret)
> -		dev_warn(dev, "Failed to sync regcache after init: %d\n", ret);
> +	if (ret) {
> +		dev_err(dev, "Failed to sync regcache after init: %d\n", ret);
> +		goto err_out;
> +	}
> =20
>  	tac_dev->hw_init =3D true;

[Severity: Medium]
Can making regcache_sync() failure fatal break variants that do not
implement every SDCA function in tac_reg_default[]?

tac_reg_default[] unconditionally populates SA, SM, and 13 UAJ Function 3
registers for all devices, and tac_regmap defines neither writeable_reg nor
no_sync_defaults. As a result, regcache_sync() writes every entry in
tac_reg_default[] even on variants without UAJ such as TAS2883.

If the peripheral responds with SDW_CMD_IGNORED (-ENODATA) for an
unimplemented function address, regcache_sync() fails, hw_init never becomes
true, and every subsequent tac_sdw_hw_params() call fails with -EINVAL.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224124434.881-=
1-niranjan.hy@ti.com?part=3D2
