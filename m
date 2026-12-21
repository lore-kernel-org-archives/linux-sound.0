Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797813961;
	b=SzmWpKR+JT+L6RmuKuPM0ZkSp5o3sFFzS0LuF5DxwlLuFFQ2rh5m+fD+7R0h+W3wjPzE
	 0mb5D7TMn4p8K53k/ShuEbeIi2QkYn/41nAF6826YbdnGMgXWi1fOePeuJshzDzSlWIKu
	 CJ/pSsznGC6srwNNbaT6uSJARwzYpZyFWBmNX68cSoTx8ZsfGaJINxtn7VcgZ2cTG/VG8
	 es4AUr/MDanO9JX+wcl/7HnSzLlijBk73crQpOCaSXm3gl1DcaschvyE4VLbhq3Rv4AX+
	 3E9Pdd7jHEpPTDAgfgYGTI0+0zC5fra4mmx6IiyVgQA54LVoLcEKo+TdzQgigIoY+cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797813961;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PnocvxLO15K341IFnAL7m9zcFDrMfymEh1/8ELmLKmk=;
	b=Xy1kexGwj0SAkgg1FKsefidfxN5s1EWq3xcaSOqZsj50rYbYFFt+a4C/XGxzXOu0nNpc
	 kvPDX2rdEdmN9mHTbILhLuihj4yXUVN6Fbz56PgunqyZm1BH5QZeGqebZAi/xGPMpKsdi
	 gK2CO8wG3C/ECt/Mh8EHG59dJL998a1b8P9/qYbDh6T8zxYl/p2wVBEKQjKJ7O0bXsIfj
	 DntC6tD1G4yy06zkAhCGfBm48Zys1vHAjXGJD4TXB3ngPSN/6GtnqwqbJspgk8gfaT5re
	 wxchI0EtBD9pehmyB5Fvw7+4Q7VbRoaXFYcx4wDRpKxb54ZQsOyiI0gpLQuajf0qmFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GEmAnX8C;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D85D606A333
	for <linux-sound@vger.kernel.org>; Mon, 21 Dec 2026 00:46:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GEmAnX8C
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DBE651F000E7;
	Mon, 21 Dec 2026 00:46:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797813961;
	bh=PnocvxLO15K341IFnAL7m9zcFDrMfymEh1/8ELmLKmk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GEmAnX8CNizqL84wHhcD99MQF30gRIexRO+7pXQRXO3H+O6Q07BcguSZct5XqF2uG
	 PxTxqsX4+03apaIppVvCQ1MhwcwxbnoqOEaTRnRXNFFQcoj36c/pFsXAq/E0YZgpCa
	 H/URSOTYwn2ewHj06PlcxHxKVIEoFMTxIIcQCrYISrpHgORP2ZG8gLuYM2fWrZGx0s
	 BFSbyWRZ9Vy6vz3CUtIAOjmaKNx3cnXQ+i/QiUWRmVciJxdV+9aaTDsZefZaDeyErF
	 32kWiUP3NKzRvus5wk+T8nVgG+QPYEm92p0UCeaLtnlDvfd7o+znM+EBkfkChcwbb6
	 MojLJ+GsC7C+g==
Message-ID: <sashiko-outbox-280774@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 02/26] ASoC: soc-card: add
 soc_card_{to/from}_member()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kuninori Morimoto" <kuninori.morimoto.gx@renesas.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <87wlp3bhfr.wl-kuninori.morimoto.gx@renesas.com>
References: <87zetzbhgf.wl-kuninori.morimoto.gx@renesas.com>
 <87wlp3bhfr.wl-kuninori.morimoto.gx@renesas.com>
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
Date: Mon, 21 Dec 2026 00:46:00 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ASoC: soc-card: exports private unbound_list and core-internal
  list accessors
--

commit 36ff17fc44990aa1433d3a2d41f17a2b0e086add
Author: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>

ASoC: soc-card: add soc_card_{to/from}_member()

This commit adds macros and accessor functions to retrieve the list_head
members of struct snd_soc_card in preparation for encapsulating the struct
inside soc-card.c.

> diff --git a/include/sound/soc-card.h b/include/sound/soc-card.h
> index c8d0cacbee731..8940763071187 100644
> --- a/include/sound/soc-card.h
> +++ b/include/sound/soc-card.h
> @@ -97,6 +97,24 @@ void snd_soc_card_set_priv(struct snd_soc_card *card, =
void *data);
>  struct snd_soc_pcm_runtime *snd_soc_card_to_rtd(struct snd_soc_card *car=
d,
>  						 struct snd_soc_dai_link *dai_link);
> =20
> +#define SOC_CARD_LIST_DEFINE(member) \
> +struct list_head *snd_soc_card_to_##member##_list(struct snd_soc_card *c=
ard); \
> +struct snd_soc_card *snd_soc_card_from_##member##_list(struct list_head =
*list)
> +
> +#define SOC_CARD_LIST_HEAD_DEFINE(member) \
> +struct list_head *snd_soc_card_to_##member##_list_head(struct snd_soc_ca=
rd *card)
> +
> +/* see with SOC_CARD_LIST_ENTRY() in soc-card.c */
> +SOC_CARD_LIST_DEFINE(unbound);
> +
> +SOC_CARD_LIST_HEAD_DEFINE(rtd);
> +SOC_CARD_LIST_HEAD_DEFINE(aux);
> +SOC_CARD_LIST_HEAD_DEFINE(component);
> +SOC_CARD_LIST_HEAD_DEFINE(widget);
> +SOC_CARD_LIST_HEAD_DEFINE(path);
> +SOC_CARD_LIST_HEAD_DEFINE(dapm);
> +SOC_CARD_LIST_HEAD_DEFINE(dapm_dirty);

[Severity: Low]
Do the unbound, path, dapm, and dapm_dirty list accessors need to be declar=
ed
in include/sound/soc-card.h and exported with EXPORT_SYMBOL_GPL?

unbound_list_head is file-static in sound/soc/soc-card.c and all uses of
card->unbound_list stay inside soc-card.c, so SOC_CARD_LIST_DEFINE(unbound)
and SOC_CARD_LIST_ENTRY(unbound) add two unused exported symbols and an
unused macro pair that can be removed.

Similarly, path_list_head, dapm_list_head, and dapm_dirty_list_head are only
used in soc-card.c and soc-dapm.c, both part of snd-soc-core.  Exporting
them exposes internal card state to drivers; per sound/soc/soc-internal.h,
core-internal accessors can be declared there without EXPORT_SYMBOL_GPL.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/87zetzbhgf.wl-kunin=
ori.morimoto.gx@renesas.com?part=3D2
