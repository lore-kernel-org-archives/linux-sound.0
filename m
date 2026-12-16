Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420959;
	b=C5ZJXgO9RiuUhGVrj0vpGIZPrXYl1NlBAqX+HpA77b7kmOh39AsN7AEq5VQmtM2IfuAv
	 riQt9wtMTlnHegPwKU/rdZoPP5jZmEjAaJhXKYJ+Ui7obk7rnKfa9LGhEsQgn2sBNNRUM
	 HJvHnsb9dd4OnC40rXuGhzyRdm90iSdjQXQUA9bmD8lQtH9h3RjE5c6mUH8tmiunvaUhj
	 PD0pua6VyvM2xriYOpPCeaW66qpadVumYa+JlO+up4w0fkB0RRj4/F/+rzcTme2kpO4Eu
	 IEaXqQsY54I4yDif457YqPa6ZY3BwEXthRcYmaBxK35Bto2lcP11/G9qcrf2yxK2y/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420959;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/Or0ah64Jf0WG46bMtyAfCjh8/2bnnMPPG1VXUgYOOI=;
	b=3ksxtDAP9aazvakzM8WvcVfoXqDDgkQW4Pu98CbRXwVZnW78BCJZU5qVRVUAY+pJQ29c
	 UB8uoGgsHtsA8YTTXdvCUUQ9UtGd0l1C0EaSZsx2+HGSvGzshR+58iCUIRbTMWfiE+jqx
	 pFM/iVez4sdThJgNZytYxjplIM0veQIyAd8OTc6/B4T1DXjkGiFJLLuMJB9GE60TD+60s
	 /qE3wUTzODudao3eEv2Ta8CH0uRNQOmZ1495OyohRdSsslQuE0KGarS4+0g6Og0n4KNo6
	 DgM+mMsuac/C4p6cbvUe75MGhgTL7zvnrV9Lw3tz47mauQhpV9ZOVSvLQvG73nkMQqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V8Bbv1IW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A534E606A321;
	Wed, 16 Dec 2026 11:35:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V8Bbv1IW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A61D1F00936;
	Wed, 16 Dec 2026 11:35:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797420959;
	bh=/Or0ah64Jf0WG46bMtyAfCjh8/2bnnMPPG1VXUgYOOI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=V8Bbv1IWfIDhzQ8T3R9Azi8YxVAESZQHmC+RNemJYeNldEa11PexEXrGp7J7E6kP7
	 NRF4XE9VJCnH25giQy4k+8uLEedbcnLeNwW084Nsy5PNwYj5Sb2CgiUSWnwlv98UMw
	 jfsJZkBYYx0Q1byBI6F4YECF+6sTRcv8ARkP17vGKPi3njREcnH1946dmk45JnKFua
	 rEThGT94pNkc3JXD5C3nSza8QvseK4q918YrdnT9E7Rn5zssawZvl7yHNlVz4J6MSM
	 5lvFQ+1YxKW3/e4uEPWTg/beKK97BlcvVOKfdNBqVFgvof0Uy0aivU3KH6YqmUav21
	 asmPdZ9m0lb1Q==
Message-ID: <sashiko-outbox-272906@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 4/7] ASoC: meson: add AUDIN driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Valerio Setti" <vsetti@baylibre.com>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, linux-amlogic@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261216-audin-v6-4-8589dad916ff@baylibre.com>
References: <20261216-audin-v6-0-8589dad916ff@baylibre.com>
 <20261216-audin-v6-4-8589dad916ff@baylibre.com>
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
Date: Wed, 16 Dec 2026 11:35:58 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] ASoC: meson: wrong hrtimer delay on PAUSE_RELEASE in
  audin_fifo_dai_trigger()
- [Medium] ASoC: meson: audin_remove() clears static widget priv before
  component unbind
- [Medium] ASoC: meson: missing I2S/LEFT_J LRCLK polarity adjustment in
  audin formatter
--

commit eb9aa8df3696d897cdd0e5be3c0155a683f6845f
Author: Valerio Setti <vsetti@baylibre.com>

