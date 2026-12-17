Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514029;
	b=v0mP3Ikqnn5gTBf20eJR6d+pwyV5HLyz+x3vdzQ78DR+5MwQgD6ziRNvA28fPvRFVoZl
	 F53Ad4LChtsjK/TQPhHVzQdgaloyXMGlzn4B+duxb1tmBs1G1HmcMgW31c4zHeA6fg6pe
	 fzJEnuYbrhvxz4ezR5oONdp6Ojm0B17gfWM1c5BjUhAvlkyOh0yaeLuGGgygSH23/QlXU
	 7FtaDfph/dPmU0cdRk8D34Rtv7e6umFnR6G0JE7UqmMi4LxzXzfopEDlriNz9nRP10ehb
	 dqNlfjvuMG+zYBQSab17Fy/CNh/7IGqnFQov1m3C9aAhSHgCeEAjdmQf9CpqBmK5N6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514029;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Date:From:To:
	 Cc:Subject:Message-ID:In-Reply-To:References:Organization:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=YHxJL8MOZlCQTXnNecDDj5EiYrzVcoeOyRpLH0qT4e4=;
	b=JrXInthqMBuJ+W3e/C1wTHq1i7Z1sIbIG159XvLwW1Z04E99Bhr2Qtwjm5cPzIG56xOf
	 79NIyrT3pRfzi7zuBeZBcHv2WARzwx/e8U+140Mk6+bOBpOQ085fJnbtFOFVaEw3l2sjm
	 1RzQgpjxcyHeSlH2hfylASCouCue5QWooGcOfg34I1aKTQgE/j7Zupy2YDNjIQMQc/FCq
	 TCCXPWFBtZYR8K94ceX/BDQHpWyAR5mVx0SICxARaIo88Ml00XlKYg8mZJ74RBaoqSSHq
	 b3MY+ChCscQZEnPzL26N6BvUFJf3LO/9jJ0ahyLdnM8YXBYktaoROJxkebiMqmot+OQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=d9qYUFUu;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0383606A329
	for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 13:27:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0383606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=d9qYUFUu
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id D915A4E419FA;
	Thu, 17 Dec 2026 13:27:06 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id ABAE9604ED;
	Thu, 17 Dec 2026 13:27:06 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 265E1103C110D;
	Thu, 17 Dec 2026 14:27:01 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797514025; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=YHxJL8MOZlCQTXnNecDDj5EiYrzVcoeOyRpLH0qT4e4=;
	b=d9qYUFUuryGK9o2bOVaBUWBKd9OhH5xGLHwJguOiULLVAhENYou/PfdUe/vR+vWlXgOmfA
	GF4fHuZwS2iLc2xa9Eu6uLEHLbhtgNOw8seGpVkV2mudeUjiN0tO/u6HXzCHBSNbZaul9D
	r8dIgGBC9qDSsxLKcRm85I+RkD9uFsYbXJ2PfkAaBnD+v7V/lEbJLLbWJvieA9vMPr1UdE
	A9e2mk8uuqR05HatsTR6SPubA+KEC4SspG0OmJZ8Sxzq0BFqqui0gRQ8iYtJbpFVVuTY9M
	EzFVOEHVYHNlL8+Mb/6StZpHPHtzB08pOcS7eZzrXihAQmLr7NKWlto+t8Sf5A==
Date: Thu, 17 Dec 2026 14:27:00 +0100
From: Herve Codina <herve.codina@bootlin.com>
To: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
Cc: RAGUENES Jean Noel <jean-noel.raguenes2@cs-soprasteria.com>, Liam
 Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, Jaroslav
 Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, Rob Herring
 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, linux-kernel@vger.kernel.org,
 linux-sound@vger.kernel.org, devicetree@vger.kernel.org
Subject: Re: [PATCH v1 4/4] ASoC: audio-iio-aux: Support gain-ranges
Message-ID: <20261217142700.654b6a47@bootlin.com>
In-Reply-To: <c766b1a7d76514a075efb4a95a8c15c802459703.1797436020.git.chleroy@kernel.org>
References: <cover.1797436020.git.chleroy@kernel.org>
	<c766b1a7d76514a075efb4a95a8c15c802459703.1797436020.git.chleroy@kernel.org>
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

