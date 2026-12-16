Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797409144;
	b=zpDGvuhCiL16InzQ2P5KMB6hVs+9yks3zy2snphQ6btsulfT/YTrrc7h99bTHfmuhwEM
	 sLPATbY+eiYNPjRD5pX5C09a4ip12FDNYwYzqCiEfMo64HrEY4/P1rh91bzaj+ir8xKKA
	 MJXGzXT5Rg+zn4Ij0kCOkYQO1Zz7T5KmQwM78oHm5e1b1UjqcigRba5x/13WRT3weQNOX
	 b1NY0lsgVCyduPl+BkAnY6FiCxo8jcFruE/Ct/WnN8SPy7D9gTSqptvHfgxCM7y9NZIl3
	 mJ5vy7x6bP8TcpobrWFOxOd7Y2JPpd/lJADjqlh/fPUZGnaRMy0pYW8oZ/4XbYNok+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797409144;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8974WrSY6dtFU7ArY+aU6bmsQM642TCM7u8yZLizXfo=;
	b=dsJUkvVcf1XRZthwGMj/p6xfLSrOe+HJRkGol4IeumBEZLkiczgJALZ0UfPbzQmiIigx
	 ze3Gqx53YjLVl2T0Kn0d7EkLrfjUdLALJOtmZcuDgFozpaRtavJx1off0lgQofM35/bN+
	 CJaDrQMCmt2vZ0b2oaBLksFqOjzzp5LeNswXl6eB4CaNynaFVbDXnTyZnTSc3vKwdPxVu
	 oid5P7iwR7Fx+e3Ye1sWBL+kTGrMccf6zuB4bFvXUKT4+UXPnwywML2pLaMD+YzQEIjjf
	 pp1H+mxsr9OCdsrHfMl5nuvf4tQb/BGD71dDc/K2pKQkgZtY08chtdav2+LR+acekeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i72TTyJV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A86EA606A31F;
	Wed, 16 Dec 2026 08:19:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i72TTyJV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E6631F00936;
	Wed, 16 Dec 2026 08:19:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797409144;
	bh=8974WrSY6dtFU7ArY+aU6bmsQM642TCM7u8yZLizXfo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=i72TTyJV8NXFVJC69oLO/8VbXhJk0bcPXUzi04yEPMSlNRsXv6uAe485mOo5T2NKK
	 hfpEMCL3IzmfPKeJ2+7Cz/0qusGzmAbOmz9Pb7O1GmdS2KPwrK/uWYNNaxXo6ad8h+
	 oggenQzCWMvKHzimBLJRyj0XmcYp6vBS5KH9RK/dbElH+C7QSYdh4IObnhijtAfA6a
	 A5oxR77byhtVaDfWuctcSeaRkDpS7hF5jAMX37tCEXdoNGyN2MLE1v2QrR1gw0Ddnp
	 fv1N6VHJdYtN3RcasnwNNzVcVVtnpGcQ/fl9dHI6Sne3d3BG14w8r43x+VTah1oXhF
	 r+8lNg7sVTThQ==
Message-ID: <sashiko-outbox-272475@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 09/25] ASoC: codecs: wsa884x: register the die
 temperature as a thermal zone
Reply-To: sashiko-reviews@lists.linux.dev
To: "Srinivas Kandagatla" <srinivas.kandagatla@oss.qualcomm.com>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216080323.19893-10-srinivas.kandagatla@oss.qualcomm.com>
References: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
 <20261216080323.19893-10-srinivas.kandagatla@oss.qualcomm.com>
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
Date: Wed, 16 Dec 2026 08:19:03 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] ASoC: codecs: wsa884x: missing hw_init guard in
  wsa884x_get_temp()
- [Medium] ASoC: codecs: wsa884x: data race and TOCTOU on hw_init in
  wsa884x_tz_get_temp()
- [Medium] ASoC: codecs: wsa884x: enabling thermal zone wakes idle
  codecs on resume
- [Low] ASoC: codecs: wsa884x: 0 degC cache sentinel collision in
  wsa884x_get_temp()
--

commit 5ab59b0b0afee537a11c71ddaf016319cb305c60
Author: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>

ASoC: codecs: wsa884x: register the die temperature as a thermal zone

This commit registers a tripless thermal zone for the WSA884x die
temperature so in-kernel speaker protection can look it up by name, and
updates wsa884x_get_temp() to return -EAGAIN when the PA is on with no
cached reading.

> diff --git a/sound/soc/codecs/wsa884x.c b/sound/soc/codecs/wsa884x.c
> index 0409e7c5357f7..c69d9f9922003 100644
> --- a/sound/soc/codecs/wsa884x.c
> +++ b/sound/soc/codecs/wsa884x.c

[ ... ]

> @@ -1935,8 +1936,10 @@ static int wsa884x_get_temp(struct wsa884x_priv *w=
sa884x, long *temp)
>  	if (wsa884x->pa_on) {
>  		/*
>  		 * Reading temperature is possible only when Power Amplifier is
> -		 * off. Report last cached data.
> +		 * off. Report last cached data if we have one, -EAGAIN otherwise.
>  		 */
> +		if (!wsa884x->temperature)
> +			return -EAGAIN;
>  		*temp =3D wsa884x->temperature * 1000;
>  		return 0;
>  	}

