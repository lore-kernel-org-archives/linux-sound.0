Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796881216;
	b=2xdsCV+2fM5gx6pQDYCxmx32N00HtXqLdSfrZnjOE/jkCSKTTz2ozRxx/09lRH4Df6vj
	 a/vCor72t6dmhiach16Vv0f4wflNubQuYsD8kxS8TR9PgkNVni0nGN4xEsr5gOviaWCCv
	 F2Af5X1WauQo7xA+F65XyI8PXFKoNs1VaSWTAsqRV69VROg1QopoqO0DlHWp5+5jsJlny
	 GclpXJkkNi+w4AOWJPkObx0Pm1lbu4ynHF4/J6qy8SLF4ycEL4RT265hzO1069CGb5JdM
	 1AwLzsC0slCn6SeJ7n6Y/YdGdpaCEhQEsVGNGANeXXE1HGgayGuyyYXPjItuWYfgfRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796881216;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Oy1Kq+dOgy5kUDNQnS2f7Yq13hNUYDvWCUOGT3oMowg=;
	b=xy9VRczmVSm18BI+bqzLpQKobYq7JTfOa7QUVR/pOlYF9OYhGmXZRFsuzZNLj04oKCU9
	 0HaDmk99XS8JEktWBrThcYOSvXD1xAHrI556MT+Cu5M7cs/UAOl3eRmei1SnZcRX22ktz
	 YWKV0DKqEMXcwynESYFGZgMMqPKv4G6h+h1a2287dTrOM+XccH91skgtE0ODmGuEzahLf
	 44s+sF/vonAr23vXmObsOLfKngHsJIQvGh4AZC2UphXWtY6Eet5ywOnZ440Ex1YSkfe7l
	 6Hj1pw0/UuOLcLi2isD2mL0TwAeq49VRMzE1hxtTkIBFCp94tFkkj4lItdNVRR1hmKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y7Q+HUYG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AF6D606A31A
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 05:40:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y7Q+HUYG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A381C1F0092B;
	Thu, 10 Dec 2026 05:40:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796881215;
	bh=Oy1Kq+dOgy5kUDNQnS2f7Yq13hNUYDvWCUOGT3oMowg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Y7Q+HUYGXihBOaZmmxTyYjLokOi7Anx6yGr1encCoLSfEiYEVRjLlB5FNgINs6caG
	 KVDoA23BMKGHdvL3CV1z8igrIyjXsYSKLYd93qSdudLhkevSuZPFRxQYoD9Gb2/zWV
	 VLGwoOu1q+pVvF6yA07b8bXT/vWfXKb4rgK9NSJPE5KT2qxJ+mW9qgvHc5jqjf5QNI
	 lwJ/tqzM9fj6R2IVAgQu320AZZQZvjozkCU1wajR5ekb8kBZNDvPSA43w77nsQTOIP
	 HcqVEV7ZV1LM7l7ETUO/C7x/d3ESncURE270wTAVDV9cI02/gxj6wauQzALCl0HWBi
	 HWNzE9jRV7QMA==
Message-ID: <sashiko-outbox-260260@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 05/23] ASoC: soc-card: move
 snd_soc_card_dpcm_mutex_xxx() to soc-card.c
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kuninori Morimoto" <kuninori.morimoto.gx@renesas.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <87pkv94s5u.wl-kuninori.morimoto.gx@renesas.com>
References: <87wlph4s6p.wl-kuninori.morimoto.gx@renesas.com>
 <87pkv94s5u.wl-kuninori.morimoto.gx@renesas.com>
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
Date: Thu, 10 Dec 2026 05:40:15 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] ASoC: hiding snd_soc_dpcm_mutex helpers breaks ma5311.c build
  and linking
- [Low] ASoC: commit message refers to dapm mutex instead of dpcm mutex
--

commit 1fdf20ace85d3b10d9907d5328ff3335325fbe64
Author: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>

ASoC: soc-card: move snd_soc_card_dpcm_mutex_xxx() to soc-card.c

This commit moves the DPCM mutex helpers out of include/sound/soc.h into
sound/soc/soc-card.c and sound/soc/soc-internal.h in preparation for
encapsulating struct snd_soc_card.

> Move snd_soc_card_dapm_mutex_xxx() to soc-card.c

[Severity: Low]
This should say snd_soc_card_dpcm_mutex_xxx() rather than
snd_soc_card_dapm_mutex_xxx().  The commit message also omits that the
macros are moved from include/sound/soc.h to sound/soc/soc-internal.h.

[ ... ]

> diff --git a/include/sound/soc.h b/include/sound/soc.h
> index d33c19bc404c5..d30f7ac61b7d5 100644
> --- a/include/sound/soc.h
> +++ b/include/sound/soc.h

[ ... ]

> -#define snd_soc_dpcm_mutex_lock(x) _Generic((x),			\
> -	 struct snd_soc_card * :	_snd_soc_dpcm_mutex_lock_c,	\
> -	 struct snd_soc_pcm_runtime * :	_snd_soc_dpcm_mutex_lock_r)(x)
> -
> -#define snd_soc_dpcm_mutex_unlock(x) _Generic((x),			\
> -	 struct snd_soc_card * :	_snd_soc_dpcm_mutex_unlock_c,	\
> -	 struct snd_soc_pcm_runtime * :	_snd_soc_dpcm_mutex_unlock_r)(x)
> -
> -#define snd_soc_dpcm_mutex_assert_held(x) _Generic((x),		\
> -	struct snd_soc_card * :		_snd_soc_dpcm_mutex_assert_held_c, \
> -	struct snd_soc_pcm_runtime * :	_snd_soc_dpcm_mutex_assert_held_r)(x)
> -
>  #include <sound/soc-component.h>
>  #include <sound/soc-jack.h>
> =20
> diff --git a/sound/soc/soc-card.c b/sound/soc/soc-card.c
> index 3c9b9e652e62d..99eef2187c949 100644
> --- a/sound/soc/soc-card.c
> +++ b/sound/soc/soc-card.c
> @@ -1170,3 +1170,18 @@ void snd_soc_card_dapm_mutex_assert_held(struct sn=
d_soc_card *card)
>  	lockdep_assert_held(&card->dapm_mutex);
>  }
>  EXPORT_SYMBOL_GPL(snd_soc_card_dapm_mutex_assert_held);
> +
> +void snd_soc_card_dpcm_mutex_lock(struct snd_soc_card *card)
> +{
> +	mutex_lock(&card->pcm_mutex);
> +}
> +
> +void snd_soc_card_dpcm_mutex_unlock(struct snd_soc_card *card)
> +{
> +	mutex_unlock(&card->pcm_mutex);
> +}
> +
> +void snd_soc_card_dpcm_mutex_assert_held(struct snd_soc_card *card)
> +{
> +	lockdep_assert_held(&card->pcm_mutex);
> +}

[Severity: High]
Does moving snd_soc_dpcm_mutex_lock() and snd_soc_dpcm_mutex_unlock()
out of include/sound/soc.h break building sound/soc/codecs/ma5311.c?

ma5311_reset_control_put() calls both helpers and only includes
<sound/soc.h>, so enabling CONFIG_SND_SOC_MA5311 fails to compile once
they are moved to sound/soc/soc-internal.h.

Keeping the macros in include/sound/soc.h and exporting
snd_soc_card_dpcm_mutex_lock() and snd_soc_card_dpcm_mutex_unlock() with
EXPORT_SYMBOL_GPL() is also needed so CONFIG_SND_SOC_MA5311=3Dm links.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/87wlph4s6p.wl-kunin=
ori.morimoto.gx@renesas.com?part=3D5
