Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797814179;
	b=0YgqgyUmK7HJCMRVx767PcS4QWhJKfvjKOS90kln4IeuYyygnwzN1Ur2i3lPy1fjM7lA
	 JOhoS7+q8QTgi7AvIbPZcwWf1CcRSKPLnopZtRxKxZ/uRastBeVo+pFy8+iFGsz4jr05n
	 kZC+sMUh4evkB57LmyOz0g+VKc9+1lqw+LJSV6Eu9MbwKXEFnT2HMb6aP6NcW0+TgDtoU
	 Wkx/nqncLP5WRuiS4unab5rawRD564k6wY7GxKpyf6IVnTMmsAOqapkV/eq65A3ya8vA/
	 sx3+OVB0FlgxPLGA/XTqU9QAZdAYQRMgXpOxeI8QzCoSnTVur0R9ONiYlP0eCMChJTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797814179;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=F3ECTqoKx4hfktb/QhIrnNor4dLOgNaIXJ4g9laSGlA=;
	b=3lNR9TQUf6CCc/bKmLslnJydyEZ4/cgr6bBcLDctOhvOJe7lRIMEKw8au4jkBYdiZLAc
	 pvyEvl2jFjEUpd+PxkXgRfJWU9fkG/7js4myVDWPQqZ84J6GgVLNXEGeYlxtjLlvYNQtd
	 hAXz8n2KsMrBH5lkfRWVWWxoGtmbQa4mk1zIhwHzRBSXqP9igRDFxfuAyRRJGIyD7s/F1
	 XSVlJxA3TItQAq08i5pdhQQxjbktzISROABPfzKtgXLojSrRIpA3CiKKwDIbLiJZOgaCk
	 exqcn8VXo0lByDLExuOkemXne4V4by+phOgaY6zWmhFDViqMSr2DeJCqLod+mqaAVzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cy2Im63z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAABC606A31A
	for <linux-sound@vger.kernel.org>; Mon, 21 Dec 2026 00:49:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cy2Im63z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B5201F000D9;
	Mon, 21 Dec 2026 00:49:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797814179;
	bh=F3ECTqoKx4hfktb/QhIrnNor4dLOgNaIXJ4g9laSGlA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Cy2Im63zfSGoDRWGL0pDT5faa0N0w23YIfM3Hue9LHENpK4fjTwoaUUsvHLcVD2zx
	 /MK8w49KEh2xPuuTzEF5rsSOsmyErnHZ2IyGIF4wNY9+R8g3b2ETudppt+nJKYXTLd
	 GxVQMJIu3HZ8M+xHOOfU7HpltGCswrh/zrU7cYkLx7p3IMvPbiA8SDz/iD2iA8a0QL
	 jCWW0ru7FYs7IjWt8+KWSo+T09Hz0tKaFogdVHM1vVFBAcast0vWyFH7fmWbR0R3wG
	 wiY0p+fAa+smvfnXzhvqoa5mGD+M0k3Z2ExRYK7GI/b0XoC9ZLHeYx/JHNDRaCZ56O
	 Dx/CK9DrRWoBQ==
Message-ID: <sashiko-outbox-280789@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 26/26] ASoC: soc-card: tidyup for_each_card_widgets()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kuninori Morimoto" <kuninori.morimoto.gx@renesas.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <87y09ja2sl.wl-kuninori.morimoto.gx@renesas.com>
References: <87zetzbhgf.wl-kuninori.morimoto.gx@renesas.com>
 <87y09ja2sl.wl-kuninori.morimoto.gx@renesas.com>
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
Date: Mon, 21 Dec 2026 00:49:38 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ASoC: soc-card: per-iteration out-of-line call in
  for_each_card_widgets()
--

commit e9b5bf295388a40fadea7d15325bfc31f0d25d65
Author: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>

ASoC: soc-card: tidyup for_each_card_widgets()

This commit updates for_each_card_widgets() and for_each_card_widgets_safe()
to use snd_soc_card_to_widget_list_head() instead of accessing
card->widget_list_head directly.

> diff --git a/include/sound/soc-card.h b/include/sound/soc-card.h
> index 22c65f8554979..1ebc8a3453395 100644
> --- a/include/sound/soc-card.h
> +++ b/include/sound/soc-card.h
> @@ -264,9 +264,9 @@ SOC_CARD_LIST_HEAD_DEFINE(dapm_dirty);
>  	list_for_each_entry(dapm, snd_soc_card_to_dapm_list_head(card), dapm_li=
st)
> =20
>  #define for_each_card_widgets(card, w)					\
> -	list_for_each_entry(w, &card->widget_list_head, widget_list)
> +	list_for_each_entry(w, snd_soc_card_to_widget_list_head(card), widget_l=
ist)
>  #define for_each_card_widgets_safe(card, w, _w)				\
> -	list_for_each_entry_safe(w, _w, &card->widget_list_head, widget_list)
> +	list_for_each_entry_safe(w, _w, snd_soc_card_to_widget_list_head(card),=
 widget_list)

[Severity: Low]
Does passing snd_soc_card_to_widget_list_head(card) directly to
list_for_each_entry() and list_for_each_entry_safe() introduce an
out-of-line function call on every loop iteration?

Both macros evaluate head on each iteration in list_entry_is_head().
Because snd_soc_card_to_widget_list_head() is defined out-of-line in
sound/soc/soc-card.c and declared without __attribute_const__, the compiler
cannot inline or hoist the call on non-LTO builds.

In sound/soc/soc-dapm.c, tight walks like dapm_reset() and nested walks like
snd_soc_dapm_link_dai_widgets() now emit an external call and compiler memo=
ry
barrier per widget instead of comparing against a single pointer offset.

Marking SOC_CARD_LIST_HEAD_DEFINE() with __attribute_const__ or caching the
list_head pointer once per loop would avoid the per-iteration calls while
keeping struct snd_soc_card encapsulated.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/87zetzbhgf.wl-kunin=
ori.morimoto.gx@renesas.com?part=3D26
