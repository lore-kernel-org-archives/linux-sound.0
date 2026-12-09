Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796844306;
	b=MpxxPRmi4JYCU0r/Ps/IXpWKmL4TrG5aHMliNtXLGFIrpVEOHAZkmXLSnNRuTiDt9x/k
	 zFzwzJYgIV2aCvfmy/IHw+H8fOPtdzU5vyc2FpUdwBVHO/YEqL3FbQPUT5QbXNJLQGO0W
	 LpuT+HFbqKl8auQ50vWqedXRFugWcrUa8LeeJ48iHFbDq5cLTuKbuxwN3PaSeuwNWe0b5
	 yYCz7EHD6UdOwrAb8t3LI9kpm369jSmA2W3G3ug3He+YGCXZixyR58STlfvauRNbLjq1Q
	 v/h4EKa12SQCVURywsdoLtw1CNh1BAsu+pkIc4B/ZH4qcTFcZT4i63u+FjcOenCTy0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844306;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=A/vHci4TPf202//T07sX7X75UI0OE740Qsyky35T1UE=;
	b=vesCofaZwA1xxV0GBXRJZAYm9d8xxbS/FJjlWWwh1YnUTAw+tnp2zaLTKxEOrexMguIm
	 LWNFhnShVNDX3ZFZkVwlVyOg8Yy5KaGp7FLTL+G+80ke8uoR7qz4s/b4aBY7p8RYJ4hfQ
	 /fZAEJys3kZC58NhTrKcq2MLurKhSgHxUssaMpmZ3JP+fWkC3ZOvzesbfE/XUq2z7zaj5
	 hGdoQgTnwfTlV3sw4bn3nIRyiMVCYRSVBWktya6jFq15k3aCIjAZ4xRgQPZtiGmVsUgHW
	 flBw+RG9l9TkIYk4n0XPXvYUdJU4n4qtx91J71R7QoRncsELjCxKtulBAMEiIbxnBnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VZIp3HqO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E70B0606A323
	for <linux-sound@vger.kernel.org>; Wed,  9 Dec 2026 19:25:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VZIp3HqO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B16C01F0092B;
	Wed,  9 Dec 2026 19:25:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796844305;
	bh=A/vHci4TPf202//T07sX7X75UI0OE740Qsyky35T1UE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VZIp3HqODqAl+jIz+yZpWRNoA9l5+lrt+wEyTYhcfJdeaDxBvE7qoDXhY9gop3hpI
	 zbdEy9qIiyFyE9Sk64oUlGOxI1vezwX6eHARAyNMUti4zeCZ+PuaiIr8xXycBdKyNw
	 6FMGGy4L3iIiJWJnCrFjt+OC2NLk6XQKnIwqUOPRYh5Rx7JixH7xiJcQeXT5ooIqeH
	 SZJVryoN5kQaLVx3nQRW4zzV8H4O5FG1hve/eT5zwisKhKVtg3b1b4kDoNAhNtmWoZ
	 A2QGnvZGs9vKhIDXxWwEosE7Wx8eZg7xJ0K7Lbz2Ps6Z7d/D0xs7I28N7TZKlxMUa4
	 cZ26Tgdk6SH8Q==
Message-ID: <sashiko-outbox-259452@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ASoC: tas2783-sdw: restore speaker volume and amp gain
 on resume
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ken Tobias" <l1a-kernel@proton.me>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261209-fix-tas2783-restore-volume-on-resume-v1-1-b9d51918e50d@proton.me>
References: <20261209-fix-tas2783-restore-volume-on-resume-v1-1-b9d51918e50d@proton.me>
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
Date: Wed, 09 Dec 2026 19:25:05 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] ASoC: tas2783-sdw: hw_init set before
  tas2783_restore_user_state() races with suspend
- [Medium] ASoC: tas2783-sdw: unguarded no-PM writes in
  tas2783_sdca_dev_system_resume()
- [Medium] ASoC: tas2783-sdw: race on hw_init in
  tas2783_sdca_dev_system_resume()
- [Low] ASoC: tas2783-sdw: swallowed write errors in
  tas2783_restore_user_state()
--

