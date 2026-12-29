Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798521919;
	b=Dtdd42VOkaQbZaEKQjbG4XWvpIgCsS7YhpzyQAwckj0ekcBiffRuc8UAOPb9zqRkHOG1
	 qUkk9QQ9fQa0o8EK4fGL6MSvsL7kQiX/4uhbxt0yh2wZWm/02efUdclhnUp8HnNOtXvtJ
	 bM/UlYQEJHvnubBsliwgRAFNdvt4VqmCMLcuemha3HqDFAIeiDhkSqkb1duvVcoRW71l6
	 TXceFxumh5Btbin9ffu9+UXaXLGeERdikCImtwI38B3Rhf546C4PkSQooZNpBbh8IkBzy
	 U+bT3vguPqDX1ULA9HUXQFm3O1kz+6xh4dbDJGanNsnWvTMxUV9YnPNo34sr+km5u3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798521919;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fPp6M1dkyYmZNlVeGRvxwBcaNgBmq1f8tmCrqwx2vx8=;
	b=GBIRvSbJqqOPnO0TAAyj17a3+IKM/1wpxLua8KHorsYeY+ttuir8ETtGiiD194TigOdM
	 nrsj7Pzn4MNW5hN1AZ6aCQay4u7NENNDN2rtyo7lT8sz89MMcrwU0xglf9LKJHe1TkYVq
	 6wXlXib4XkRfG6GD/Ix1cDLtOoUU3ZGUgOIV6/PBRzVwpIg3J6ShKSlwbudDgM0ubdOAb
	 1du+7nchXYUyujF7QOS8ukl/cQFKGw4nNASCoMQ+8WvpAO55X/8z2+ft4E+/vhGuRNXR/
	 Qmt/g8Cy/2qs01JJus4nkWWT2NQE8qrCiXXQKh2KZqY7NRwk97dD0M2vObG9mwKtLVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kPnnx3vW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01A70606A684
	for <linux-sound@vger.kernel.org>; Tue, 29 Dec 2026 05:25:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kPnnx3vW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 697551F000D9;
	Tue, 29 Dec 2026 05:25:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798521918;
	bh=fPp6M1dkyYmZNlVeGRvxwBcaNgBmq1f8tmCrqwx2vx8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kPnnx3vWPXJP20ZIj/wwv7fuGgXTI33RcAJwCfJSw6Ay13LGVIQSTWe2CoOhR3YV7
	 D9fl1jJnSzm76y79Kt1O6TM88Xr6hmeIHLsU+gwhYE4s0BHF0deBh8keeSSiW2PCu+
	 HvSSpzZ7iJTk446NO4cctL1U9Vpjo/5v6l5gz4FnT9uA7dYclJYv6sVjdQPboBYVLX
	 9LBwR8D0H+WV0HoxB8zEG4IL43o0xUuV+hqk9fQCM9Nis1qiz/BN02kO5oUq5gMF4O
	 ze6jfUVuR/Ko/Y2oFGRX0SvF404StwWjsz20EMtdilupmajpHNUyDuieRHiNebmkZ9
	 vawKfNpqJZGew==
Message-ID: <sashiko-outbox-291174@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] ASoC: codec: pcm1681: Establish contact with the DAC
 from prepare
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mohammad Rafi Shaik" <mohammad.rafi.shaik@oss.qualcomm.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261229051135.3517643-1-mohammad.rafi.shaik@oss.qualcomm.com>
References: <20261229051135.3517643-1-mohammad.rafi.shaik@oss.qualcomm.com>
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
Date: Tue, 29 Dec 2026 05:25:18 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] ASoC: pcm1681: system resume leaves active streams stuck in
  cache-only mode
- [Medium] ASoC: pcm1681: priv->ready and cache-only stay stale after
  host stops SCK
- [Medium] ASoC: pcm1681: clearing cache_only before poll races with
  kcontrol writes
- [Medium] ASoC: pcm1681: regcache_mark_dirty() skips default writes if
  SCK stays on
- [Low] ASoC: pcm1681: unconditional regcache_mark_dirty() breaks
  partial-sync retry
--

commit 2d5f84f5e6b386995a7ea2a9ab77ce1b72984939
Author: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>

