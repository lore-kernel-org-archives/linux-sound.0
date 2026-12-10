Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796881862;
	b=WCrWFZpNhgf3N8hQxj4K860SesyCksztsZ1UkLVPG23LuwasKWGnzR2rz/ond0S5B1SJ
	 i4DNlsypUCj3LRPd6quO4JpizGoHYZu3gf1LlZUhhZmZWggp6q4NOs1oTH39ndaO8/uFY
	 b9dQBQeO0bNGDcyh4v9aHxXsCQYrJDTDTgU3NNXrQ/DuSt1LpqzMwrKhwkP3NblLHczf+
	 I0AL9CqJmWLBRYepsCPnM72uOyTCmZT8LoQtA/n27a6EQZcawnO3cQtQyZPIejZBG5NDx
	 SAW7dtCaLXqiJdwVfNmMXveLmN013atXhdw9nK7o2Ko9Lgti3aa8Pj3UJ7qdpneUtmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796881862;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=O1usc9msWA+IiDyNxJXL6l6c/a0/iP0AoGnYadU/xLo=;
	b=5PzeAYXhpGUnEpok/JelcxA/PqTf6aj59A1uW7m0TeRd8m8v2kcT0+2/c8T5+07ZoVIN
	 qXU6q36qRYHLFbpGeqH758kiq4ztg9o0efrxQ4XrEMkmihgaXrPWwa32VYt8KZXaIAyn8
	 Cc2AhKNZAeHwiiA4gED5nDNqQ42LRFtUIuX/34Y3Pmw/Vhf5WSaHN/6t1aQ/Z5DEUfpMl
	 q0eEIqpL+f46+tspso0gmGelCMcj1SYs16ybi7Pfmxv24d589/3wzno9lANzhqzk51EmJ
	 gfvKpBf6ez+lsOAaJQ2a/mUcacKz4b58W16Yx+r0FeM1e2Pd1JNnyocjuTPYtlZHLxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A1i1X6D7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2914606A31A
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 05:51:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A1i1X6D7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B4031F00936;
	Thu, 10 Dec 2026 05:51:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796881862;
	bh=O1usc9msWA+IiDyNxJXL6l6c/a0/iP0AoGnYadU/xLo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=A1i1X6D7brR5XhkzTxqIFJZjK3EKcpt71NtcdBuPnuWzSh5YPowcPo2ejmh0NLa59
	 hxofdMUvjqUFOU9UMZDZSc5YsLON0LvwZ/2wHO1XYflvE41hqfdK92zAk8r710cLxn
	 V+dskvkbmNBBXZtGsBjduw0EG4DkMyom6sJht9Jzl9VsqkOvMizXz2lc5OjVQOngcm
	 1ukEgCxZMCxnkhuPiB3pTdlthfws4MAf7m8uFWapf2lM+L4KwQeHiJqx2z6yJDG0d7
	 1srzwGxc5dzIk+1YQdKZ2B1+LLPv7AZUOuIF/QNZw4O0gIg76V79WQRR1OMoRUuf+T
	 WScxkY8q0cLbw==
Message-ID: <sashiko-outbox-260283@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 01/23] ASoC: soc-component: add
 soc_component_{to/from}_member()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kuninori Morimoto" <kuninori.morimoto.gx@renesas.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <87v7514s68.wl-kuninori.morimoto.gx@renesas.com>
References: <87wlph4s6p.wl-kuninori.morimoto.gx@renesas.com>
 <87v7514s68.wl-kuninori.morimoto.gx@renesas.com>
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
Date: Thu, 10 Dec 2026 05:51:02 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] ASoC: soc-component: core-internal list accessors exported
  publicly
- [Low] ASoC: soc-component: misspelled SOC_COMPOENT macros leaked in
  public header
- [Low] ASoC: soc-component: four newly exported list helpers have no
  callers
--

commit f6832c2a434c09a57c765eb2e4a39db12da837f8
Author: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>

ASoC: soc-component: add soc_component_{to/from}_member()

This commit adds helper functions to access the list_head members of
struct snd_soc_component via macros, and updates for_each_component(),
for_each_component_dais(), and soc-topology.c to use them.

> diff --git a/include/sound/soc-component.h b/include/sound/soc-component.h
> index cba4657b0882c..e01b83724f3c7 100644
> --- a/include/sound/soc-component.h
> +++ b/include/sound/soc-component.h

[ ... ]