commit 3d9c5936dfa8ab064b0096a84055de77f8d158e0
Author: Ken Tobias <l1a-kernel@proton.me>

ASoC: tas2783-sdw: restore speaker volume and amp gain on resume

This commit caches the raw userspace Speaker Volume and Amp Volume
register values when written via ALSA mixer controls and re-applies them
after tas_io_init() and during system resume.

Link: https://github.com/ftoleedo/px13-audio-fix/pull/7

> diff --git a/sound/soc/codecs/tas2783-sdw.c b/sound/soc/codecs/tas2783-sd=
w.c
> index 0dcc0e64b9632..a76ec5f78c3f8 100644
> --- a/sound/soc/codecs/tas2783-sdw.c
> +++ b/sound/soc/codecs/tas2783-sdw.c

[ ... ]

> +/* Re-apply what userspace asked for, after init or system resume reset =
it. */
> +static void tas2783_restore_user_state(struct tas2783_prv *tas_dev)
> +{
> +	int ret;
> +
> +	guard(mutex)(&tas_dev->user_state_lock);
> +
> +	if (tas_dev->user_dvc_set) {
> +		ret =3D regmap_write(tas_dev->regmap, TAS2783_DVC_LVL,
> +				   tas_dev->user_dvc);
> +		if (ret)
> +			dev_warn(tas_dev->dev, "dvc restore failed: %d\n", ret);
> +	}
> +
> +	if (tas_dev->user_amp_set) {
> +		ret =3D regmap_write_bits(tas_dev->regmap, TAS2783_AMP_LEVEL,
> +					TAS2783_AMP_LEVEL_MASK,
> +					tas_dev->user_amp);
> +		if (ret)
> +			dev_warn(tas_dev->dev, "amp level restore failed: %d\n",
> +				 ret);
> +	}
>  }

[Severity: Low]
Does logging and ignoring errors here leave the regcache out of sync with
the hardware?

Because regmap_sdw_mbq has defer_caching disabled, _regmap_write() writes
the new value into the maple cache before issuing the bus transfer and
leaves cache_dirty false if the transfer fails.  The hardware then stays
at its full-gain reset default while regcache_sync() and any later
snd_soc_put_volsw() with the same volume see a matching cache entry and
skip the hardware write.

Dropping the failed register with regcache_drop_region() on error would
keep the cache aligned with hardware.

[ ... ]

> @@ -1178,8 +1271,29 @@ static s32 tas2783_sdca_dev_resume(struct device *=
dev)
>  	return 0;
>  }
> =20
> +static s32 tas2783_sdca_dev_system_resume(struct device *dev)
> +{
> +	struct tas2783_prv *tas_dev =3D dev_get_drvdata(dev);
> +	s32 ret;
> +
> +	ret =3D tas2783_sdca_dev_resume(dev);
> +	if (ret)
> +		return ret;
> +
> +	/*
> +	 * Belt-and-suspenders: if the amp lost power during s2idle without
> +	 * going through UNATTACHED -> tas_io_init(), the clean regcache would
> +	 * skip DVC_LVL/AMP_LEVEL and leave full gain in hardware.
> +	 */
> +	if (tas_dev->hw_init)
> +		tas2783_restore_user_state(tas_dev);
> +
> +	return 0;
> +}
> +
>  static const struct dev_pm_ops tas2783_sdca_pm =3D {
> -	SYSTEM_SLEEP_PM_OPS(tas2783_sdca_dev_system_suspend, tas2783_sdca_dev_r=
esume)
> +	SYSTEM_SLEEP_PM_OPS(tas2783_sdca_dev_system_suspend,
> +			    tas2783_sdca_dev_system_resume)
>  	RUNTIME_PM_OPS(tas2783_sdca_dev_suspend, tas2783_sdca_dev_resume, NULL)
>  };

[Severity: Medium]
Can tas2783_restore_user_state() issue no-PM SoundWire writes while the
parent controller is still runtime-suspended?

If the codec and bus runtime-suspended before system sleep on a controller
that only implements runtime PM (such as drivers/soundwire/qcom.c), neither
master_dev_pm nor swrm_dev_pm_ops provides a system .resume callback, so
the controller stays runtime-suspended with its clocks and IRQ disabled.

