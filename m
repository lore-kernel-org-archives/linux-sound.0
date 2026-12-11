Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796962556;
	b=IQpumnMo+WvUbLai6507WnmihBtezPMUWhNOfcz0jAg/wW2LmeuEgAcifJk+LmgjGCM4
	 UyIst/AaWB+dygtu+o1iryGgrNWXXQjXz3hliZCbkgYE4VM22i9Tn8I0if2lzKZdebU5G
	 yc4eHT1bXTTIwzmfgf0PHTouc2V+4RVGv5wRVSCbXgo38IaEOx2+oy+K4/6zMkoFylidl
	 75puoyUy5zxaHnl+ebha++nxnHqnxr6WlANmvrKwus5adi/ctZMnLJlSVzbaqtm90YW9z
	 DzagQCRaXPfhlYNEnOh8WfMpFbjEGQHef/834qE6b/t9L8XecCqMnaEhP+ZJqrEc88g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796962556;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Zo1T087LHdi67yL4VzMRYeupWnALhPxHZ9AMTeLUTZ0=;
	b=vgxwmh9pbiTAnE2bcT90qxH1S4N7nnLeeTQdZVd5cXQmktSzPwNh1g23EOQC7gbCaMZU
	 GYMm4ccX/5Xsf4W4P/xVFcny65qGnENa38m7+kKV4pJYRHlwcrAehpDjssY7YUGbS+ef5
	 lDbTTp7DzyizhMonTGw+vZ6JCgeSIqYJQXAhe7cPQ4Alo+ojCIg4Fsuj1W8Rr4bR0g12d
	 c5AkGMjUSHVUjKDUBlE6OQBLYJKtuy6jH9lYTbiZujHkKMx+JDJi37tFX+WMmM0gSMQQ3
	 cYAhxXNkDzmFb/8n9pCdK9m4NSNuqgx/RInPi+Ps0zl7mqAaViJsk3Nkc7lYh8eNMEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AAzYxKC3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA465606A31A;
	Fri, 11 Dec 2026 04:15:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AAzYxKC3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 969241F0093B;
	Fri, 11 Dec 2026 04:15:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796962555;
	bh=Zo1T087LHdi67yL4VzMRYeupWnALhPxHZ9AMTeLUTZ0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AAzYxKC3H4Xh0fzzUQYV/e2C9+di7y9x1EuL4K1eYAElJC6T6xs6m2XnuhSVOrxaT
	 jkTZlgB5D81AjRDtUbLsh6QPCC0O0cS6tKS4Ms1DTxt5uxw/8BIJzrzotd5xngXns5
	 FYlJTghzukmAH4eMX5uvOOEhQ8nVhW1l6lYsAsy0GhIneG/t51qL1QYbmyyCZ1V+i7
	 OA3TSwhDEczlcI+PySc1viVRBWtGqIj+meFHcg1km/pYAMF/v9MFE20b4wd3YKGWua
	 iDqY4hEppbp05I5iKcCfiUGs9E9+Y5J3NPQO0vj5hL7uSIl1vUQgPPhx138YHTYKCp
	 YVEuo+vnTriYA==
Message-ID: <sashiko-outbox-262564@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 09/10] ASoC: codecs: aw88461: keep the stop error paths
 uniform
Reply-To: sashiko-reviews@lists.linux.dev
To: "Qianhui Xu" <xiaqinghuan@mail.ustc.edu.cn>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261211035836.2233433-10-xiaqinghuan@mail.ustc.edu.cn>
References: <20261211035836.2233433-1-xiaqinghuan@mail.ustc.edu.cn>
 <20261211035836.2233433-10-xiaqinghuan@mail.ustc.edu.cn>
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
Date: Fri, 11 Dec 2026 04:15:55 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] ASoC: aw88461: aw88461_probe() fails on absent optional
  dvdd-supply
- [Medium] ASoC: aw88461: aw88461_shutdown() leaves active amp powered
  without reset GPIO
--

commit 8b08cbf1caea3444c47c95291758f53f53ba63c5
Author: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>

ASoC: codecs: aw88461: keep the stop error paths uniform

This commit replaces the inline aw88461_down() error returns in
aw88461_stop() with a shared down label and renames the aw88461_fade()
parameters.

> diff --git a/sound/soc/codecs/aw88461.c b/sound/soc/codecs/aw88461.c
> index 7dabe5e8242f6..8b8b1b3e35adf 100644
> --- a/sound/soc/codecs/aw88461.c
> +++ b/sound/soc/codecs/aw88461.c

[ ... ]

> @@ -229,26 +230,30 @@ static int aw88461_stop(struct aw88461 *amp)

[ ... ]

>  	ret =3D regmap_update_bits(map, AW88461_SYSCTRL,
>  				 AW88461_AMPPD | AW88461_PWDN,
>  				 AW88461_AMPPD | AW88461_PWDN);
> -	return ret ? aw88461_down(amp, ret) : 0;
> +	if (ret)
> +		goto down;
> +	return 0;
> +down:
> +	return aw88461_down(amp, ret);
>  }

[Severity: High]
Does aw88461_probe() fail on boards that omit the optional dvdd-supply?

Earlier in this series, commit "ASoC: codecs: aw88461: support boards witho=
ut
RSTN and a default image" added this check:

sound/soc/codecs/aw88461.c:aw88461_probe() {
    ...
	ret =3D devm_regulator_get_enable_optional(&client->dev, "dvdd");
	if (ret)
		return dev_err_probe(&client->dev, ret, "failed to enable the DVDD supply=
\n");
    ...
}

When dvdd-supply is absent, devm_regulator_get_enable_optional() returns
-ENODEV rather than substituting a dummy regulator.  Because the binding on=
ly
requires dvdd-supply for awinic,aw88261, probing fails on any awinic,aw88461
board without that supply; ignoring -ENODEV (ret && ret !=3D -ENODEV) would
avoid breaking probe.

[Severity: Medium]
Can aw88461_shutdown() leave an active amplifier powered and unmuted on
boards without a reset GPIO?

Earlier in this series, commit "ASoC: codecs: aw88461: support boards witho=
ut
RSTN and a default image" switched aw88461_probe() to
devm_gpiod_get_optional(), so amp->reset can be NULL:

sound/soc/codecs/aw88461.c:aw88461_shutdown() {
	struct aw88461 *amp =3D i2c_get_clientdata(client);

	aw88461_cancel_work(amp);
	guard(mutex)(&amp->lock);
	aw88461_reset(amp);
}

When amp->reset is NULL, aw88461_reset() calls gpiod_set_value_cansleep() on
a NULL descriptor and returns without doing anything.  Because
aw88461_cancel_work() disables start_work without running aw88461_stop(), t=
he
output stage stays powered across shutdown or reboot; calling aw88461_stop()
(or aw88461_down()) before aw88461_reset() would power it down over I2C.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211035836.2233=
433-1-xiaqinghuan@mail.ustc.edu.cn?part=3D9
