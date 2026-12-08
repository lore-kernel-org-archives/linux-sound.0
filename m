Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796730450;
	b=DvtJlBRv/M5R3yprLQbgYqxbevhdicSUvZMB7RQB2XvEKntt5Eg5a/K+g1b3BI1G7hYk
	 nvD3+3OW8D8oKJJ8vIa7lwgt6X7rY9GcwbNt5sDgkNq78blb4s8WOcIhAZPGfxKscUBAf
	 7S7hhUGauXX4RCIa0TQZ+yOIK1lSFZ1NtaMMbYp9ltmGMwW0ozKyGerfGSPe4b5D57ppm
	 EmkxvpBEILCkT0HEnxIg+prwOkRHZagrW5sXsgDSOBRlyEaQhW1M0tsImy53LxD1o70zH
	 r+u9HLJB7/wUTa66BmC5qK6w3U5i2HS2wnib6ZPnKqbwrO5zbwVXeb4fZMMXo9BPRIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796730450;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=W6VNO8fIz+/DLgc1cW1KLxnxYd/+sxszemW9e6ywSaA=;
	b=JGSTRPUPeXLcJUVJjixbMtk8qNsw+LgJo5flQLAmuw0D4NMhfrFvYOxPBsImIFo6xNXQ
	 pfnADNzRYj/+DpDQTA2tjv3Z05f64L8dCOG9LZwobHC4cnIskfw5ydoqIFo+8JBAtjWeL
	 TGDmjclnRDpwhY+2oBnghTup3uRAF4Eh+xN+fJqaTjkD2Kym8p95WGDNGMuXAKg5b2Rw+
	 eo6kPY3D/PsSmI7YPyA8RoYJ9xOHjSqpgSYalwl0nsCRPlEd7bZgGosLlCerFS+7mkiMs
	 E7ceN0lNd/lhUxL38exJ6+W6/zu/6roECHVmo+6iIgCXBkZf8XXnXEe58SSvIAOJEyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a5afrFcH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84A1A606A32F
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 11:47:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a5afrFcH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1423B1F00936;
	Tue,  8 Dec 2026 11:47:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796730450;
	bh=W6VNO8fIz+/DLgc1cW1KLxnxYd/+sxszemW9e6ywSaA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=a5afrFcHYZ9C1LS+nZlJuj0Lbx92huSyLCEIZ2J2jLVWk7PwKlfNubbNofUxYLPF4
	 /s6XgI3h7cdu7i+jTeLDnDxB4h0hrDNCTrPnvGAFMTvKGxjiFE4oaSLClGPYnVxWdL
	 VH14HPTcfEnr9zISSkcgLfAlq9vz4XAYrGlGPvWoffsab0wVha8jZ/O+x/oVS+ZBNr
	 22x5QCYnVoqJVL4ljITxZprO7rHvME4f5RsnUr9+nhxi0UXvEYiPiJNM+3237tvUAb
	 GSJ44QZxyC00t6jKc4cDY2x2f7S7WDfdiMaxX0V+3DyIGFLrRoE4WaSx7a6pp/GYE5
	 wYIpnr4PzPr2w==
Message-ID: <sashiko-outbox-256318@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/4] ASoC: codecs: da7213: Use
 devm_pm_runtime_enable()
Reply-To: sashiko-reviews@lists.linux.dev
To: phucduc.bui@gmail.com
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261208111315.58981-4-phucduc.bui@gmail.com>
References: <20261208111315.58981-1-phucduc.bui@gmail.com>
 <20261208111315.58981-4-phucduc.bui@gmail.com>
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
Date: Tue, 08 Dec 2026 11:47:28 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ASoC: da7213: unchecked pm_runtime_set_active() can leak
  regulators
- [Low] ASoC: da7213: commit message omits da7213_power_off() behavioral
  change
--

commit cc1b65f6274898ad7d854cdcf3926871f24de5b1
Author: bui duc phuc <phucduc.bui@gmail.com>

> ASoC: codecs: da7213: Use devm_pm_runtime_enable()
>
> Replace pm_runtime_enable() with devm_pm_runtime_enable()
> to handle runtime PM cleanup automatically and remove the
> redundant remove callback.
>
> Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>

[Severity: Low]
Should the commit message also describe the change to da7213_power_off()
and the move of pm_runtime_set_active()?

Beyond converting to devm_pm_runtime_enable(), the patch gates
regulator_bulk_disable() on !pm_runtime_status_suspended(dev) and moves
pm_runtime_set_active() ahead of devm_add_action_or_reset() to avoid
double-disabling supplies on teardown.

> diff --git a/sound/soc/codecs/da7213.c b/sound/soc/codecs/da7213.c
> index 53ed58ca9ab29..43ce5765407e3 100644
> --- a/sound/soc/codecs/da7213.c
> +++ b/sound/soc/codecs/da7213.c
> @@ -2165,8 +2165,11 @@ static const struct regmap_config da7213_regmap_co=
nfig =3D {
> =20
>  static void da7213_power_off(void *data)
>  {
> -	struct da7213_priv *da7213 =3D data;
> -	regulator_bulk_disable(DA7213_NUM_SUPPLIES, da7213->supplies);
> +	struct device *dev =3D data;
> +	struct da7213_priv *da7213 =3D dev_get_drvdata(dev);
> +
> +	if (!pm_runtime_status_suspended(dev))
> +		regulator_bulk_disable(DA7213_NUM_SUPPLIES, da7213->supplies);
>  }
> =20
>  static const char *da7213_supply_names[DA7213_NUM_SUPPLIES] =3D {
> @@ -2206,7 +2209,9 @@ static int da7213_i2c_probe(struct i2c_client *i2c)
>  	if (ret < 0)
>  		return ret;
> =20
> -	ret =3D devm_add_action_or_reset(&i2c->dev, da7213_power_off, da7213);
> +	pm_runtime_set_active(&i2c->dev);
> +
> +	ret =3D devm_add_action_or_reset(&i2c->dev, da7213_power_off, &i2c->dev=
);
>  	if (ret < 0)
>  		return ret;

[Severity: Medium]
Can ignoring the return value of pm_runtime_set_active() leak the enabled
VDDA and VDDIO supplies?

__pm_runtime_set_status() can fail and leave runtime_status as
RPM_SUSPENDED if rpm_get_suppliers() fails to resume a supplier during
probe.  If a later step in da7213_i2c_probe() fails, da7213_power_off()
sees the device as suspended and skips regulator_bulk_disable().

Checking the return value of pm_runtime_set_active() and calling
regulator_bulk_disable() on failure avoids this leak.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208111315.5898=
1-1-phucduc.bui@gmail.com?part=3D3
