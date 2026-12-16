Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797395582;
	b=y5hzncbOkN5ZjaALmstxuif0tDjsoSgzsZBr6MHZCipLVmWrf+sRaPMcjVOwxzv/6qjp
	 bmfAf1bHr1L3NwVg7OyBzyT4i0OjclJQ0TgEnUXxVaAOSKywEAnX+lbT7chChSmDa21sy
	 Loy3+KyA4PlxiC18Wce4IwXzmlSPWcH5nU6RjYuukz+HNm2u7F0VLeWvcJMqwVAVRVz9n
	 vuFSrAZKdOcq/zj9zpAj0fgYS0g8rr7+nBZ3nx0ody7kDkKsvBXuZJfHWDh3Fk+5EVTU1
	 KPmN77C0hbBixejv+WqFp8FRL9jAg+8nxdhO9P8TM4l0P8A0IWJXm8iUrIFmiuMG4HA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797395582;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5qZHW34RxQ4c7zOlu1McTsM0ZtGKldhreJUxibxMZp0=;
	b=s7hW/Q88tpIj8E0KL0iC7K2i1dhpRB3uTem561/7QJkWsrbpBYEgnF7au8PeLJzqmu9B
	 E4efWUCDnWVNwfjegPUqT83AM4b956hxd5d2strK4MIiiFGJ89gJExYRjsVjAeOuQ1Hja
	 Rvv1JOrCpjwuDfTqBxmcU9Kkw7ZBHIng8sEP9toNLa6IR7l9/dQaVqgId7H5t3n+pJzhw
	 HQxEwQnMV0wtNqoTB6H7nMS6SaO0mA4pHFUUgNnZzoWBnvqPIayH8W9TgAxPf3qFHzZgf
	 ow+z+DBhgITYZHfKfbNDgzzdOFBJps+Lehr5Y9L49LKcg8Cb0bLZRupu5myXPFsvSOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jPbPDMQf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C5A3606A31D
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 04:33:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jPbPDMQf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F1B21F01562;
	Wed, 16 Dec 2026 04:33:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797395582;
	bh=5qZHW34RxQ4c7zOlu1McTsM0ZtGKldhreJUxibxMZp0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jPbPDMQfpN14MBS4kwZGAcDWDAItouCIbJT47bzLkTIoFLC/bCAZaN5B/BJwzdoUC
	 tCrJKRng65xqoaG0YumigKceLEPDs50pOMGU7/OCA3CMtvs1ILaMqBZXunxBPniQ7t
	 4q8vamvdlewJ46IVX8Z2Pqhxlw4SmTX1el0JubP1mRrM3i0nJD2aNJxEa3eWAnDQOV
	 tz0VinX1GOpjXw8pSTlIPuu+N3uUaGC/+MCh2xsmfqM4UqKpJPA1VnC7FuGLib6V8y
	 RRL8HCyDQiiOUil1Vjr1mHWwif8qe4QgIP5VwyilxAwbqjsQqqyPayy7f24wywY1bG
	 6wSdO6VvF0jaQ==
Message-ID: <sashiko-outbox-272076@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 02/26] ASoC: soc-card: add soc_card_{to/from}_member()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kuninori Morimoto" <kuninori.morimoto.gx@renesas.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <87sdzxzwj3.wl-kuninori.morimoto.gx@renesas.com>
References: <87v74tzwjs.wl-kuninori.morimoto.gx@renesas.com>
 <87sdzxzwj3.wl-kuninori.morimoto.gx@renesas.com>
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
Date: Wed, 16 Dec 2026 04:33:01 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] ASoC: soc-card: exports private unbound_list and core-internal
  list accessors
- [Low] ASoC: soc-card: wrong source file in SOC_CARD_LIST_DEFINE
  comment
--

commit b127926245162a75acfd1f4b8722881d926d9fc2
Author: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>

ASoC: soc-card: add soc_card_{to/from}_member()

This commit adds macro-generated list_head accessor functions for struct
snd_soc_card members in preparation for encapsulating the struct.

> diff --git a/include/sound/soc-card.h b/include/sound/soc-card.h
> index c8d0cacbee731..5f31b33dba5ed 100644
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
> +/* see with SOC_CARD_LIST_ENTRY() in soc-component.c */

[Severity: Low]
This comment refers to soc-component.c, but SOC_CARD_LIST_ENTRY() is
defined in soc-card.c.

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
Do unbound_list, path_list_head, dapm_list_head, and dapm_dirty_list_head
need public declarations in soc-card.h and EXPORT_SYMBOL_GPL exports in
soc-card.c?

unbound_list_head is file-static in soc-card.c and card->unbound_list is
only used there, so snd_soc_card_to_unbound_list() and
snd_soc_card_from_unbound_list() have no external callers and can be
dropped.

path_list_head, dapm_list_head, and dapm_dirty_list_head are only used
within snd-soc-core (soc-card.c and soc-dapm.c), so keeping their
accessors in sound/soc/soc-internal.h without EXPORT_SYMBOL_GPL would
avoid exposing core-internal lists to drivers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/87v74tzwjs.wl-kunin=
ori.morimoto.gx@renesas.com?part=3D2
