Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797212632;
	b=DVYOnsk5ASzD7970hNNsoZOaCBIyfW7vUiptLaxrAeO9D7sV0ZBVGls+R2Ea2u0MRrlz
	 Eac92Yo3PLRjwGdD+xod/oTWAv2g5CsdLug5mjEEBVqv+Ax+EpivOgG0uXVQ3PmXf3gRF
	 v7Cp6MOkh1E8kTu9k5PcwI3eMLo7XnPpQgXQfJknkCcM/QuI/4sbGmnjTZYokdh8E25Ti
	 vQfiPO2LYvruRn20LtsJMsPC6x3i9OunbxF14WumSwVeTVkJfvohotIJaKxVXZi7PHCjk
	 BjVqmegpJZVoM08Edm3fEZeF4gv1nHrt4tEBlUj1WcTyHGGSBbZJ8H4poEaWEf1bWFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797212632;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=euHU6D+Mg4hgbt31I92eNKhCXB/4aCEoalPIT8RQJII=;
	b=ThVYtY1kZO/te8WlZH3qGJBgulJfd8A/3qz53q1kyoF3fKAR/QuK6zoKNTcnYsGwSXjL
	 IP7feUS/xThd3IkbAi5SZI/yoDOBWch/vXh7Il2InCiXPvQZBenlxzJoBmiJ97MFDfUo6
	 +K7UuZhnQ8Zt/lkhyal4Uu0Jzfxyad1dHjjDU4gdojEcSMjZz/73/19N0/O5B0yq078sn
	 Zm2vZhXXiT/R/DOt/MU5Y/gf1c0sL9imFk9OGq90RD9KM5WMV9OulyPSXaONizVirq5Ef
	 cwAHfgGziyBlwf9tQ1Lcq9sVXgaramPxfRMi4h2qh8ex5yGOShUo25EzKhfw6Zi0TWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IW9qaVJK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39C56606A31D
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 01:43:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IW9qaVJK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A387B1F01563;
	Mon, 14 Dec 2026 01:43:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797212631;
	bh=euHU6D+Mg4hgbt31I92eNKhCXB/4aCEoalPIT8RQJII=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IW9qaVJKN3THUMpKjbV2eu08AwAW19TmcBGYJ+YUvb7rZoREmyNZNGpuQhpOzoUGw
	 3R+46h40wAi6g8njfi3qTdYKbKedgeOQchO7KuKhsUM9OwStWemTjlyjUrrGC/XuC4
	 zTdN0UPd4l/33P8woE6eYAsJHbYrVkm80WIcRWm3p+zyXVVzgvFLVmyxux63YwLcs1
	 O+jJV1W6Z6dCcqDD9MAT9xUv6srkbV+7wG3Izz3Kb11AKxvUT5Tmemw7UD2djkq/ps
	 oCw8jLxcfetct9Iz8W4Z7VvljMpEV5FRzvPrwi0OKCIlvgi5SJgY4nnoB8mxeDe/5k
	 5n24gPGwvGwTQ==
Message-ID: <sashiko-outbox-267610@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 02/23] ASoC: soc-component: add
 soc_component_{to/from}_member()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kuninori Morimoto" <kuninori.morimoto.gx@renesas.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <87wlpcbqab.wl-kuninori.morimoto.gx@renesas.com>
References: <87zeu8bqc0.wl-kuninori.morimoto.gx@renesas.com>
 <87wlpcbqab.wl-kuninori.morimoto.gx@renesas.com>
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
Date: Mon, 14 Dec 2026 01:43:51 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] ASoC: soc-component: core-internal list accessors exported
  publicly
- [Low] ASoC: soc-component: leaked header generator macros and stale
  comment
- [Low] ASoC: soc-component: four newly exported list helpers have no
  callers
--

commit 1a1becc7ec2efb42702e69bafa8018320d67890e
Author: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>

ASoC: soc-component: add soc_component_{to/from}_member()

This commit adds macro-generated accessor functions for the list_head
members of struct snd_soc_component and converts callers in
soc-component.h, soc-internal.h, and soc-topology.c to use them.

