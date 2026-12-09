Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796801642;
	b=OcGacn7r4GVz30PUqKFEzhWe9tbeGQ4PB+ImJHXno5MKJ0fvhtgAms91/zFqoexu5kR3
	 htCs0F9HQrbdrUfbivvc1e0u8FznM9/7M3Mx8tf9GcdXTBxLpvXZpQ6W8KLIti/eyl0Wt
	 gW6WzB8ictKCG7aAwhAFDaZ5mzfH6/tMpprkR1/CakWpsmj+eFg0jDuZoi8Zo1pj6pVNb
	 RPybl/nwy8uB3lrSjETx1DJa5ntN5GAI2yrAWkkjBPpOMlBDf7MKhUKCUUbFyzR21EmOa
	 vKMTRQzAaN3KCEu74/SPzgu6fBhbLXJunfuJTzl3dA4RfNZpHzTGXE7jd8k7ixOpRRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796801642;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=w/OqRTYveuq2w/Iq0cWPCOiLFu6Evdwzy5X/hpVw4/w=;
	b=oaksdzcgxrb1m6QPfPZ13NrVg6pr69/FIX5Rqp60iADbqbNEhb+Bc01HTskYdq5lTpEQ
	 nqfz2wmmz7ShOdIn6mE/z29pKZ5WvzF/z0wdVK5P/5pp6gl67ycE+zEyrZmsAuZZLEA6U
	 XJQq34DwhJKwflg4DbmgYGGjt8PqNSIdtlY+OnKA8qFfVNR7p+4Qgrh/OLZJckl6FZh3u
	 UHPJ66XhfD3KXXaLRH+hRLRpQ+XsDYXb4VYJYDyx16HwbK55+l5cP52Ek8i7W81/VZOUu
	 Y5K12X0kVOJXALMo1t06sULFxyo0Oep0boHJlLhbuTpsw0SmscjfHYN/+npgLvXYBnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RtKwzgcQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62C96606A31D
	for <linux-sound@vger.kernel.org>; Wed,  9 Dec 2026 07:34:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RtKwzgcQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC09C1F00936;
	Wed,  9 Dec 2026 07:34:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796801642;
	bh=w/OqRTYveuq2w/Iq0cWPCOiLFu6Evdwzy5X/hpVw4/w=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=RtKwzgcQXndRlNs5eA+p7hu3BgNPEgMpy/S7N7R0+SJ/YXqKtULE9IQAO2ICOh9UY
	 Mn1JDlUyiincwUUEs5XUhwKYbnun2uGApOWFUh5hmogv6tUaAjG0AwY7xQNpIgItxX
	 zTWXZeg01MS0Rzt9o3/jYWHYbY9H2QUVi3dKTSMQYPuMs+OjvY+/W2oeL7BhIMEJuP
	 3E+oOIgkIUaEEAM8R52pKFTtm78l5wFUymwUDzBDpF3DxKJmM3zGWCLZiOLfdoh1ui
	 NwPrxvQVP/761Dq3TzakdyUVAx84QEfzIzgR7h2JvDDf/an05A7wM84zXuLo1chbG/
	 fAcMtw8uSw0qA==
Message-ID: <sashiko-outbox-258253@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ASoC: fsl_easrc: retain and release the firmware image
Reply-To: sashiko-reviews@lists.linux.dev
To: shengjiu.wang@oss.nxp.com, linux-sound@vger.kernel.org
In-Reply-To: <20261209071854.2456609-1-shengjiu.wang@oss.nxp.com>
References: <20261209071854.2456609-1-shengjiu.wang@oss.nxp.com>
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
Date: Wed, 09 Dec 2026 07:34:01 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ASoC: fsl_easrc: rejected firmware image stays cached after
  config failure
--

commit 9fc7a2aadf8a8b11cfcc896ce6a45655a1a4f261
Author: Shengjiu Wang <shengjiu.wang@nxp.com>

ASoC: fsl_easrc: retain and release the firmware image

This commit avoids requesting the firmware again on runtime resume when an
image is already cached in easrc_priv->fw, and registers a devres action in
fsl_easrc_probe() to release the firmware on probe failure or removal.

> diff --git a/sound/soc/fsl/fsl_easrc.c b/sound/soc/fsl/fsl_easrc.c
> index 17e49b4af8ef6..5581eb7225671 100644
> --- a/sound/soc/fsl/fsl_easrc.c
> +++ b/sound/soc/fsl/fsl_easrc.c

[ ... ]

> @@ -1936,6 +1943,9 @@ static int fsl_easrc_get_firmware(struct fsl_asrc *=
easrc)
>  		return -EINVAL;
> =20
>  	easrc_priv =3D easrc->private;
> +	if (easrc_priv->fw)
> +		return 0;
> +
>  	fw_p =3D &easrc_priv->fw;
> =20
>  	ret =3D request_firmware(fw_p, easrc_priv->fw_name, &easrc->pdev->dev);

[Severity: Low]
Can this pin a rejected firmware image in easrc_priv->fw?

In fsl_easrc_runtime_resume(), if fsl_easrc_resampler_config() fails with
-EINVAL because no scenario matches easrc_priv->rs_num_taps, it jumps to
disable_mem_clk without releasing or clearing easrc_priv->fw and its derived
pointers.

Because fsl_easrc_get_firmware() now returns early when easrc_priv->fw is
set, every subsequent runtime resume skips request_firmware() and fails on
the same image until unbind/rebind, even if the firmware file is replaced.

Releasing and clearing easrc_priv->fw and the derived pointers when
fsl_easrc_resampler_config() fails would allow recovery on the next resume.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209071854.2456=
609-1-shengjiu.wang@oss.nxp.com?part=3D1