On Wed, 16 Dec 2026 17:06:10 +0100
"Christophe Leroy (CS GROUP)" <chleroy@kernel.org> wrote:

> Allow the gain associated with IIO raw values to be described through
> the optional gain-ranges property.
> 
> Use the shared gain range helpers to parse the mapping and expose
> controls ordered by increasing gain with dB TLV information. Translate
> control indices to raw values on writes and map hardware readback to
> the first matching range in gain order.
> 
> Check range endpoints against each channel's raw limits and initialise
> all channels to the first raw value specified in the property. Reject
> channel inversion when gain ranges are present, as the mapping already
> defines the direction.
> 
> Preserve existing behaviour when gain-ranges is absent.
> 
> This work is based on similar work done on simple-amplifier, see
> commit 04a1fe8e6582 ("ASoC: dt-bindings: Add support for the GPIOs
> driven amplifier") and commit d25e00ecd5c5 ("ASoC: simple-amplifier:
> gpio-audio-amp: Add support for gain-ranges")
> 
> Signed-off-by: Christophe Leroy (CS GROUP) <chleroy@kernel.org>
> ---
>  sound/soc/codecs/audio-iio-aux.c | 139 ++++++++++++++++++++++++++++---
>  1 file changed, 127 insertions(+), 12 deletions(-)
> 
> diff --git a/sound/soc/codecs/audio-iio-aux.c b/sound/soc/codecs/audio-iio-aux.c
> index 82dbba56ec61..08339c44f52f 100644
> --- a/sound/soc/codecs/audio-iio-aux.c
> +++ b/sound/soc/codecs/audio-iio-aux.c
> @@ -8,6 +8,7 @@
>  
>  #include <linux/cleanup.h>
>  #include <linux/iio/consumer.h>
> +#include <linux/limits.h>
>  #include <linux/minmax.h>
>  #include <linux/platform_device.h>
>  #include <linux/slab.h>
> @@ -16,8 +17,17 @@
>  #include <sound/soc.h>
>  #include <sound/tlv.h>
>  
> +#include "gain-ranges.h"
> +
> +struct audio_iio_aux_ranges {
> +	struct snd_soc_gain_ranges table;
> +	unsigned int max;
> +	int initial_raw;
> +};
> +
>  struct audio_iio_aux_chan {
>  	struct iio_channel *iio_chan;
> +	const struct audio_iio_aux_ranges *gain_ranges;
>  	const char *name;
>  	int max;
>  	int min;
> @@ -26,6 +36,8 @@ struct audio_iio_aux_chan {
>  
>  struct audio_iio_aux {
>  	struct device *dev;
> +	struct audio_iio_aux_ranges gain_ranges;
> +	unsigned int *tlv;
>  	unsigned int num_chans;
>  	struct audio_iio_aux_chan chans[]  __counted_by(num_chans);
>  };
> @@ -37,8 +49,11 @@ static int audio_iio_aux_info_volsw(struct snd_kcontrol *kcontrol,
>  
>  	uinfo->count = 1;
>  	uinfo->value.integer.min = 0;
> -	uinfo->value.integer.max = chan->max - chan->min;
> -	uinfo->type = (uinfo->value.integer.max == 1) ?
> +	if (chan->gain_ranges)
> +		uinfo->value.integer.max = chan->gain_ranges->max;
> +	else
> +		uinfo->value.integer.max = chan->max - chan->min;
> +	uinfo->type = (!chan->gain_ranges && uinfo->value.integer.max == 1) ?
>  			SNDRV_CTL_ELEM_TYPE_BOOLEAN : SNDRV_CTL_ELEM_TYPE_INTEGER;
>  	return 0;
>  }
> @@ -57,6 +72,27 @@ static int audio_iio_aux_get_volsw(struct snd_kcontrol *kcontrol,
>  	if (ret < 0)
>  		return ret;
>  
> +	if (chan->gain_ranges) {
> +		const struct snd_soc_gain_ranges *ranges = &chan->gain_ranges->table;
> +		unsigned int index = 0;
> +		unsigned int i;
> +
> +		for (i = 0; i < ranges->nb_ranges; i++) {
> +			const struct snd_soc_gain_range *range = &ranges->tab_ranges[i];
> +
> +			if (val >= min(range->min.io_val, range->max.io_val) &&
> +			    val <= max(range->min.io_val, range->max.io_val)) {
> +				ucontrol->value.integer.value[0] = index +
> +					(range->min.io_val <= range->max.io_val ?
> +					 val - range->min.io_val :
> +					 range->min.io_val - val);
> +				return 0;
> +			}
> +			index += range->nb_points;
> +		}
> +		return -ERANGE;
> +	}
> +

Not sure all of this is needed here.

Cache the last value set and just return it here. See simple-amplifier.

If a cached value cannot be used, create a new function to avoid the loop.

You already introduced snd_soc_gain_ranges_to_value() returning a value based
on the range and an index.

Introduce also snd_soc_gain_ranges_to_index() which returns an index based on
the range and a value.

>  	ucontrol->value.integer.value[0] = val - min;
>  	if (invert_range)
>  		ucontrol->value.integer.value[0] = max - ucontrol->value.integer.value[0];
> @@ -75,15 +111,25 @@ static int audio_iio_aux_put_volsw(struct snd_kcontrol *kcontrol,
>  	int ret;
>  	int tmp;
>  
> -	val = ucontrol->value.integer.value[0];
> -	if (val < 0)
> -		return -EINVAL;
> -	if (val > max - min)
> -		return -EINVAL;
> +	if (chan->gain_ranges) {
> +		const struct audio_iio_aux_ranges *ranges = chan->gain_ranges;
> +		long index = ucontrol->value.integer.value[0];
>  
> -	val = val + min;
> -	if (invert_range)
> -		val = max - val;
> +		if (index < 0 || index > ranges->max)
> +			return -EINVAL;
> +
> +		val = snd_soc_gain_ranges_to_value(&ranges->table, index);
> +	} else {
> +		val = ucontrol->value.integer.value[0];
> +		if (val < 0)
> +			return -EINVAL;
> +		if (val > max - min)
> +			return -EINVAL;
> +
> +		val = val + min;
> +		if (invert_range)
> +			val = max - val;
> +	}
>  
>  	ret = iio_read_channel_raw(chan->iio_chan, &tmp);
>  	if (ret < 0)
> @@ -100,7 +146,8 @@ static int audio_iio_aux_put_volsw(struct snd_kcontrol *kcontrol,
>  }
>  
>  static int audio_iio_aux_add_controls(struct snd_soc_component *component,
> -				      struct audio_iio_aux_chan *chan)
> +				      struct audio_iio_aux_chan *chan,
> +				      const unsigned int *tlv)
>  {
>  	struct snd_kcontrol_new control = {
>  		.iface = SNDRV_CTL_ELEM_IFACE_MIXER,
> @@ -111,6 +158,12 @@ static int audio_iio_aux_add_controls(struct snd_soc_component *component,
>  		.private_value = (unsigned long)chan,
>  	};
>  
> +	if (chan->gain_ranges) {
> +		control.access = SNDRV_CTL_ELEM_ACCESS_TLV_READ |
> +				 SNDRV_CTL_ELEM_ACCESS_READWRITE;
> +		control.tlv.p = tlv;

IHMO, we could just set .info(), .get() and .set() function specific to
gain_ranges (pretty similar to simple-amplifier) to avoid extra complexity
in existing audio_iio_aux_{info,get,set}_volsw().

Existing functions don't need to handle both raw values and gain ranges
conversions.

> +	}
> +
>  	return snd_soc_add_component_controls(component, &control, 1);
>  }
>  
> @@ -170,6 +223,14 @@ static int audio_iio_aux_component_probe(struct snd_soc_component *component)
>  	int ret;
>  	int i;
>  
> +	unsigned int *tlv __free(kfree) = NULL;
> +
> +	if (iio_aux->gain_ranges.table.nb_ranges) {
> +		tlv = snd_soc_gain_ranges_alloc_tlv(&iio_aux->gain_ranges.table);
> +		if (!tlv)
> +			return -ENOMEM;
> +	}
> +
>  	for (i = 0; i < iio_aux->num_chans; i++) {
>  		chan = iio_aux->chans + i;
>  
> @@ -196,15 +257,33 @@ static int audio_iio_aux_component_probe(struct snd_soc_component *component)
>  			swap(chan->min, chan->max);
>  		}
>  
> +		if (chan->gain_ranges) {
> +			unsigned int j;
> +
> +			for (j = 0; j < chan->gain_ranges->table.nb_ranges; j++) {
> +				const struct snd_soc_gain_range *range =
> +					&chan->gain_ranges->table.tab_ranges[j];
> +
> +				if (range->min.io_val < chan->min ||
> +				    range->min.io_val > chan->max ||
> +				    range->max.io_val < chan->min ||
> +				    range->max.io_val > chan->max)
> +					return dev_err_probe(component->dev, -EINVAL,
> +							     "chan[%d] %s: gain range outside raw limits\n",
> +							     i, chan->name);

This check should be already done when the gain ranges table is parsed.

> +			}
> +		}
> +
>  		/* Set initial value */
>  		ret = iio_write_channel_raw(chan->iio_chan,
> +					    chan->gain_ranges ? chan->gain_ranges->initial_raw :
>  					    chan->is_invert_range ? chan->max : chan->min);

I would avoid multiple '?' operators.

>  		if (ret)
>  			return dev_err_probe(component->dev, ret,
>  					     "chan[%d] %s: Cannot set initial value\n",
>  					     i, chan->name);
>  
> -		ret = audio_iio_aux_add_controls(component, chan);
> +		ret = audio_iio_aux_add_controls(component, chan, tlv);
>  		if (ret)
>  			return ret;
>  
> @@ -217,13 +296,36 @@ static int audio_iio_aux_component_probe(struct snd_soc_component *component)
>  			str_on_off(chan->is_invert_range));
>  	}
>  
> +	iio_aux->tlv = no_free_ptr(tlv);
>  	return 0;
>  }
>  
> +static void audio_iio_aux_component_remove(struct snd_soc_component *component)
> +{
> +	struct audio_iio_aux *iio_aux = snd_soc_component_get_drvdata(component);
> +
> +	kfree(iio_aux->tlv);
> +}
> +
>  static const struct snd_soc_component_driver audio_iio_aux_component_driver = {
>  	.probe = audio_iio_aux_component_probe,
> +	.remove = audio_iio_aux_component_remove,
>  };
>  
> +static int audio_iio_aux_parse_gain_ranges(struct device *dev,
> +					   struct audio_iio_aux_ranges *ranges)
> +{
> +	unsigned int initial;
> +	int ret;
> +
> +	ret = snd_soc_gain_ranges_parse(dev, &ranges->table, "gain-ranges",
> +					INT_MIN, INT_MAX, &ranges->max, &initial);

INT_MIN and INT_MAX should be replace by the IIO channel min and max value.

And gain-ranges should be per IIO channel.

> +	if (ret)
> +		return ret;
> +	ranges->initial_raw = snd_soc_gain_ranges_to_value(&ranges->table, initial);
> +	return 0;
> +}
> +
>  static int audio_iio_aux_probe(struct platform_device *pdev)
>  {
>  	struct audio_iio_aux_chan *iio_aux_chan;
> @@ -274,10 +376,23 @@ static int audio_iio_aux_probe(struct platform_device *pdev)
>  			return dev_err_probe(dev, ret, "failed to read snd-control-invert-range\n");
>  	}
>  
> +	if (device_property_present(dev, "gain-ranges")) {
> +		ret = audio_iio_aux_parse_gain_ranges(dev, &iio_aux->gain_ranges);
> +		if (ret)
> +			return dev_err_probe(dev, ret, "failed to parse gain-ranges\n");
> +	}
> +
>  	for (i = 0; i < iio_aux->num_chans; i++) {
>  		iio_aux_chan = iio_aux->chans + i;
>  		iio_aux_chan->name = names[i];
>  		iio_aux_chan->is_invert_range = invert_ranges[i];
> +		if (iio_aux->gain_ranges.table.nb_ranges) {
> +			if (iio_aux_chan->is_invert_range)
> +				return dev_err_probe(dev, -EINVAL,
> +						     "chan[%d] %s: gain-ranges conflicts with inversion\n",
> +						     i, iio_aux_chan->name);

This could probably be also expressed at DT binding as well.

> +			iio_aux_chan->gain_ranges = &iio_aux->gain_ranges;
> +		}
>  
>  		iio_aux_chan->iio_chan = devm_iio_channel_get(dev, iio_aux_chan->name);
>  		if (IS_ERR(iio_aux_chan->iio_chan))

Best regards,
Hervé