[Severity: Low]
Can `!wsa884x->temperature` reject a valid cached reading of 0 degC?

wsa884x_get_temp() accepts readings from WSA884X_LOW_TEMP_THRESHOLD (-10)
to WSA884X_HIGH_TEMP_THRESHOLD (150) and stores them in wsa884x->temperatur=
e.
If the last reading before turning on the PA was 0 degC, subsequent reads
while pa_on is set return -EAGAIN to hwmon and THERMAL_TEMP_INVALID
(-ENODATA) to the thermal zone.  A separate validity flag or an out-of-range
sentinel would avoid colliding with 0 degC.

[ ... ]

> @@ -2058,6 +2061,42 @@ static const struct hwmon_chip_info wsa884x_hwmon_=
chip_info =3D {
>  	.info	=3D wsa884x_hwmon_info,
>  };
> =20
> +static int wsa884x_tz_get_temp(struct thermal_zone_device *tz, int *temp=
_mdeg)
> +{
> +	struct wsa884x_priv *wsa884x =3D thermal_zone_device_priv(tz);
> +	long mdeg;
> +	int ret;
> +
> +	/*
> +	 * OTP trims read back as zero until the codec is initialised. Report
> +	 * no reading rather than -EAGAIN, which makes the core poll the zone.
> +	 */
> +	if (!wsa884x->hw_init) {
> +		*temp_mdeg =3D THERMAL_TEMP_INVALID;
> +		return 0;
> +	}

[Severity: Medium]
Does placing the hw_init check only in wsa884x_tz_get_temp() leave hwmon
reads unguarded before the codec attaches?

The commit message says hwmon returns -EAGAIN until the codec is
initialised, but wsa884x_hwmon_read() calls wsa884x_get_temp() directly.
Reading temp1_input while hw_init is false bypasses this check and either
returns -EINVAL from cache-only reads (d1 =3D=3D d2 =3D=3D 0) or calls
pm_runtime_resume_and_get() -> wsa884x_runtime_resume(), clearing
regcache_cache_only() and running regcache_sync() against an unattached
slave.

Moving the hw_init check into wsa884x_get_temp() and returning -EAGAIN would
cover both hwmon and the thermal zone.

> +
> +	ret =3D wsa884x_get_temp(wsa884x, &mdeg);

[Severity: Medium]
Is the unlocked read of wsa884x->hw_init in wsa884x_tz_get_temp() racing
with SoundWire status transitions in wsa884x_update_status()?

wsa884x_init() and wsa884x_update_status() update wsa884x->hw_init under
slave->sdw_dev_lock, while wsa884x_tz_get_temp() reads it as a plain bool
without synchronization or acquire/release ordering, and can race with an
unattach before wsa884x_get_temp() runs:

CPU0                              CPU1
wsa884x_tz_get_temp()
  if (!wsa884x->hw_init)
                                  sdw_update_slave_status()
                                    wsa884x_update_status(UNATTACHED)
                                      wsa884x->hw_init =3D false;
                                      regcache_cache_only(..., true);
  wsa884x_get_temp()
    pm_runtime_resume_and_get()   <-- regcache_sync() on unattached slave

If the device is still runtime-active during the race, the cache-only reads
leave d1 =3D=3D d2 =3D=3D 0 and return -EINVAL, which propagates out of
wsa884x_tz_get_temp() to __thermal_zone_device_update() instead of
THERMAL_TEMP_INVALID.  Note that wsa884x_update_status() cannot simply take
wsa884x->sp_lock while wsa884x_get_temp() holds sp_lock across
pm_runtime_resume_and_get(), because swrm_runtime_resume() calls
sdw_handle_slave_status() -> sdw_update_slave_status() under
slave->sdw_dev_lock, which would create an ABBA deadlock.

[ ... ]

> @@ -2194,6 +2233,38 @@ static int wsa884x_probe(struct sdw_slave *pdev,
>  	if (ret)
>  		return ret;
> =20
> +	if (IS_REACHABLE(CONFIG_THERMAL)) {

[ ... ]

> +			thermal_zone_device_enable(tz);
> +		}
> +	}

[Severity: Medium]
Does calling thermal_zone_device_enable() cause every system resume to wake
idle WSA884x codecs and the SoundWire controller?

Enabling the zone sets tz->mode to THERMAL_DEVICE_ENABLED, so on every
system resume thermal_pm_complete() -> thermal_zone_device_resume() calls
__thermal_zone_device_update(tz, THERMAL_TZ_RESUME).  Because hw_init stays
true across runtime and system suspend, idle codecs run wsa884x_get_temp()
-> pm_runtime_resume_and_get(), waking each codec and the parent
qcom-soundwire controller (keeping the bus powered for its 3000 ms
autosuspend delay) only to discard the reading, and rapid re-suspend blocks
in thermal_zone_pm_prepare() until those reads finish.

Omitting thermal_zone_device_enable() avoids the resume wakeups while
leaving thermal_zone_get_zone_by_name(), thermal_zone_get_temp(), and sysfs
temp reads working.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216080323.1989=
3-1-srinivas.kandagatla@oss.qualcomm.com?part=3D9
