Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796644664;
	b=yqMG9lfjFRZFsKTsHa4TJ3d6LLyDj/owSWZ9jxgir763nBLkS8munM4ZKcK/ZruvFhiG
	 7WNYYlo9gBNBw89aIjCZrZg5P0Knwpp0Kff7eaGnv1VhRoT1ryPnG+dhk6+Mo+dtv320m
	 mV5RHUgnL9IU/PCUAje73Z0hi7isXHTsHNrFTGMadbKr7VaEbbGpcNVD6scUCKcBRopEr
	 Fkw/gxEcZqKgb/nofgBKIzUmj2QFgnfsib5/pxiDGRlXfzj/qX2fCIOi4CLNxfzRFBl2o
	 e/3Jg7NMhPZTL6hB66dcrc/7+Vjpho9/3Zhi63GQdVNo6VN8OEK3ZBZJ0kTsis8hwVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644664;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=OocrHUhtok632ZOeXMnpRhH08zCyhMQt3UW85BsD7Ds=;
	b=N59lpqhp7GJyEz6HoVTxk+2F42CZaeyhCaGGmkR3XCJwJrTjk5FDIW4YCVSSA+oiLPLp
	 futDoJxTU5mFbq1yZaKKrDv9ukxAvZRzCjQs5yZnPpE2lWDka07TTybepZn/JAMeoQ4jb
	 b9O9BWNQrbGyWBK2xJvwYZhNmDctrbPsqbkjZN0W69H6L3zVYL3jv/p5kDI5DJ4JTCs2i
	 fovC7zDxHfDHZITCW/XW7OhLpNkaY87uEZ92G2ZYGdXEsBs2RpQTMb5+VpKIKv1YXP66m
	 PFagzDeZduGtQHZgYx4Jh9Zm18xyWcrvt+CGk38Y1lse0c0/5+wA10TPYgSkHx79FQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GPgbjAOI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85C8B606A699
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 11:57:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GPgbjAOI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A05E1F00A18;
	Mon,  7 Dec 2026 11:57:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796644664;
	bh=OocrHUhtok632ZOeXMnpRhH08zCyhMQt3UW85BsD7Ds=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GPgbjAOI4CjWpvhES5olCxvtBRw0Ll4Ww5g0Lxp2YTKAIyYs/WmTxmgUoRUJnOx/y
	 L7lx/KU+vS19qLcQWWvC5O5TlwUa7UwBVdrq+1d4icT9s3B+pA7iSq7iP5slSCBo/W
	 RcasAJ+c+QelPnlfob8wwNVB1rYN/Du9Aut7hJcDJeX4gbGKvLsGfjb9os0pH9+LVm
	 +YNaqfzMGHbTztuzlrk+/s0RfiIDHx3RAmEkUtOM6ObgJ5cjyC0h5HFgfcf3IEhkJA
	 OvowDlkEE2yh7oXXVoDLeFKY07G3+iHd6OJjfz261C8F8dIFJSf9E5vAj6uHVhkPJr
	 k3Wi7T7Rvu54g==
Message-ID: <sashiko-outbox-253958@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/5] ASoC: codecs: da7213: Use devm_pm_runtime_enable()
Reply-To: sashiko-reviews@lists.linux.dev
To: phucduc.bui@gmail.com
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261207113926.491450-5-phucduc.bui@gmail.com>
References: <20261207113926.491450-1-phucduc.bui@gmail.com>
 <20261207113926.491450-5-phucduc.bui@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 11:57:43 +0000
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ASoC: da7213: double regulator_bulk_disable() with
  devm_pm_runtime_enable()
--

commit bee276a1cf5a9ee1c55569a4f595b39a299ae6a4
Author: bui duc phuc <phucduc.bui@gmail.com>

ASoC: codecs: da7213: Use devm_pm_runtime_enable()

This commit converts da7213_i2c_probe() to use devm_pm_runtime_enable() and
removes the da7213_i2c_remove() callback.

> diff --git a/sound/soc/codecs/da7213.c b/sound/soc/codecs/da7213.c
> index 53ed58ca9ab29..fe4f35bcffa9d 100644
> --- a/sound/soc/codecs/da7213.c
> +++ b/sound/soc/codecs/da7213.c
> @@ -2235,21 +2235,12 @@ static int da7213_i2c_probe(struct i2c_client *i2=
c)
>  	pm_runtime_set_autosuspend_delay(&i2c->dev, 100);
>  	pm_runtime_use_autosuspend(&i2c->dev);
>  	pm_runtime_set_active(&i2c->dev);
> -	pm_runtime_enable(&i2c->dev);
> -
> -	ret =3D devm_snd_soc_register_component(&i2c->dev,
> -			&soc_component_dev_da7213, &da7213_dai, 1);
> -	if (ret < 0) {
> -		dev_err(&i2c->dev, "Failed to register da7213 component: %d\n",
> -			ret);
> -		pm_runtime_disable(&i2c->dev);
> -	}
> -	return ret;
> -}
> +	ret =3D devm_pm_runtime_enable(&i2c->dev);
> +	if (ret)
> +		return ret;

[Severity: Medium]
Can this cause a double regulator_bulk_disable() on driver unbind?

da7213_i2c_probe() enables da7213->supplies and registers da7213_power_off()
earlier via devm_add_action_or_reset().  Because devm_pm_runtime_enable()
registers pm_runtime_disable_action() after it, devres teardown runs
pm_runtime_disable_action() first.

Unlike a bare pm_runtime_disable(), pm_runtime_disable_action() calls
pm_runtime_dont_use_autosuspend() while runtime PM is still enabled.  That
triggers update_autosuspend() -> rpm_idle() -> rpm_suspend(), synchronously
invoking da7213_runtime_suspend() and disabling da7213->supplies.

da7213_power_off() then runs immediately afterward and calls
regulator_bulk_disable() a second time, hitting the unbalanced-disable
warning in _regulator_disable() for both supplies.

To use devm_pm_runtime_enable() safely, da7213_power_off() would need to
skip disabling when the device is already runtime-suspended, while still
disabling the supplies on early probe failures before
pm_runtime_set_active().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207113926.4914=
50-1-phucduc.bui@gmail.com?part=3D4
