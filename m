Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798117300;
	b=W25+cljA1zWWW+KwkBxvjTZALPVI1WChW/zcNRKgnEwNGgvEth/4uxgODNxksSo94izl
	 Fpg2YLajXcv8uwH+WNeDIZuktQZk3tBhN0sDcrRlEvSYAjqj0Wuci6vbu51RDD3RTKYk+
	 xqtQUybNF584CswFyT00KAaviRHmzCXIgUwK4e5gli4de3XWvOt/KKADNMgkV6Rv/khX3
	 158j4D89ci2qDlJf+wTNs7Ch38Qf+Fa8aAaywn1KeXfRv6ZbkxiIxUEijM1v7AEXv4cPw
	 2sQPqaktwC51JH/yNF9q9QRQUzw2OJsOb8ODJx6m3p+Ip87Yyg07p2GgAOnx89miihg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798117300;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=U7tYzSmG6oqQD8KTWTE8Dy6wKwee/LxKxYDTzDWTnpw=;
	b=F0j1QMMxCQlFP86xwzOGBXJ4TiwMfUHgz9vmJc2tpVXLJcMxQIeGQ8wg9VLTxHaM0Wzr
	 JFxLLoL/fi8QkDN13VrTnfcMFjbGKq8HCOR+sUQTcmFoKkoUq74fl6MobPKwmLND1ADU9
	 rjgzSDfDLBJlegeqGotcxjnowiOHwL78H5eIxs/Oq/YT8ayPpns678f43YtwiAv0JPNMu
	 LlA8htXjcmq450UfNDt7oUYO6RYHuaO7sz0imM6bgy472zP4AQ687kbsyfvdjXn4lqHxV
	 04BhUVJr/L9WzViMhEkTIi5JipFRAOcittRK1Gj16aI1hErMpAaHWuTwkpJRpLuy4og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZxIpxaRs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7104606A31F
	for <linux-sound@vger.kernel.org>; Thu, 24 Dec 2026 13:01:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZxIpxaRs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 702E11F000D9;
	Thu, 24 Dec 2026 13:01:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798117300;
	bh=U7tYzSmG6oqQD8KTWTE8Dy6wKwee/LxKxYDTzDWTnpw=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=ZxIpxaRsxX6QdjZPhyRgPYCDAPUpVbBdo7/UifzojHX90WMvtpIxgWTPUe6vqNp/o
	 zZhqEJhL7Nq0zJGOAwAws6sq7DVelYrOmeTvdZk4Ggv+jdMLkB9CsTPG9PIwnsCk9P
	 tb+DnIDA64BAa+/fcRCvOTBlFidV5mUvazKJqW/otTz65scPICBKdeg/84nOmNiAR2
	 Cnx1HhhSQuYDWDSVm3l57rvm9KPWkGFqySu0QlfAZDD9Zoev7fcIcbAQNHRINGGMHo
	 JwDL+HqnATRHMygOpmTbYXHcYNqE582Cclt9Ra2TqxJh6A4cHbUDfykUIfmZ10tYBq
	 Dny52XXYsxpHg==
Message-ID: <sashiko-outbox-287336@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/4] ASoC: tac5xx2-sdw: defer hw init flag after init
 completes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Niranjan H Y" <niranjan.hy@ti.com>, linux-sound@vger.kernel.org
In-Reply-To: <20261224124434.881-1-niranjan.hy@ti.com>
References: <20261224124434.881-1-niranjan.hy@ti.com>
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
Date: Thu, 24 Dec 2026 13:01:40 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] ASoC: tac5xx2-sdw: lost jack init race between
  tac5xx2_set_jack() and attach
- [Medium] ASoC: tac5xx2-sdw: deferred first_hw_init_done skips resume
  init wait
- [Medium] ASoC: tac5xx2-sdw: lockless unordered hw_init and
  first_hw_init_done races
- [Low] ASoC: tac5xx2-sdw: commit message contradicts cache_only order
- [Low] ASoC: tac5xx2-sdw: missing Fixes trailer for commit 38c89fededd5
--

commit ec43bd88234462d092fb2bdb5b33e9a55317e723
Author: Niranjan H Y <niranjan.hy@ti.com>

> ASoC: tac5xx2-sdw: defer hw init flag after init completes
>
> tac_dev->hw_init was set inside tac_io_init() while cache_only was
> still active. tac_sdw_hw_params() only checks hw_init and does not
> hold slave->sdw_dev_lock, so a concurrent hw_params call during
> re-attach could pass the hw_init guard while the regmap is still in
> cache_only mode, causing regmap_update_bits() to return -EBUSY and
> power state polling to fail with -ETIMEDOUT.
>
> Move tac_dev->hw_init =3D true to after regcache_cache_only(false) and
> regcache_sync() in tac_update_status() so hw_params can only proceed
> once the regmap is fully ready. Move first_hw_init_done=3Dtrue to after
> hw_init=3Dtrue.

[Severity: Low]
Is this commit message accurate about cache_only being active when
hw_init was set?

