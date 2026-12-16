Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797393838;
	b=x/6TQ51AB7yvMJFtq1gp3jh0FZX3pkAfe6E+pmt7oEg+23+q2KWkU5sKBanlmuotEGNt
	 6YgqkAC2lHcUd2Z0h7ANxofaPlyXNX+yR0fWs9buf1AruigT+puL4ZcUj2igSihReUpb1
	 vlirM/Mlqqt+HdS3RirI+kCfz/zqFl+y20G3bMmRdxFALPZv0pkDaeJMlNECdvA0UFZf0
	 mfnxbdeigts89q6Gi88Tqhk0QTyiaD9kVa+MLzM6+dOL8ozlsaWHcCikTVSAVfdZb6w/a
	 vUYVgYNzDL4NGV0IngCNCsgUig5IAspEfvI6ZdYE8bSvesv+tB/lXpymkmqS/7LBpuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797393838;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1akxVEl1O++k/elld1V3BXZR6y/1vvVI4pzhGJYkyWM=;
	b=HIxS3gEMKlXuwECYyZccBHJBgES3pvWlxG03XhZSpXvVkXLLOGR2o7yja0wM/3qIG6DI
	 8kkp+roS0mjRV+0J3JRhdQZ/zZw3EzAJ6dD0vo5TjPCDW9ATYeuIxecv6cepUx1nNttj1
	 2sYlYYTaE6EwSHJJ/znneRUJPEDuUDgXy1r0osfbC1BDbtU4IrSSNX0jOTVhmMt3c6mIx
	 TnMqRVtDsDp2mJn46LNUR5IRNTkyM4pchyjSkUgFwnNL/rW55fDNiMreZ8+X6O+g+Wi+s
	 /d9SsGXQeHRXXa2Wk9k0ONinEHTuE+2HnukZ7I2y4ZKqN59uOQzBBy3vlLPhOvE4Feg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NPZozRVb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E400A606A31D
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 04:03:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NPZozRVb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6511D1F00936;
	Wed, 16 Dec 2026 04:03:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797393837;
	bh=1akxVEl1O++k/elld1V3BXZR6y/1vvVI4pzhGJYkyWM=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=NPZozRVbbiFBjSugLc5lr/MaBorJ61PmnhVZ0xZp75wwYTvzNjMdjPdRLQjDfoLL8
	 kAZSQGLnNyk/htBuXq1EUE7Ysag82j8Xu1Iz7xL+YBoY9+Cn8ZoHleUL7T+X6nqAZ0
	 YdshNjPAOPWJLihoLFGZqfLR1pZOtE6UfKUJa/8o6vnq8a2aVT2GgfTOSvXMyfShYx
	 +yrWxe8eJLqseFGw8NvkgzPiHkRCysGOw6EFIkO4AMGn2wxHkm9TG9DRkH/FrU6x86
	 BWbltZNf9SoONj//kmGfZbjYhgMjXiI+7GnHhrOsl2DZ8p8OSS7zqEXjEc7NuvtPi+
	 FPktVq7G96J0g==
Message-ID: <sashiko-outbox-272030@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] ASoC: sdca: enforce platform_max in
 sdca_asoc_q78_put_volsw
Reply-To: sashiko-reviews@lists.linux.dev
To: "Niranjan H Y" <niranjan.hy@ti.com>, linux-sound@vger.kernel.org
In-Reply-To: <20261216035451.5149-1-niranjan.hy@ti.com>
References: <20261216035451.5149-1-niranjan.hy@ti.com>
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
Date: Wed, 16 Dec 2026 04:03:57 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ASoC: sdca: long-to-int narrowing bypasses platform_max in
  q78_write()
- [Medium] ASoC: sdca: partial stereo write in sdca_asoc_q78_put_volsw()
  on error
--

commit 1c4af4d7b8f3c6490c20c873daaf0e94e40fd3a6
Author: Niranjan H Y <niranjan.hy@ti.com>

ASoC: sdca: enforce platform_max in sdca_asoc_q78_put_volsw

This patch adds an mc->platform_max upper-bound check in
sdca_asoc_q78_put_volsw() before calling q78_write() so that mixer writes
respect limits set via snd_soc_limit_volume().

> diff --git a/sound/soc/sdca/sdca_asoc.c b/sound/soc/sdca/sdca_asoc.c
> index 1e69156ed13e5..20b3847c09a7c 100644
> --- a/sound/soc/sdca/sdca_asoc.c
> +++ b/sound/soc/sdca/sdca_asoc.c
> @@ -877,6 +877,14 @@ int sdca_asoc_q78_put_volsw(struct snd_kcontrol *kco=
ntrol,
>  	struct snd_soc_component *component =3D snd_kcontrol_chip(kcontrol);
>  	int ret;
> =20
> +	if (mc->platform_max) {
> +		if (ucontrol->value.integer.value[0] > mc->platform_max)
> +			return -EINVAL;
> +		if (snd_soc_volsw_is_stereo(mc) &&
> +		    ucontrol->value.integer.value[1] > mc->platform_max)
> +			return -EINVAL;
> +	}
> +
>  	ret =3D q78_write(component, mc, mc->reg, ucontrol->value.integer.value=
[0]);
>  	if (ret < 0)
>  		return ret;

[Severity: Medium]
Can a negative 64-bit long value still bypass mc->platform_max on 64-bit
kernels?

This guard only checks > mc->platform_max, leaving the < 0 and
> mc->max - mc->min checks in q78_write(), whose val parameter is const
int.  With CONFIG_SND_CTL_INPUT_VALIDATION disabled (the default), a raw
SNDRV_CTL_IOCTL_ELEM_WRITE passes the long value directly here.

A negative long such as (-1L << 32) + 50 (when platform_max is 10 and
max - min is 100) passes the platform_max check, narrows to 50 in
q78_write(), and writes past the volume limit.  When mc->platform_max is 0,
out-of-range 64-bit longs with in-range low 32 bits also narrow and succeed.

Validating < 0, > mc->platform_max, and > mc->max - mc->min on the long
values before calling q78_write(), as soc_mixer_valid_ctl() does, would
close both paths.

[Severity: Medium]
Does this still allow a partial update on stereo controls when the second
channel is out of range?

Because < 0 and > mc->max - mc->min remain inside q78_write(), channel 0 is
written to mc->reg before channel 1 is checked against those bounds.

If value[0] is valid and value[1] is negative (or above mc->max - mc->min
when mc->platform_max is 0), mc->reg is updated in hardware before the
second q78_write() returns -EINVAL, leaving the two channels out of sync.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216035451.5149=
-1-niranjan.hy@ti.com?part=3D1