> @@ -308,6 +308,20 @@ struct snd_soc_component *snd_soc_component_lookup_n=
olock(struct device *dev,
>  struct snd_soc_component *snd_soc_component_lookup(struct device *dev, c=
onst char *driver_name);
>  struct snd_soc_component *snd_soc_component_lookup_by_name(const char *c=
omponent_name);
> =20
> +#define SOC_COMPOENT_LIST_DEFINE(member)				\
> +struct list_head *snd_soc_component_to_##member##_list(struct snd_soc_co=
mponent *component);\
> +struct snd_soc_component *snd_soc_component_from_##member##_list(struct =
list_head *list)
> +
> +#define SOC_COMPOENT_LIST_HEAD_DEFINE(member)				\
> +struct list_head *snd_soc_component_to_##member##_list_head(struct snd_s=
oc_component *component)

[Severity: Low]
SOC_COMPOENT_LIST_DEFINE and SOC_COMPOENT_LIST_HEAD_DEFINE misspell
COMPONENT as COMPOENT, leak into the preprocessor namespace without
#undef for every driver including sound/soc.h, and hide the generated
prototypes from git grep and ctags.

Writing the explicit prototypes in the header would be shorter and
searchable.  SOC_COMPOENT_LIST_ENTRY and SOC_COMPOENT_LIST_HEAD_ENTRY in
sound/soc/soc-component.c repeat the COMPOENT typo, and list_entry()
there wraps struct snd_soc_component in a redundant typeof().

> +
> +/* see with SOC_COMPOENT_LIST_ENTRY() in soc-component.c */
> +SOC_COMPOENT_LIST_DEFINE(component_total);
> +SOC_COMPOENT_LIST_DEFINE(component);
> +SOC_COMPOENT_LIST_DEFINE(aux);

[Severity: Low]
Are snd_soc_component_{to,from}_component_list() and
snd_soc_component_{to,from}_aux_list() used anywhere?

They have no callers even at the end of this series, leaving four unused
EXPORT_SYMBOL_GPL() symbols.

for_each_card_components(), for_each_card_auxs(), and
for_each_card_auxs_safe() in include/sound/soc.h, as well as
snd_soc_card_aux_bind() and snd_soc_card_aux_unbind() in
sound/soc/soc-card.c, still access component_list and aux_list directly.

[ ... ]

> diff --git a/sound/soc/soc-component.c b/sound/soc/soc-component.c
> index 5dce8af9e7553..1a90a1832b0e1 100644
> --- a/sound/soc/soc-component.c
> +++ b/sound/soc/soc-component.c
> @@ -150,6 +150,55 @@ int snd_soc_component_device_link_add(struct snd_soc=
_component *component)
>  	return 0;
>  }
> =20
> +#define SOC_COMPOENT_LIST_ENTRY(member)				\
> +struct list_head *snd_soc_component_to_##member##_list(struct snd_soc_co=
mponent *component)\
> +{									\
> +	return &component->member##_list;				\
> +}									\
> +EXPORT_SYMBOL_GPL(snd_soc_component_to_##member##_list);		\
> +									\
> +struct snd_soc_component *snd_soc_component_from_##member##_list(struct =
list_head *list)\
> +{									\
> +	return list_entry(list, typeof(struct snd_soc_component), member##_list=
);		\
> +}									\
> +EXPORT_SYMBOL_GPL(snd_soc_component_from_##member##_list)
> +
> +#define SOC_COMPOENT_LIST_HEAD_ENTRY(member)				\
> +struct list_head *snd_soc_component_to_##member##_list_head(struct snd_s=
oc_component *component) \
> +{								\
> +	return &component->member##_list_head;			\
> +}								\
> +EXPORT_SYMBOL_GPL(snd_soc_component_to_##member##_list_head)

[Severity: Low]
Should snd_soc_component_{to,from}_component_total_list() and
snd_soc_component_to_dobj_list_head() be exported via EXPORT_SYMBOL_GPL()
and declared in include/sound/soc-component.h?

Both lists are internal to snd-soc-core: component_total_list_head and
for_each_component() live in sound/soc/soc-internal.h, and dobj_list_head
is only used by soc-component.c and soc-topology.c, which are linked
together into snd-soc-core.

Declaring them in sound/soc/soc-internal.h without EXPORT_SYMBOL_GPL()
would avoid exposing raw mutable internal list_head pointers to external
drivers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/87wlph4s6p.wl-kunin=
ori.morimoto.gx@renesas.com?part=3D1
