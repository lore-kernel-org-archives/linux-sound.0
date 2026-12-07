Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796645205;
	b=i8OieyUf5NRzw3pULHdNeQaG7hA27rE+NTMAA+hyZX2vH0KSzk4bv0FMbb6kTphURLd9
	 qVl0tDPKa4ADnMOxPBoMND6HFZepD4k6g7jPwpjfSrmA+u6Hxv/pUVNhbp8Hfi2tZDaGy
	 8o5RI9FBqBLwK8GJ5bVfsbGAg8F3SWgDi/iYwfjl7AWW846fYxs+Fpoo2c3rG9jyvAptL
	 B1QYtbMfgyk3eItmIfTwjF52uzrCAaEapeLCjZp0+Z11HL/StanYWcHcaPnOhRXWVmhXR
	 8z3DPq4FNeqoGpRYwG10QRq7mwmbZM2HcN2szxidqIhY7Ph87OnHj33NP4/SE1E55Bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796645205;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=EovxxesmqRCpo08xPoNjFe9Z3CGYGZjYeAMIHvDce64=;
	b=eDj5ynS5G3uduDpqPHPHUAocEWHmWpBaL2NeHIti4E/AO32AyT9xNNtPRC4Ol5EQ99Do
	 TnnFREfCvzYV0Wuh4MXQL6njOX7x44SCkvfRH8GLrUx5KZDisOAOuAglR6UkkkudYPyvg
	 Kde918FnxcubwVjKyAJdERBkcWua4WMvsnd5NsFpID5qVZkEezAr3gYNdxxFh0obsv7/q
	 beJILMHsJQfomWlhioJJTOK4TDt2ro9hEcI7xtFSBasIlI5lJvUtE/19lcWMg/MCVPA4y
	 VIldLiZIrSpRRWyBx3z6/5Yt1z6grGmG+7eaJa00E8Xio2GGpqiqVfd336kkLQboYNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EgzQbuZF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3A27606A31F
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 12:06:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EgzQbuZF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 50D671F0093B;
	Mon,  7 Dec 2026 12:06:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796645205;
	bh=EovxxesmqRCpo08xPoNjFe9Z3CGYGZjYeAMIHvDce64=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EgzQbuZFI2VrXit0eKePNwigWNqFabyBjHpu/1DVdoa34/zjhoPBLBYTomekXArD6
	 u5Q5MTe9zV7RRTq3h6rkiV8IO3fVMRqHm41mGoPnm1gkazOxbskkn+JT4n1mvrif+L
	 vl6BZ8scXFltEox9hygfdtSdx90q+7fqZvNVcXdAGsz5t+6EoSw89pegx5m1YJbY8t
	 syaO1i838jGF8GXhgriZvgLopvDTZaWZu67wI1xKtwo7e9l5LWW3XR7NxIeDSPh8+L
	 Km1C64P500u6dXHopIogebfnr1k040k3cYNwTloA7qpbyBGFxWNy/iMmmsnPYRSwk7
	 m11KM3kTObXvw==
Message-ID: <sashiko-outbox-253980@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/5] ASoC: codecs: wm8962: Use devm_pm_runtime_enable()
Reply-To: sashiko-reviews@lists.linux.dev
To: phucduc.bui@gmail.com
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261207113926.491450-3-phucduc.bui@gmail.com>
References: <20261207113926.491450-1-phucduc.bui@gmail.com>
 <20261207113926.491450-3-phucduc.bui@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 12:06:44 +0000
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ASoC: wm8962: disable supplies before runtime PM on probe
  error
- [Medium] ASoC: wm8962: devm_pm_runtime_enable() cancels async suspend
  on unbind
--

commit 44d5b2f565b28f568b74a8ec787b9fa33f3547fd
Author: bui duc phuc <phucduc.bui@gmail.com>

ASoC: codecs: wm8962: Use devm_pm_runtime_enable()

This commit replaces pm_runtime_enable() in wm8962_i2c_probe() with
devm_pm_runtime_enable(), drops the err_pm_runtime error label, and removes
wm8962_i2c_remove().

