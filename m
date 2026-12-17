Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797509630;
	b=xQCm/224yAouKeMn93gi6iGO9rk/HRK4/yYfLZK8QuQwKG7U76x2izix3WP1Qpdd0XAO
	 bkg4rhk6syvlCRYi0Eq6kBNtjBx+/KnNVQP+yIcmmIMoT/363tC3AFlSmgYnPNuzQgkiB
	 oAJViVqZUVrNG30fUQcH+0qKjV/oGrG61bMZkc2+4x0Xf3iNeRm2pGhl6V0zolobMNmYd
	 SMv8ToTxl2CYXQm2HIsHkJoHTP/at2eZUcPA1bgqyH8+LqID+4lceIyHCkpXXY9zzAMrp
	 VtM/soa5HBA9Y56NvqBW2jRtZFrVeQlOBL+0BGjyjpmX5jvcd7EwYXVAA7swDWcVyWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797509630;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Date:From:To:
	 Cc:Subject:Message-ID:In-Reply-To:References:Organization:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=+3Fw0k0FEkk8OwJAaNUaqIcQDv5vd/ybiplLH7PE5bM=;
	b=3yhAuXsXRm5vjS5XFWU/0Msysr+lLzqq4mhrtDUyOdy7zLYGCJzmThmZnXAUjV3A5pDn
	 j04R6D1UBzWMU2OZfJwOo5VVG9v/+yjRtsAXoVl6lJ02fUdanNJsZVpE4Y5Ft7w+wAJ4M
	 5xDdutKxw4M9/h4eRtfyGLIYKHp5VoDJIHH6MiULidXTAlcFBL3DsasfohoZO0ifkaYz+
	 OMBVkysKdUBoWZmYUopAkdFO2UByz7QrhwxO3QOs9/9SDJTa4aYojcFIAKPnojM07jhiq
	 xPjc6mTr8XXp1MfBJbhlC4Z0NG3cjLPVsijvkPBoZWxivkHsXIk4Xj1/o3GeNesrVGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=0nYo8uWi;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBADE606A334;
	Thu, 17 Dec 2026 12:13:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBADE606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=0nYo8uWi
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 34EF51A1AF5;
	Thu, 17 Dec 2026 12:13:47 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id EB2F4604ED;
	Thu, 17 Dec 2026 12:13:46 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 1FC7A103C1037;
	Thu, 17 Dec 2026 13:13:41 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797509625; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=+3Fw0k0FEkk8OwJAaNUaqIcQDv5vd/ybiplLH7PE5bM=;
	b=0nYo8uWijZVGdT4Zc7xApvIpIeoQxoLixkdJt4DgqwJ6O5f0CTag9Ynxl1Dfd3hfpX5f+N
	DpCFAa02dzPjdrbvSjFfyBUi/pkhPsL/mw+g0TZc5kUhIyDyICoF31LRg0PnhLweL+J/WL
	DS/cQAO5gnysR8XyVbeLZn15Sg1RHLAjqawCpQ7sXhPEKKRoze8yYfB0e3OalKjjsHgeCe
	8Zxix4+yWIw4042+DUj+PdLipxh8cpoFnqNABakRzT68EyhqnE0eMs5bP0ey4vo4nqvWZx
	RK0GPhF6V1DydS7iapKkXIAWzrY+DmyF3TxdZrb60t9Vr/Nc0+nXTTBaPuxlDw==
Date: Thu, 17 Dec 2026 13:13:40 +0100
From: Herve Codina <herve.codina@bootlin.com>
To: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
Cc: RAGUENES Jean Noel <jean-noel.raguenes2@cs-soprasteria.com>, Liam
 Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, Jaroslav
 Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, Rob Herring
 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, linux-kernel@vger.kernel.org,
 linux-sound@vger.kernel.org, devicetree@vger.kernel.org
Subject: Re: [PATCH v1 1/4] ASoC: simple-amplifier: Extract reusable gain
 range helpers
Message-ID: <20261217131340.25bf8f87@bootlin.com>
In-Reply-To: <faaff9c45a0df6bb5c900b25ddc6f9d8824477f5.1797436020.git.chleroy@kernel.org>
References: <cover.1797436020.git.chleroy@kernel.org>
	<faaff9c45a0df6bb5c900b25ddc6f9d8824477f5.1797436020.git.chleroy@kernel.org>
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

