Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797510315;
	b=r0WmHtQA4PLbvkHos73OuWcQqhGowYX9LXOIOlGLhJyRRx9QmJ5IGgUAwPFRbr1pJK+v
	 RLuYqUSE831CT9jssUo4bNT4Brc1MwKv7jRZIbwKgwh0bCWMRJQtFx8qBsELB9VXe6vQp
	 oB9WLAHopwmWkPFqakpcbbve+2ZuopVcq9+l2YfiA8yax/hmQ3o/HkN7jd1pBJ7Q94b4R
	 RYG927fzfVG/w1Z7TRf2wMlkj6vg2sbDHKF2FTpBfuHVWVjXR/qOo14xuHSVyQnNj2Npz
	 PhjJ6bmSTdy5HjPuKQsjvdU2Ani/J2fQbqUiqFeP+NWQKV+84czi8BBVhCo813/EmCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797510315;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Date:From:To:
	 Cc:Subject:Message-ID:In-Reply-To:References:Organization:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=y2pBdZ8q508ou3FwVeRD+K/em6o2k64wcyO5BkHrZQs=;
	b=GPCcNmWW3x6XWmDKvTlMeEoEdtkIqZBmED+wTphOF/saBAG+W2kIuyLAk89KGdRn1Fjr
	 oZjpDXKJ9GixT0Ju1t2EFJWYnxw8+k96RUnHGD1Lw+9hwozqzTfrRWOXgyrqY9c0uw3Lk
	 f8QbEwNeHzdrfJWAfm14t9HlOeXoZwPmDKAyuyO6jQ0rTMD0NBeqIc1B0cy/TBZfJbFtV
	 ZBIA2fSdcFemsKDJgVWUV8zTKcKMoRaYrnHzndDrg9muYxkk7GzcUbi9OqllWjgZrMtBw
	 odGAPMEopzBspaTsEEAFPZKqCpGffzoeCR7hqjww+5Qt81CtUjc8KIVoRaX/vycdoQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=UQuPOWQZ;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AFEB606A323
	for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 12:25:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AFEB606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=UQuPOWQZ
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id B0497C072A3;
	Thu, 17 Dec 2026 12:25:30 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 0F5AA604ED;
	Thu, 17 Dec 2026 12:25:13 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 37B01103C10E0;
	Thu, 17 Dec 2026 13:25:08 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797510312; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=y2pBdZ8q508ou3FwVeRD+K/em6o2k64wcyO5BkHrZQs=;
	b=UQuPOWQZlh+HMNCYEIEuqtZ6S6OFOt+AXgvyfkxeGvxyNf5PYaoHgxEwukScv1JO6rgHfl
	pJNrlOlhePLOyajTRunV+HbBeaKj9sam+1QBd5RKjOn0ut8GCEsYZlJ0HUBhkg73qoLJwP
	eSXRgKrN+fbgOMCKWGqn5mAKqpTtGH0vgjzZ/UtpmY/BWGQVjwRDOtLnKbjuDtGSvqya1q
	7/+vAdk7gYAIp/RsqkCXSib4tdvSvuw/KmqiSSiYQSbHrqJxHUM+D8JUvVPcSSDOl9DD+C
	F3PTr8BhajjFl01InrZmaX6I9ZVitQToZAFQq9e/LTOfucJcwuG21kXRlCUx/w==
Date: Thu, 17 Dec 2026 13:25:06 +0100
From: Herve Codina <herve.codina@bootlin.com>
To: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
Cc: RAGUENES Jean Noel <jean-noel.raguenes2@cs-soprasteria.com>, Liam
 Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, Jaroslav
 Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, Rob Herring
 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, linux-kernel@vger.kernel.org,
 linux-sound@vger.kernel.org, devicetree@vger.kernel.org
Subject: Re: [PATCH v1 2/4] ASoC: codecs: gain-ranges: Support signed I/O
 values
Message-ID: <20261217132506.74ed435a@bootlin.com>
In-Reply-To: <e97798743dca7aebb567fa4716efc812037b5a4f.1797436020.git.chleroy@kernel.org>
References: <cover.1797436020.git.chleroy@kernel.org>
	<e97798743dca7aebb567fa4716efc812037b5a4f.1797436020.git.chleroy@kernel.org>
Organization: Bootlin
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-redhat-linux-gnu)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3

On Wed, 16 Dec 2026 17:06:08 +0100
"Christophe Leroy (CS GROUP)" <chleroy@kernel.org> wrote:

> IIO channels can expose negative raw values, whereas the gain range
> helpers currently handle unsigned GPIO values only.
> 
> Use signed I/O values and accept explicit minimum and maximum bounds.
> Update simple-amplifier to retain its existing GPIO bounds.
> 
> Use 64-bit intermediates for range lengths, point accumulation and
> index-to-value conversion to handle the full signed input domain.
> Reject ranges whose point counts cannot be represented by the existing
> unsigned fields.
> 
> Signed-off-by: Christophe Leroy (CS GROUP) <chleroy@kernel.org>
> ---
>  sound/soc/codecs/gain-ranges.h      | 25 ++++++++++++-------------
>  sound/soc/codecs/simple-amplifier.c |  2 +-
>  2 files changed, 13 insertions(+), 14 deletions(-)
> 
> diff --git a/sound/soc/codecs/gain-ranges.h b/sound/soc/codecs/gain-ranges.h
> index c16909d59f55..739fb1b80950 100644
> --- a/sound/soc/codecs/gain-ranges.h
> +++ b/sound/soc/codecs/gain-ranges.h
> @@ -19,7 +19,7 @@
>  #include <sound/tlv.h>
>  
>  struct snd_soc_gain_point {
> -	u32 io_val;
> +	int io_val;
>  	int gain_db;
>  };

...

>  
> -static inline u32 snd_soc_gain_ranges_to_value(const struct snd_soc_gain_ranges *ranges,
> +static inline int snd_soc_gain_ranges_to_value(const struct snd_soc_gain_ranges *ranges,
>  					       unsigned int kctrl_val)
>  {
>  	unsigned int index = kctrl_val;
> @@ -184,8 +183,8 @@ static inline u32 snd_soc_gain_ranges_to_value(const struct snd_soc_gain_ranges
>  
>  		if (index < range->nb_points)
>  			return range->min.io_val <= range->max.io_val ?
> -			       range->min.io_val + index :
> -			       range->min.io_val - index;
> +			       (s64)range->min.io_val + index :
> +			       (s64)range->min.io_val - index;

Why those casts?

An int is returned anyway. Do I miss something?

Best regards,
Hervé