Because tas2783_sdca_pm binds tas2783_sdca_dev_system_resume() directly
without pm_runtime_force_resume() or checking runtime PM state, calling
tas2783_restore_user_state() forces sdw_write_no_pm() transfers onto
unclocked controller MMIO, risking an external abort or I/O failure.

Using pm_runtime_force_suspend()/pm_runtime_force_resume() or skipping
hardware restoration when runtime-suspended avoids touching a suspended
controller.

[Severity: Medium]
Can reading tas_dev->hw_init here race with tas_update_status() and
tas_io_init()?

tas_update_status() and tas_io_init() update tas_dev->hw_init under
slave->sdw_dev_lock, whereas tas2783_sdca_dev_system_resume() reads it
unlocked.

When a manager exits clock stop without calling sdw_clear_slave_status()
(such as amd_resume_runtime() in AMD_SDW_CLK_STOP_MODE),
sdw_slave_wait_for_init() returns immediately while asynchronous status
handling runs concurrently:

CPU0 (system resume)              CPU1 (amd_sdw_work)
tas2783_sdca_dev_system_resume()
  sdw_slave_wait_for_init() -> 0
  if (tas_dev->hw_init)  /* true */
                                  sdw_handle_slave_status()
                                    tas_update_status(UNATTACHED)
                                      tas_dev->hw_init =3D false
                                    sdw_assign_device_num()
                                      slave->dev_num =3D 0
  tas2783_restore_user_state()
    regmap_write(DVC_LVL, ...)    <-- -EINVAL / races with SW_RESET

Besides the data race on tas_dev->hw_init, tas2783_restore_user_state()
can run while the peripheral is unattached, temporarily has dev_num 0
during re-enumeration (failing paged transfers with -EINVAL), or is
undergoing TAS2783_SW_RESET and firmware download in tas_io_init().

[ ... ]

> @@ -1272,11 +1386,13 @@ static s32 tas_io_init(struct device *dev, struct=
 sdw_slave *slave)
> =20
>  		/* Re-active AMP after resume. */
>  		regmap_write(tas_dev->regmap, TASDEV_REG_SDW(0, 0, 2), 0);
> -		if (ret)
> +		if (ret) {
>  			dev_err(tas_dev->dev,
>  				"init writes failed, err=3D%d", ret);
> -		else
> +		} else {
>  			tas_dev->hw_init =3D true;
> +			tas2783_restore_user_state(tas_dev);
> +		}
>  	}
> =20
>  	return ret;

[Severity: Medium]
Does setting tas_dev->hw_init =3D true before tas2783_restore_user_state()
race with tas2783_sdca_dev_suspend()?

tas_io_init() runs from sdw_handle_slave_status() without holding a
runtime PM reference, and tas2783_sdca_dev_suspend() checks only
tas_dev->hw_init before enabling cache_only mode.  Earlier in the same
attach path, regcache_drop_region(0, UINT_MAX) evicted TAS2783_AMP_LEVEL
from the maple cache:

CPU0 (sdw_handle_slave_status)    CPU1 (runtime/system suspend)
tas_io_init()
  tas_dev->hw_init =3D true
                                  tas2783_sdca_dev_suspend()
                                    if (!tas_dev->hw_init) /* false */
                                    regcache_cache_only(regmap, true)
  tas2783_restore_user_state()
    regmap_write_bits(AMP_LEVEL)
      _regmap_read(AMP_LEVEL)     <-- cache miss, returns -EBUSY

Because regmap_write_bits() performs a read-modify-write and
_regmap_read() returns -EBUSY on a cache miss under cache_only,
TAS2783_AMP_LEVEL is neither written to hardware nor populated in the
regcache, leaving analog amp gain at its +21 dB reset default even across
subsequent runtime resumes.

Calling tas2783_restore_user_state() before setting tas_dev->hw_init =3D
true (and preventing runtime suspend across tas_io_init()) closes this
window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-fix-tas278=
3-restore-volume-on-resume-v1-1-b9d51918e50d@proton.me?part=3D1