ASoC: meson: add AUDIN driver

This commit adds the Amlogic Meson GX AUDIN audio input driver,
implementing I2S capture formatting and three FIFO DAIs with hrtimer-based
period polling.

> diff --git a/sound/soc/meson/audin-fifo.c b/sound/soc/meson/audin-fifo.c
> new file mode 100644
> index 0000000000000..52c3794c8b7b7
> --- /dev/null
> +++ b/sound/soc/meson/audin-fifo.c

[ ... ]

> +static int audin_fifo_dai_trigger(struct snd_pcm_substream *substream, i=
nt cmd,
> +				  struct snd_soc_dai *dai)
> +{
> +	struct audin_fifo_dai_data *data =3D snd_soc_dai_dma_data_get_capture(d=
ai);
> +	struct snd_soc_component *component =3D dai->component;
> +	int ret;
> +
> +	switch (cmd) {
> +	case SNDRV_PCM_TRIGGER_START:
> +	case SNDRV_PCM_TRIGGER_RESUME:
> +	case SNDRV_PCM_TRIGGER_PAUSE_RELEASE:
> +		/*
> +		 * Trigger runs in atomic context: use regmap directly since
> +		 * snd_soc_component_update_bits() takes the component io_mutex.
> +		 */
> +		ret =3D regmap_update_bits(component->regmap,
> +					 dai->driver->base + AUDIN_FIFO_CTRL,
> +					 AUDIN_FIFO_CTRL_EN, AUDIN_FIFO_CTRL_EN);
> +		if (ret < 0)
> +			return snd_soc_ret(component->dev, ret,
> +					   "Failed to enable FIFO on trigger");
> +
> +		WRITE_ONCE(data->running, true);
> +		hrtimer_start(&data->polling_timer,
> +			      audin_fifo_bytes_to_ns(data, data->period_bytes),
> +			      HRTIMER_MODE_REL_SOFT);
> +		break;

[Severity: Medium]
Should PAUSE_RELEASE arm polling_timer for the remaining bytes to the next
period boundary rather than a full data->period_bytes?

audin_fifo_pcm_hw advertises SNDRV_PCM_INFO_PAUSE with periods_min =3D 2,
and data->last_pos only advances in audin_fifo_timer_cb().  If userspace
pauses when AUDIN_FIFO_PTR is already near data->last_pos + period_bytes,
sleeping a full period on unpause lets the pointer wrap past last_pos.

audin_fifo_timer_cb() then computes delta < data->period_bytes, skips
snd_pcm_period_elapsed_under_stream_lock(), and silently overwrites a full
buffer of captured audio without reporting an XRUN.

[ ... ]

> diff --git a/sound/soc/meson/audin-formatter-i2s.c b/sound/soc/meson/audi=
n-formatter-i2s.c
> new file mode 100644
> index 0000000000000..8bbb5cdb52dc8
> --- /dev/null
> +++ b/sound/soc/meson/audin-formatter-i2s.c

[ ... ]

> +	switch (ts->iface->fmt & SND_SOC_DAIFMT_INV_MASK) {
> +	case SND_SOC_DAIFMT_IB_NF:
> +		val =3D AUDIN_I2SIN_CTRL_I2SIN_BCLK_INV;
> +		break;
> +	case SND_SOC_DAIFMT_NB_IF:
> +		val =3D AUDIN_I2SIN_CTRL_I2SIN_LRCLK_INV;
> +		break;
> +	case SND_SOC_DAIFMT_IB_IF:
> +		val =3D AUDIN_I2SIN_CTRL_I2SIN_BCLK_INV | AUDIN_I2SIN_CTRL_I2SIN_LRCLK=
_INV;
> +		break;
> +	case SND_SOC_DAIFMT_NB_NF:
> +		val =3D 0;
> +		break;
> +	default:
> +		return -EINVAL;
> +	}
> +
> +	ret =3D regmap_update_bits(map, AUDIN_I2SIN_CTRL,
> +				 AUDIN_I2SIN_CTRL_I2SIN_LRCLK_INV |
> +				 AUDIN_I2SIN_CTRL_I2SIN_BCLK_INV, val);
> +	if (ret)
> +		return ret;
> +
> +	switch (ts->iface->fmt & SND_SOC_DAIFMT_FORMAT_MASK) {
> +	case SND_SOC_DAIFMT_I2S:
> +		val =3D 1;
> +		break;
> +	case SND_SOC_DAIFMT_LEFT_J:
> +		val =3D 0;
> +		break;
> +	default:
> +		return -EINVAL;
> +	}

[Severity: Medium]
Does AUDIN_I2SIN_CTRL_I2SIN_LRCLK_INV need to account for the opposite
normal LRCLK polarities of SND_SOC_DAIFMT_I2S and SND_SOC_DAIFMT_LEFT_J?

In ASoC, normal LRCLK starts the left channel on the falling edge for I2S
and on the rising edge for LEFT_J.  aiu_encoder_i2s_set_fmt(), which drives
the AIU clocks selected here, XORs AIU_CLK_CTRL_LRCLK_INVERT for I2S
relative to LEFT_J (as axg_tdm_lrclk_invert() also does).

Because audin_formatter_i2s_prepare() sets I2SIN_LRCLK_INV solely from
SND_SOC_DAIFMT_INV_MASK, I2S | NB_IF and LEFT_J | NB_NF program opposite
inversion bits despite having the same LRCLK polarity on the bus, swapping
left and right channels on captured audio.

[ ... ]

> diff --git a/sound/soc/meson/audin.c b/sound/soc/meson/audin.c
> new file mode 100644
> index 0000000000000..058e256883cca
> --- /dev/null
> +++ b/sound/soc/meson/audin.c

[ ... ]

> +	ret =3D gx_formatter_create(dev, &audin_dapm_widgets[AUDIN_WIDGET_I2S_F=
ORMATTER],
> +				  &audin_formatter_i2s_drv, regmap);
> +	if (ret)
> +		return dev_err_probe(dev, ret, "Failed to allocate formatter\n");
> +
> +	ret =3D devm_snd_soc_register_component(dev, &audin_component,
> +					      audin_dai_drv, ARRAY_SIZE(audin_dai_drv));
> +	if (ret) {
> +		gx_formatter_free(&audin_dapm_widgets[AUDIN_WIDGET_I2S_FORMATTER]);
> +		return dev_err_probe(dev, ret, "Failed to register component\n");
> +	}
> +
> +	return 0;
> +}
> +
> +static void audin_remove(struct platform_device *pdev)
> +{
> +	gx_formatter_free(&audin_dapm_widgets[AUDIN_WIDGET_I2S_FORMATTER]);
> +}

[Severity: Medium]
Can audin_remove() cause a NULL pointer dereference in gx_formatter_event()
by clearing audin_dapm_widgets[AUDIN_WIDGET_I2S_FORMATTER].priv before the
devm-registered ASoC component is unregistered?

On driver unbind, __device_release_driver() runs audin_remove() before
device_unbind_cleanup() triggers devm_component_release():

CPU0                                CPU1
__device_release_driver()
  audin_remove()
    gx_formatter_free()
      w->priv =3D NULL
                                    snd_soc_bind_card()
                                      snd_soc_dapm_new_controls()
                                        /* copies w with priv =3D NULL */
                                      gx_formatter_event()
                                        formatter =3D drvdata; /* NULL */
                                        formatter->drv  <-- NULL deref
  device_unbind_cleanup()
    devm_component_release()

Because audin_probe() never sets drvdata, gx_formatter_event() falls back
to NULL when w->priv is NULL and crashes in gx_formatter_power_up().
Mutating the static audin_dapm_widgets[] template also corrupts priv if
more than one AUDIN device is probed.

Storing the formatter in platform_set_drvdata() (as gx_formatter_probe()
does) avoids both the teardown race and mutating the static widget array.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-audin-v6-0=
-8589dad916ff@baylibre.com?part=3D4