> diff --git a/sound/soc/codecs/wm8962.c b/sound/soc/codecs/wm8962.c
> index 1832685aca40d..684ddb8b6e2e3 100644
> --- a/sound/soc/codecs/wm8962.c
> +++ b/sound/soc/codecs/wm8962.c
> @@ -3892,13 +3892,15 @@ static int wm8962_i2c_probe(struct i2c_client *i2=
c)
>  		}
>  	}
> =20
> -	pm_runtime_enable(&i2c->dev);
> +	ret =3D devm_pm_runtime_enable(&i2c->dev);
> +	if (ret)
> +		goto err_enable;
>  	pm_request_idle(&i2c->dev);
> =20
>  	ret =3D devm_snd_soc_register_component(&i2c->dev,
>  				     &soc_component_dev_wm8962, &wm8962_dai, 1);
>  	if (ret < 0)
> -		goto err_pm_runtime;
> +		goto err_enable;

[ ... ]

> @@ -3912,19 +3914,12 @@ static int wm8962_i2c_probe(struct i2c_client *i2=
c)
> =20
>  	return 0;
> =20
> -err_pm_runtime:
> -	pm_runtime_disable(&i2c->dev);
>  err_enable:
>  	regulator_bulk_disable(ARRAY_SIZE(wm8962->supplies), wm8962->supplies);
>  err:
>  	return ret;
>  }

[Severity: Medium]
Can this leave MCLK and all eight supplies enabled when
devm_snd_soc_register_component() fails?

Previously, err_pm_runtime disabled runtime PM before err_enable called
regulator_bulk_disable().  Jumping straight to err_enable now powers down
the supplies while runtime PM and wm8962_irq() are still active, so an
interrupt (such as an active-low IRQ line dropping as supplies power down)
can resume the codec before devres tears down runtime PM:

CPU0                                CPU1
wm8962_i2c_probe()
  devm_snd_soc_register_component() -> error
  regulator_bulk_disable()
                                    wm8962_irq()
                                      pm_runtime_resume_and_get()
                                        wm8962_runtime_resume()
                                          clk_prepare_enable(mclk)
                                          regulator_bulk_enable()
  return err
  devres_release_group()
    pm_runtime_disable_action()
      pm_runtime_disable()          <-- device stays RPM_ACTIVE
                                      pm_runtime_put()  <-- sees disabled
    devm_irq_release()
    devm_regulator_bulk_release()   <-- WARN_ON(regulator->enable_count)

Because devm_pm_runtime_enable() is registered after
devm_request_threaded_irq(), LIFO devres cleanup runs
pm_runtime_disable_action() before free_irq().  Even if wm8962_irq()
already called pm_runtime_put(), pm_runtime_disable() cancels the queued
RPM_REQ_AUTOSUSPEND work without calling wm8962_runtime_suspend().

As a result, _regulator_put() hits WARN_ON(regulator->enable_count) on all
eight supplies, and both the regulator enable counts and MCLK
prepare/enable counts leak.

> -static void wm8962_i2c_remove(struct i2c_client *client)
> -{
> -	pm_runtime_disable(&client->dev);
> -}

[Severity: Medium]
Does removing wm8962_i2c_remove() allow devres teardown to cancel a pending
runtime suspend on unbind?

Previously, wm8962_i2c_remove() disabled runtime PM right after
__device_release_driver() called pm_runtime_put_sync() and before
devm_component_release() ran.  With devm_pm_runtime_enable(), runtime PM
and wm8962_irq() remain active throughout devm_component_release().

If an idle device is resumed during devm_component_release() (for example
by wm8962_irq()) and put asynchronously via pm_runtime_put() (from
wm8962_irq() or wm8962_remove() -> wm8962_mic_detect()), rpm_idle() queues
RPM_REQ_AUTOSUSPEND on pm_wq because wm8962_pm.runtime_idle is NULL.

Immediately afterward, devres runs pm_runtime_disable_action().  While
RPM_REQ_AUTOSUSPEND is pending, pm_runtime_dont_use_autosuspend() ->
rpm_idle() returns -EAGAIN instead of suspending, and pm_runtime_disable()
cancels dev->power.work without calling wm8962_runtime_suspend().

The codec is left RPM_ACTIVE, so devm_regulator_bulk_release() triggers
WARN_ON(regulator->enable_count) in _regulator_put() for all eight supplies
and leaks the regulator and MCLK enable counts.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207113926.4914=
50-1-phucduc.bui@gmail.com?part=3D2