ASoC: codec: pcm1681: Establish contact with the DAC from prepare

This commit keeps the pcm1681 regmap in cache-only mode across probe and
runtime resume, and adds a DAI prepare callback that polls the zero-detect
status register until the DAC responds before syncing the register cache.

Link: https://lore.kernel.org/all/20261204173012.3644350-1-mohammad.rafi.sh=
aik@oss.qualcomm.com/

> diff --git a/sound/soc/codecs/pcm1681.c b/sound/soc/codecs/pcm1681.c
> index 2aae372389ad6..459bde9243903 100644
> --- a/sound/soc/codecs/pcm1681.c
> +++ b/sound/soc/codecs/pcm1681.c

[ ... ]

> @@ -90,21 +95,67 @@ struct pcm1681_private {

[ ... ]

> +static int pcm1681_ensure_ready(struct pcm1681_private *priv, struct dev=
ice *dev)
>  {
> -	unsigned long rate =3D clk_get_rate(priv->sck);
> +	unsigned int val;
> +	int err =3D 0, ret;
> +
> +	if (priv->ready)
> +		return 0;
> +
> +	regcache_cache_only(priv->regmap, false);
> =20
>  	/*
> -	 * sck is optional, so there may be no clock to wait on, and its rate
> -	 * is not always discoverable. Only wait when the cycle count can be
> -	 * converted into a delay.
> +	 * The status register is volatile, so the read is not served from the
> +	 * cache and fails for as long as the device does not answer.
>  	 */
> -	if (rate)
> -		fsleep(DIV_ROUND_UP_ULL(PCM1681_SCK_SETTLE_CYCLES *
> -					(u64)USEC_PER_SEC, rate));
> +	ret =3D read_poll_timeout(regmap_read, err, !err, PCM1681_READY_POLL_US,
> +				PCM1681_READY_TIMEOUT_US, false, priv->regmap,
> +				PCM1681_ZERO_DETECT_STATUS, &val);
> +	if (ret) {
> +		if (err)
> +			ret =3D err;
> +		goto err_cache_only;
> +	}

[Severity: Medium]
Can clearing cache-only mode before read_poll_timeout() race with concurrent
mixer kcontrol writes?

pcm1681_prepare() runs under card->pcm_mutex, while mixer kcontrols run
under card->controls_rwsem and write to priv->regmap concurrently while
pcm1681_ensure_ready() sleeps between poll iterations:

CPU0                                CPU1
pcm1681_prepare()
  pcm1681_ensure_ready()
    regcache_cache_only(map, false)
    read_poll_timeout(...)
      /* DAC still resetting */
                                    snd_ctl_elem_write()
                                      soc_put_volsw()
                                        regmap_update_bits()  <-- -ENXIO
                                          map->cache_ops->drop(reg, reg + 1)

The kcontrol write fails with -ENXIO, and _regmap_raw_write_impl() evicts
the inclusive pair [reg, reg + 1] from REGCACHE_MAPLE.  Even if the poll
later succeeds, regcache_sync() skips the evicted registers, leaving the
hardware at reset defaults (such as 0 dB full volume or unmuted).

Polling with regmap_read_bypassed() while keeping cache-only enabled until
the DAC answers would avoid exposing live writes during the reset window.

> +	/*
> +	 * The reset the device has just come out of left its registers at
> +	 * their defaults, so only the values that differ from them have to be
> +	 * replayed, which is what marking the cache dirty asks for.
> +	 */
> +	regcache_mark_dirty(priv->regmap);
> +	ret =3D regcache_sync(priv->regmap);

[Severity: Medium]
Will calling regcache_mark_dirty() here skip default-valued writes when sck
is never gated?

sck is optional, and may also be always-on or shared with another consumer,
so the DAC does not reset during runtime suspend and keeps its previous
non-default register values.  Because runtime resume now leaves the regmap
in cache-only mode, a subsequent pcm1681_hw_params() or mixer write that
reverts a register to its default value (for example, disabling de-emphasis
in PCM1681_DEEMPH_CONTROL when switching from 44.1 kHz to 96 kHz) only
updates the cache.

regcache_mark_dirty() sets map->no_sync_defaults =3D true, so regcache_sync=
()
skips any register whose cached value matches pcm1681_reg_defaults[],
leaving the hardware stuck at the stale non-default setting.

> +	if (ret) {
> +		dev_err(dev, "Failed to sync regcache: %d\n", ret);
> +		goto err_cache_only;
> +	}

[Severity: Low]
Does the unconditional regcache_mark_dirty() also break regmap's
partial-sync retry handling?

When regcache_sync() fails partway through after writing some non-default
registers, regmap keeps cache_dirty =3D true and clears no_sync_defaults =3D
false so the next retry writes all cached registers, including defaults.
If a partially written register is reverted to its default while cache-only
is re-enabled, calling regcache_mark_dirty() again on the next
pcm1681_prepare() re-enables no_sync_defaults and leaves the hardware out of
sync with the cache until the next suspend.

Marking the cache dirty once in pcm1681_i2c_probe() alongside
regcache_cache_only(priv->regmap, true) (matching pcm1681_runtime_suspend())
would preserve regmap's retry behavior.

[ ... ]

> @@ -430,6 +503,7 @@ static int pcm1681_runtime_suspend(struct device *dev)
>  	 */
>  	regcache_cache_only(priv->regmap, true);
>  	regcache_mark_dirty(priv->regmap);
> +	priv->ready =3D false;

[Severity: Medium]
Can priv->ready and cache-only mode go stale once the host stops driving
sck?

pcm1681_runtime_suspend() is the only post-probe site that clears
priv->ready and re-enables cache-only mode, and pcm1681_dai_ops has no
hw_free or shutdown callback.  On stream close, soc_pcm_clean() runs CPU
DAI shutdown (stopping sck on host-gated platforms such as q6i2s_lpass_dai)
before runtime PM suspends the codec, which is deferred by use_pmdown_time
(5 s default) and the 100 ms autosuspend delay, or never runs under
!CONFIG_PM or power/control=3Don.

During that unclocked window, mixer writes or a back-to-back stream's
pcm1681_hw_params() hit the clockless DAC with live I2C writes, failing
with -ENXIO and dropping cache entries.  If the next stream's
pcm1681_prepare() runs before runtime suspend, pcm1681_ensure_ready()
returns early on priv->ready, skipping both the reset poll and
regcache_sync().

> @@ -447,16 +521,12 @@ static int pcm1681_runtime_resume(struct device *de=
v)
>  		return ret;
>  	}
> =20
> -	pcm1681_sck_settle(priv);
> -
> -	regcache_cache_only(priv->regmap, false);
> -	ret =3D regcache_sync(priv->regmap);
> -	if (ret) {
> -		dev_err(dev, "Failed to sync regcache: %d\n", ret);
> -		regcache_cache_only(priv->regmap, true);
> -		clk_disable_unprepare(priv->sck);
> -		return ret;
> -	}
> +	/*
> +	 * The cache is replayed from prepare rather than here, because the
> +	 * device is not necessarily reachable yet and resuming is neither a
> +	 * reason to fail nor a reason to stall for a clock that may never
> +	 * start. Nothing needs the device to be reachable until a stream runs.
> +	 */

[Severity: High]
Does deferring the regcache sync to prepare() break system resume for
active streams?

pcm1681_pm_ops uses DEFINE_RUNTIME_DEV_PM_OPS(), so system suspend runs
pcm1681_runtime_suspend(), which disables sck, clears priv->ready, and
enables cache-only mode.  On resume, snd_soc_card_resume_deferred() calls
snd_soc_playback_digital_mute(card, 0) without calling prepare(), and on
platforms advertising SNDRV_PCM_INFO_RESUME (such as q6apm-dai),
SNDRV_PCM_IOCTL_RESUME resumes the stream via snd_pcm_do_resume() ->
trigger(SNDRV_PCM_TRIGGER_RESUME) without ever calling pcm1681_prepare().

As a result, pcm1681_ensure_ready() never runs after resume: the DAC
hardware stays at its reset defaults (such as LEFT_J format in
PCM1681_FMT_CONTROL), and the unmute and subsequent mixer writes remain
trapped in the cache until a future prepare().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229051135.3517=
643-1-mohammad.rafi.shaik@oss.qualcomm.com?part=3D1