> diff --git a/include/sound/soc-component.h b/include/sound/soc-component.h
> index cba4657b0882c..a662ff446ab18 100644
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
> +#define SOC_COMPONENT_LIST_DEFINE(member)				\
> +struct list_head *snd_soc_component_to_##member##_list(struct snd_soc_co=
mponent *component);\
> +struct snd_soc_component *snd_soc_component_from_##member##_list(struct =
list_head *list)
> +
> +#define SOC_COMPONENT_LIST_HEAD_DEFINE(member)				\
> +struct list_head *snd_soc_component_to_##member##_list_head(struct snd_s=
oc_component *component)
> +
> +/* see with SOC_COMPOENT_LIST_ENTRY() in soc-component.c */

[Severity: Low]
Can SOC_COMPONENT_LIST_DEFINE and SOC_COMPONENT_LIST_HEAD_DEFINE be
dropped in favor of explicit prototypes, or at least #undef'd after use?
Because include/sound/soc.h includes this header, both internal generator
macros leak into the preprocessor namespace of every ASoC driver and hide
the declarations from git grep and ctags, while taking more lines than
explicit prototypes like snd_soc_dai_{from,to}_dai_list() in
include/sound/soc-dai.h.

Also, the comment above references the misspelled macro name
SOC_COMPOENT_LIST_ENTRY(), and SOC_COMPONENT_LIST_ENTRY() in
sound/soc/soc-component.c redundantly wraps struct snd_soc_component in
typeof(...) inside list_entry().

> +SOC_COMPONENT_LIST_DEFINE(component_total);
> +SOC_COMPONENT_LIST_DEFINE(component);
> +SOC_COMPONENT_LIST_DEFINE(aux);

[Severity: Low]
Do snd_soc_component_{to,from}_component_list() and
snd_soc_component_{to,from}_aux_list() have any callers?

Across the rest of the series, these four exported helpers remain unused
while external accesses to component->component_list and
component->aux_list stay unconverted in for_each_card_auxs(),
for_each_card_auxs_safe(), and for_each_card_components() in
include/sound/soc.h, as well as snd_soc_card_aux_bind() and
snd_soc_card_aux_unbind() in sound/soc/soc-card.c.  Should those call
sites be converted here, or should these exports be deferred until they
have callers?

[ ... ]

> diff --git a/sound/soc/soc-component.c b/sound/soc/soc-component.c
> index 5dce8af9e7553..09a62078a561c 100644
> --- a/sound/soc/soc-component.c
> +++ b/sound/soc/soc-component.c
> @@ -150,6 +150,55 @@ int snd_soc_component_device_link_add(struct snd_soc=
_component *component)
>  	return 0;
>  }
> =20
> +#define SOC_COMPONENT_LIST_ENTRY(member)				\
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
> +#define SOC_COMPONENT_LIST_HEAD_ENTRY(member)			\
> +struct list_head *snd_soc_component_to_##member##_list_head(struct snd_s=
oc_component *component) \
> +{								\
> +	return &component->member##_list_head;			\
> +}								\
> +EXPORT_SYMBOL_GPL(snd_soc_component_to_##member##_list_head)
> +
> +/* for git grep */
> +/*
> + * snd_soc_component_to_component_total_list()
> + * snd_soc_component_from_component_total_list()
> + */
> +SOC_COMPONENT_LIST_ENTRY(component_total);

[ ... ]

> +/*
> + * snd_soc_component_to_dobj_list_head()
> + */
> +SOC_COMPONENT_LIST_HEAD_ENTRY(dobj);

[Severity: Low]
Should snd_soc_component_{to,from}_component_total_list() and
snd_soc_component_to_dobj_list_head() be kept internal to snd-soc-core
instead of being declared in include/sound/soc-component.h and exported
with EXPORT_SYMBOL_GPL()?

component_total_list_head is static in soc-component.c, and its companion
snd_soc_component_total_list_head() and for_each_component() are kept
non-exported in sound/soc/soc-internal.h.  Similarly, dobj_list_head is
only used by soc-component.c and soc-topology.c, which are both linked
into snd-soc-core.  Exporting these accessors widens the module symbol
surface and exposes raw internal list_head pointers to external drivers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/87zeu8bqc0.wl-kunin=
ori.morimoto.gx@renesas.com?part=3D2