In tac_update_status(), regcache_cache_only(tac_dev->regmap, false) is
already called before tac_io_init().  Keeping cache_only active during
tac_io_init() is only introduced later in commit "ASoC: tac5xx2-sdw: use
raw regmap for ACPI init-table writes".  In this patch alone, moving
tac_dev->hw_init =3D true only defers it past regcache_sync().

> Signed-off-by: Niranjan H Y <niranjan.hy@ti.com>

[Severity: Low]
This fixes the premature hw_init and first_hw_init_done assignments.
Should it include:

  Fixes: 38c89fededd5 ("ASoC: tac5xx2-sdw: add soundwire based codec driver=
")

> diff --git a/sound/soc/codecs/tac5xx2-sdw.c b/sound/soc/codecs/tac5xx2-sd=
w.c
> index 26a7a0673ee44..77011387eefc7 100644
> --- a/sound/soc/codecs/tac5xx2-sdw.c
> +++ b/sound/soc/codecs/tac5xx2-sdw.c

[ ... ]

> @@ -1894,7 +1892,6 @@ static int tac_update_status(struct sdw_slave *slav=
e,
> =20
>  	if (!tac_dev->first_hw_init_done) {
>  		pm_runtime_set_active(tac_dev->dev);
> -		tac_dev->first_hw_init_done =3D true;
>  		first =3D true;
>  	}
> =20
> @@ -1912,6 +1909,9 @@ static int tac_update_status(struct sdw_slave *slav=
e,
>  	if (ret)
>  		dev_warn(dev, "Failed to sync regcache after init: %d\n", ret);
> =20
> +	tac_dev->hw_init =3D true;
> +	if (first)
> +		tac_dev->first_hw_init_done =3D true;

[Severity: Medium]
Can deferring first_hw_init_done until after tac_io_init() and
regcache_sync() cause tac5xx2_jack_init() to be skipped permanently?

tac_update_status() runs under slave->sdw_dev_lock, while
tac5xx2_set_jack() is called asynchronously by the ASoC machine driver
without that lock.  Once tac_io_init() checks tac_dev->hs_jack, it still
runs HID init and regcache_sync() while first_hw_init_done is false:

CPU0                                CPU1
tac_update_status()
  tac_io_init()
    if (tac_dev->hs_jack) /* NULL */
    sdca_regmap_write_init(hid)
                                    tac5xx2_set_jack()
                                      tac_dev->hs_jack =3D hs_jack
                                      if (!tac_dev->first_hw_init_done)
                                        return 0  <-- skips jack init
  regcache_sync()
  tac_dev->first_hw_init_done =3D true

Neither path then calls tac5xx2_jack_init(), leaving
SDW_SCP_SDCA_INTMASK2 and SDW_SCP_SDCA_INTMASK3 disabled so headset jack
and HID button interrupts never fire until another set_jack() call or
driver rebind.

[Severity: Medium]
Does leaving first_hw_init_done false throughout tac_io_init() bypass
the initialization wait in tac5xx2_sdca_dev_resume()?

tac_sdw_probe() enables runtime PM while the device is still
RPM_SUSPENDED, so pm_runtime_set_active() in tac_update_status() fails
with -EAGAIN in __pm_runtime_set_status() and leaves the device
RPM_SUSPENDED.  If tac_component_probe() or soc_pcm_open() triggers a
runtime resume while tac_io_init() is still running,
tac5xx2_sdca_dev_resume() now sees !tac_dev->first_hw_init_done and
returns 0 early instead of waiting in sdw_slave_wait_for_init().

The device then transitions to RPM_ACTIVE before initialization finishes,
skipping tac5xx2_sdca_headset_detect() and letting tac_sdw_hw_params()
fail with -EINVAL while hw_init is still false.

[Severity: Medium]
Are these plain stores to hw_init and first_hw_init_done safe against
lockless readers in tac_sdw_hw_params() and tac5xx2_sdca_dev_suspend()?

tac_update_status() updates both flags under slave->sdw_dev_lock, while
tac_sdw_hw_params(), tac5xx2_set_jack(), tac5xx2_sdca_dev_suspend(), and
tac5xx2_sdca_dev_resume() read them without holding that lock or using
release/acquire ordering.  Deferring hw_init =3D true also widens the
window where system suspend skips putting the regmap into cache-only
mode, since pm_runtime_get_noresume() does not block system suspend:

CPU0                                CPU1
tac_update_status()
  regcache_cache_only(..., false)
  tac_io_init()
                                    tac5xx2_sdca_dev_system_suspend()
                                      tac5xx2_sdca_dev_suspend()
                                        if (!tac_dev->hw_init)
                                          return 0  <-- skips cache_only
  regcache_sync()
  tac_dev->hw_init =3D true

On weakly ordered architectures such as ARM64, the plain store to
first_hw_init_done can also become visible before hw_init =3D true or prior
init writes.  In addition, checking !tac_dev->hw_init without locking in
tac_sdw_hw_params() still allows a concurrent unattach or suspend to set
cache_only right after the check and cause -EBUSY or -ETIMEDOUT.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224124434.881-=
1-niranjan.hy@ti.com?part=3D1