On Wed, 16 Dec 2026 17:06:07 +0100
"Christophe Leroy (CS GROUP)" <chleroy@kernel.org> wrote:

> The gain range handling in simple-amplifier can also be used by
> audio-iio-aux.
> 
> Move the gain range structures, property parsing, control value
> mapping and TLV allocation into gain-ranges.h. Use snd_soc_gain_
> prefixes and rename gpio_val to io_val to make them independent
> of the underlying I/O interface.
> 
> Keep GPIO handling in simple-amplifier and preserve its existing
> behaviour and allocation lifetimes.
> 
> Signed-off-by: Christophe Leroy (CS GROUP) <chleroy@kernel.org>
> ---
>  MAINTAINERS                         |   1 +
>  sound/soc/codecs/gain-ranges.h      | 226 ++++++++++++++++++++++++++
>  sound/soc/codecs/simple-amplifier.c | 243 +---------------------------
>  3 files changed, 235 insertions(+), 235 deletions(-)
>  create mode 100644 sound/soc/codecs/gain-ranges.h
> 
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 222b7fc2c3aa..3bb9bbb293c8 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -26341,6 +26341,7 @@ M:	Herve Codina <herve.codina@bootlin.com>
>  L:	linux-sound@vger.kernel.org
>  S:	Maintained
>  F:	Documentation/devicetree/bindings/sound/gpio-audio-amp.yaml
> +F:	sound/soc/codecs/gain-ranges.h
>  F:	sound/soc/codecs/simple-amplifier.c
>  
>  SOUND - SOC LAYER / DYNAMIC AUDIO POWER MANAGEMENT (ASoC)
> diff --git a/sound/soc/codecs/gain-ranges.h b/sound/soc/codecs/gain-ranges.h
> new file mode 100644
> index 000000000000..c16909d59f55
> --- /dev/null
> +++ b/sound/soc/codecs/gain-ranges.h
> @@ -0,0 +1,226 @@
> +/* SPDX-License-Identifier: GPL-2.0-only */
> +/*
> + * Support for gpio amplifier
> + *   Copyright 2026 CS GROUP France
> + *   Author: Herve Codina <herve.codina@bootlin.com>
> + */
> +
> +#ifndef __SND_SOC_CODECS_GAIN_RANGES_H
> +#define __SND_SOC_CODECS_GAIN_RANGES_H
> +
> +#include <linux/bug.h>
> +#include <linux/errno.h>
> +#include <linux/math.h>
> +#include <linux/minmax.h>
> +#include <linux/of.h>
> +#include <linux/slab.h>
> +#include <linux/sort.h>
> +#include <linux/types.h>
> +#include <sound/tlv.h>
> +
> +struct snd_soc_gain_point {
> +	u32 io_val;
> +	int gain_db;
> +};
> +
> +struct snd_soc_gain_range {
> +	unsigned int nb_points;
> +	struct snd_soc_gain_point min;
> +	struct snd_soc_gain_point max;
> +};
> +
> +struct snd_soc_gain_ranges {
> +	unsigned int nb_ranges;
> +	struct snd_soc_gain_range *tab_ranges;
> +};
> +
> +static inline void snd_soc_gain_range_order(struct snd_soc_gain_range *range)
> +{
> +	if (range->min.gain_db > range->max.gain_db)
> +		swap(range->min, range->max);
> +}
> +
> +static inline int snd_soc_gain_range_cmp(const void *a, const void *b)
> +{
> +	const struct snd_soc_gain_range *ra = a, *rb = b;
> +
> +	/* Ranges a and b don't overlap. This has been already checked */
> +	return ra->min.gain_db - rb->max.gain_db;
> +}
> +
> +static inline int snd_soc_gain_check_new_range(const struct snd_soc_gain_range *new_range,
> +					       const struct snd_soc_gain_range *tab_ranges,
> +					       unsigned int nb_ranges)
> +{
> +	unsigned int i;
> +
> +	for (i = 0; i < nb_ranges; i++) {
> +		/* Check for range overlaps */
> +		if (new_range->min.gain_db >= tab_ranges[i].min.gain_db &&
> +		    new_range->min.gain_db <= tab_ranges[i].max.gain_db)
> +			return -EINVAL;
> +
> +		if (new_range->max.gain_db >= tab_ranges[i].min.gain_db &&
> +		    new_range->max.gain_db <= tab_ranges[i].max.gain_db)
> +			return -EINVAL;
> +
> +		if (new_range->min.gain_db <= tab_ranges[i].min.gain_db &&
> +		    new_range->max.gain_db >= tab_ranges[i].max.gain_db)
> +			return -EINVAL;
> +	}
> +	return 0;
> +}
> +
> +static inline int snd_soc_gain_ranges_parse(struct device *dev,
> +					    struct snd_soc_gain_ranges *ranges,
> +					    const char *ranges_property,
> +					    unsigned int max_io_val,
> +					    unsigned int *kctrl_max,
> +					    unsigned int *kctrl_val)
> +{
> +	struct device_node *np = dev->of_node;
> +	struct snd_soc_gain_point first_point;
> +	struct snd_soc_gain_range *range;
> +	unsigned int i;
> +	int ret;
> +	u32 u;
> +	s32 s;
> +
> +	ret = of_property_count_u32_elems(np, ranges_property);
> +	if (ret < 0)
> +		return ret;
> +
> +	/* The ranges array cannot be empty */
> +	if (ret == 0)
> +		return -EINVAL;
> +	/* One range is composed of two (I/O value, gain) points. */
> +	if (ret % 4)
> +		return -EINVAL;
> +
> +	ranges->nb_ranges = ret / 4;
> +	/* The worst case is one range per possible I/O value */
> +	if (ranges->nb_ranges > max_io_val + 1)
> +		return -EINVAL;
> +
> +	ranges->tab_ranges = devm_kzalloc_objs(dev, *ranges->tab_ranges,
> +					       ranges->nb_ranges);
> +	if (!ranges->tab_ranges)
> +		return -ENOMEM;
> +
> +	*kctrl_max = 0;
> +	for (i = 0; i < ranges->nb_ranges; i++) {
> +		range = &ranges->tab_ranges[i];
> +
> +		ret = of_property_read_u32_index(np, ranges_property, i * 4, &u);
> +		if (ret)
> +			return ret;
> +		if (u > max_io_val)
> +			return -EINVAL;
> +		range->min.io_val = u;
> +
> +		ret = of_property_read_s32_index(np, ranges_property, i * 4 + 1, &s);
> +		if (ret)
> +			return ret;
> +		range->min.gain_db = s;
> +
> +		ret = of_property_read_u32_index(np, ranges_property, i * 4 + 2, &u);
> +		if (ret)
> +			return ret;
> +		if (u > max_io_val)
> +			return -EINVAL;
> +		range->max.io_val = u;
> +
> +		ret = of_property_read_s32_index(np, ranges_property, i * 4 + 3, &s);
> +		if (ret)
> +			return ret;
> +		range->max.gain_db = s;
> +
> +		if (i == 0)
> +			first_point = range->min;
> +
> +		snd_soc_gain_range_order(range);
> +
> +		ret = snd_soc_gain_check_new_range(range, ranges->tab_ranges, i);
> +		if (ret)
> +			return ret;
> +
> +		range->nb_points = abs_diff(range->min.io_val, range->max.io_val) + 1;
> +		*kctrl_max += range->nb_points;
> +	}
> +	*kctrl_max -= 1;
> +
> +	sort(ranges->tab_ranges, ranges->nb_ranges, sizeof(*ranges->tab_ranges),
> +	     snd_soc_gain_range_cmp, NULL);
> +
> +	/* Keep the first point in the property as the initial gain. */
> +	*kctrl_val = 0;
> +	for (i = 0; i < ranges->nb_ranges; i++) {
> +		range = &ranges->tab_ranges[i];
> +
> +		if (range->min.io_val == first_point.io_val &&
> +		    range->min.gain_db == first_point.gain_db)
> +			break;
> +
> +		*kctrl_val += range->nb_points;
> +
> +		if (range->max.io_val == first_point.io_val &&
> +		    range->max.gain_db == first_point.gain_db) {
> +			(*kctrl_val)--;
> +			break;
> +		}
> +	}
> +
> +	return 0;
> +}
> +
> +static inline u32 snd_soc_gain_ranges_to_value(const struct snd_soc_gain_ranges *ranges,
> +					       unsigned int kctrl_val)
> +{
> +	unsigned int index = kctrl_val;
> +	unsigned int i;
> +
> +	for (i = 0; i < ranges->nb_ranges; i++) {
> +		const struct snd_soc_gain_range *range = &ranges->tab_ranges[i];
> +
> +		if (index < range->nb_points)
> +			return range->min.io_val <= range->max.io_val ?
> +			       range->min.io_val + index :
> +			       range->min.io_val - index;
> +		index -= range->nb_points;
> +	}
> +
> +	WARN(1, "kctrl_val %u out of ranges\n", kctrl_val);
> +	return ranges->tab_ranges[ranges->nb_ranges - 1].max.io_val;
> +}
> +
> +static inline unsigned int *
> +snd_soc_gain_ranges_alloc_tlv(const struct snd_soc_gain_ranges *ranges)
> +{
> +	unsigned int index = 0;
> +	unsigned int *tlv;
> +	unsigned int *t;
> +	unsigned int i;
> +
> +	tlv = kzalloc_objs(*tlv, 2 + ranges->nb_ranges * 6);
> +	if (!tlv)
> +		return NULL;
> +
> +	t = tlv;
> +	*t++ = SNDRV_CTL_TLVT_DB_RANGE;
> +	*t++ = ranges->nb_ranges * 6 * sizeof(*tlv);
> +	for (i = 0; i < ranges->nb_ranges; i++) {
> +		const struct snd_soc_gain_range *range = &ranges->tab_ranges[i];
> +
> +		*t++ = index;
> +		index += range->nb_points;
> +		*t++ = index - 1;
> +		*t++ = SNDRV_CTL_TLVT_DB_MINMAX;
> +		*t++ = 2 * sizeof(*tlv);
> +		*t++ = range->min.gain_db;
> +		*t++ = range->max.gain_db;
> +	}
> +
> +	return tlv;
> +}
> +
> +#endif /* __SND_SOC_CODECS_GAIN_RANGES_H */
> diff --git a/sound/soc/codecs/simple-amplifier.c b/sound/soc/codecs/simple-amplifier.c
> index 0df04c6cf386..f5969df728e8 100644
> --- a/sound/soc/codecs/simple-amplifier.c
> +++ b/sound/soc/codecs/simple-amplifier.c
> @@ -12,15 +12,14 @@
>  #include <linux/bitmap.h>
>  #include <linux/bits.h>
>  #include <linux/gpio/consumer.h>
> -#include <linux/math.h>
>  #include <linux/minmax.h>
>  #include <linux/module.h>
>  #include <linux/platform_device.h>
>  #include <linux/regulator/consumer.h>
>  #include <linux/slab.h>
>  #include <sound/soc.h>
> -#include <linux/sort.h>
> -#include <sound/tlv.h>
> +
> +#include "gain-ranges.h"
>  
>  struct simple_amp_single {
>  	struct gpio_desc *gpio;
> @@ -29,22 +28,6 @@ struct simple_amp_single {
>  	const char *control_name;
>  };
>  
> -struct simple_amp_point {
> -	u32 gpio_val;
> -	int gain_db;
> -};
> -
> -struct simple_amp_range {
> -	unsigned int nb_points;
> -	struct simple_amp_point min;
> -	struct simple_amp_point max;
> -};
> -
> -struct simple_amp_ranges {
> -	unsigned int nb_ranges;
> -	struct simple_amp_range *tab_ranges;
> -};
> -
>  struct simple_amp_labels {
>  	unsigned int nb_labels;
>  	const char **tab_labels;

Why not also moving simple_amp_labels to the common part and its
parser (simple_amp_parse_labels())?

This will allow to benefit of the support for label in
simple_amp_multi_add_kcontrol().

IHMO, simple_amp_multi_add_kcontrol() can be generic.

Best regards,
Hervé
