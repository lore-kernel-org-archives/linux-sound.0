Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437982;
	b=n3/ldwdr0o9LZK0jqyKFtwkEQi7OkYqEzzZojhdlqQEFC7Ug/rQdqYP5xAY+yIMmhGLf
	 oNtQZUaloRMOgghCmTYHhY8nX14SBx42d8v7/9PdFsx/u9OkSOkZa813p6KjyBtVYsRVG
	 DNz4KsjWk6lqNf9o5s5yrREAurTLLVOLjx+LO0Et5hNlhpdEPw2KGuciuMKgroqovTiz1
	 jLFIvahWRfGuQOY04LXy4w9emOvsXksmij0VqoshMZ2fGc04AZ7nqotVA+v2L3buEd8CJ
	 1aexRIImMraEE7JTIlbcQ6MX3yDPgrxMPGmIGtmuvp0VsxTu3XS2tC8t7Ttse97k+FQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437982;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Z1+b9z4vvxHVaNmKIXi7cGOG5sR0O1gzo1DY6GB/jHs=;
	b=gYTAOPSv8JF5U/J22p2MlRxMlvMhRRDzCLQn6HyDCo+as+Pnc4TQK6ARm6XIGxQlFtgn
	 HFahKItvg1hm4bu0cXcLT1VvoNMJDTAIQ/E09bWUMCKQXcIVz6+A4TZBQHXGOJa9AhQ8x
	 D0cXDCj/HPgXRu7Q8ftdDeaorbe5+5iVCboUSy/LvDLVWigtY5f6Ib8dHqt3DkX4jN+7f
	 fKcIv1APGwnSd1qV6rhYwJuKq/n791nNA4Tm50qDFgjy/EgXhsdNM7iit6V983DJHuu9c
	 BECs4Z+tC++b3gu62Fwfd3rTquhMszXzz6+oxf4Qm/eI4A272KJ0H5si3zsv2TVA+fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VsQPyiFQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79616606A31D;
	Wed, 16 Dec 2026 16:19:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VsQPyiFQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 09A151F01562;
	Wed, 16 Dec 2026 16:19:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797437982;
	bh=Z1+b9z4vvxHVaNmKIXi7cGOG5sR0O1gzo1DY6GB/jHs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VsQPyiFQDzwS7e3ygflRi8DWxvXhHs2UfaoDh6tw/lPW0Qx+nwf339zB86eKM7SKC
	 tZzDCtN9JzPL2rmuAzv8t+/lqzou7+F8vjonss3+cG5QQiahDrKHixNBmOprCgNiAe
	 uRaHrcD2KXREfHrcRIyd9JsR3pdRyINlYcBJ3JVVPI21V+NlSgqOuod1suNsip0AlN
	 cgnqp4Go8suEPAAKLxirFYnVkAVtDktwiOlm2cFLDEvsvCxIutSsCGyMdLCb0qEotC
	 W5VnVWxnF45vxUSffNFH/DA6FpoiKbOJRrlLGhU3lGKsHfVyh+zBQdHTRUcIYemqDC
	 uuNOZWQuVfkTA==
Message-ID: <sashiko-outbox-273453@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 1/4] ASoC: simple-amplifier: Extract reusable gain
 range helpers
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?Q2hyaXN0b3BoZSBMZXJveSAoQ1MgR1JPVVAp?= <chleroy@kernel.org>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <faaff9c45a0df6bb5c900b25ddc6f9d8824477f5.1797436020.git.chleroy@kernel.org>
References: <cover.1797436020.git.chleroy@kernel.org>
 <faaff9c45a0df6bb5c900b25ddc6f9d8824477f5.1797436020.git.chleroy@kernel.org>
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
Date: Wed, 16 Dec 2026 16:19:41 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] ASoC: unchecked 32-bit overflow in
  snd_soc_gain_ranges_parse() and TLV builder
- [Low] ASoC: gain-ranges.h missing linux/device.h include
- [Low] ASoC: gain-ranges.h defines large helpers and sort callback
  static inline
- [Low] ASoC: gain-ranges.h has unprefixed devm and undocumented alloc
  lifetimes
- [Low] ASoC: simple-amplifier: unused linux/minmax.h include left
  behind
--

commit 30e73de779ba2310b70681dd4cc975bb1fb9ab2c
Author: Christophe Leroy (CS GROUP) <chleroy@kernel.org>

ASoC: simple-amplifier: Extract reusable gain range helpers

This commit moves the gain-ranges parsing, control value mapping, and
TLV allocation helpers out of simple-amplifier.c into a new
sound/soc/codecs/gain-ranges.h header so they can be shared with
audio-iio-aux.

> diff --git a/sound/soc/codecs/gain-ranges.h b/sound/soc/codecs/gain-range=
s.h
> new file mode 100644
> index 0000000000000..c16909d59f55b
> --- /dev/null
> +++ b/sound/soc/codecs/gain-ranges.h
> @@ -0,0 +1,226 @@

[ ... ]

> +#include <linux/bug.h>
> +#include <linux/errno.h>
> +#include <linux/math.h>
> +#include <linux/minmax.h>
> +#include <linux/of.h>
> +#include <linux/slab.h>
> +#include <linux/sort.h>
> +#include <linux/types.h>
> +#include <sound/tlv.h>

[Severity: Low]
Is linux/device.h missing from this include list?

snd_soc_gain_ranges_parse() dereferences dev->of_node and calls
devm_kzalloc_objs(), neither of which is provided by the headers included
here.  Including gain-ranges.h standalone or before linux/device.h will
fail to compile.

[ ... ]

> +static inline int snd_soc_gain_range_cmp(const void *a, const void *b)
> +{
> +	const struct snd_soc_gain_range *ra =3D a, *rb =3D b;
> +
> +	/* Ranges a and b don't overlap. This has been already checked */
> +	return ra->min.gain_db - rb->max.gain_db;
> +}

[Severity: Low]
Should these helpers live in a shared .c file rather than as static inline
functions in a header?

snd_soc_gain_range_cmp() is passed by pointer to sort(), so the compiler
cannot inline it and emits a separate copy in each translation unit.
snd_soc_gain_ranges_parse() and snd_soc_gain_ranges_alloc_tlv() are also
cold probe-time helpers that get duplicated in every including module; a
small helper module (like adau-utils or wcd-common) would avoid the
duplication and keep the internal parsing helpers private.

[ ... ]

> +static inline int snd_soc_gain_ranges_parse(struct device *dev,
> +					    struct snd_soc_gain_ranges *ranges,
> +					    const char *ranges_property,
> +					    unsigned int max_io_val,
> +					    unsigned int *kctrl_max,
> +					    unsigned int *kctrl_val)
> +{

[ ... ]

> +	ranges->tab_ranges =3D devm_kzalloc_objs(dev, *ranges->tab_ranges,
> +					       ranges->nb_ranges);
> +	if (!ranges->tab_ranges)
> +		return -ENOMEM;

[Severity: Low]
Should snd_soc_gain_ranges_parse() carry a devm_ prefix and document its
allocation lifetimes?

It allocates ranges->tab_ranges with devm_kzalloc_objs() (and leaves
ranges->tab_ranges and ranges->nb_ranges populated on later loop errors),
whereas snd_soc_gain_ranges_alloc_tlv() uses unmanaged kzalloc_objs() that
callers must kfree().  Using a devm_ prefix and brief kernel-doc comments
would make that ownership asymmetry clear to future callers.

[ ... ]

> +		range->nb_points =3D abs_diff(range->min.io_val, range->max.io_val) + =
1;
> +		*kctrl_max +=3D range->nb_points;
> +	}
> +	*kctrl_max -=3D 1;

[Severity: Medium]
Can range->nb_points and *kctrl_max overflow 32-bit unsigned arithmetic
here?

For a full 32-bit range (such as 0 to UINT_MAX), abs_diff(...) + 1 wraps
range->nb_points to 0 and *kctrl_max -=3D 1 underflows to UINT_MAX.
snd_soc_gain_ranges_to_value() then hits WARN(1) on every lookup, and
snd_soc_gain_ranges_alloc_tlv() emits corrupted non-monotonic DB_RANGE
TLV bounds.

Because snd_soc_gain_check_new_range() only rejects overlapping gain_db
ranges, multiple large ranges can also overflow *kctrl_max +=3D
range->nb_points and the TLV index accumulator, or exceed INT_MAX and
wrap uinfo->value.integer.max negative on 32-bit architectures.  Checking
the point count and cumulative sum for overflow (and bounding *kctrl_max
to INT_MAX) would prevent this.

> diff --git a/sound/soc/codecs/simple-amplifier.c b/sound/soc/codecs/simpl=
e-amplifier.c
> index 0df04c6cf3865..f5969df728e83 100644
> --- a/sound/soc/codecs/simple-amplifier.c
> +++ b/sound/soc/codecs/simple-amplifier.c
> @@ -12,15 +12,14 @@
>  #include <linux/bitmap.h>
>  #include <linux/bits.h>
>  #include <linux/gpio/consumer.h>
> -#include <linux/math.h>
>  #include <linux/minmax.h>
>  #include <linux/module.h>

[Severity: Low]
Can linux/minmax.h be dropped here as well?  swap() was its only user in
simple-amplifier.c and has moved to gain-ranges.h.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797436020.gi=
t.chleroy@kernel.org?part=3D1
