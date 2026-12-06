Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796590265;
	b=I24ESz7gGQ+wEE+9pezUQZ0FM9aykjCwxVvGmJ30FeP1c/UmejZXsSf6TTM1v4U6xHcx
	 +X+nyyRJu99jdfTsnFz82GGv2fi2sWBFwMl3Qt/OxDZWlVy/dLlIL2Qk0HkR1La3X817w
	 jx41Rq8ncAR0tT4W1DnATL4/z7OlD0R1dfoK8/yUY5oYwPu22hLNNeUL51a/sYjxikydm
	 0PfKfbBICEnFovgjQmjlnZNDiBzaMlOhF9dii4kEm5flsem3oYbxPlrPCuvPELnVLv/oX
	 vg73gqLA93vjZR5jgR+FAdIraNVuC8UH0FYRRI8mb/Ko0nzwoOE8Oy3CfWkf5biTg8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796590265;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=kj5mwgTywe0ocgZh9KLBH5GG/ymk+ZMX++yPHSmXxTo=;
	b=tF18wvx7r9RmyH1wd+AbhuzYtqHQRgofedyeYASnY0Dz+jsakfe7Q8t4hnV9I3ZDRxr+
	 SsdDV/l0MjUtGsKlzLx2ixoctfzbGNu+gvlNKxnZPO89vEK+X9g8y2SScb0WnbGDxon3S
	 sYZ4qTtam+m6/azZyEuN/AbC6Ke87FMvxZDn7bvN/XeXkhFk/R8qr92uft5hclLCpw/5E
	 3sE9LAjtKFtN3lPvvLHbuma/rBHAH3jMOwDHkBD15Rb3oHxF1gMrNOlk6zR5k6iRipB7p
	 1xkY4I/zAyh6VYHdiO+ACchH6TPEGgY69P0Ue3Ia5GDGa4CiC0u20nGs2YNl8dAlAtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WlIKRXXW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 517DE606A31F;
	Sun,  6 Dec 2026 20:51:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WlIKRXXW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F1E6D1F0093B;
	Sun,  6 Dec 2026 20:51:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796590265;
	bh=kj5mwgTywe0ocgZh9KLBH5GG/ymk+ZMX++yPHSmXxTo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WlIKRXXWtWaQwLX65p5K7MXnbBt+Yctk8i1NwIx2cRY17LzNAfzplCzkaeyYxUsOX
	 QswYM2ppHfeHsFXdsUy57i/nwEEgQmtAuWT5E1vvm9matL85OwdUk6iRNza8m6VowT
	 gTifPlNB34qQTYX5vNzV33xBvr5FZnczun+P+n+6w916SxVCotUg9LfTzTUOBp1JVj
	 REk+ddwPoejKT4A9mHINeDFQXC8xE3e4BflTCQataqSTnvd6tSBQg2MdSXurZ4y/9t
	 icsZR+NwvZGPy77vAyVMx030kt2kY85q/o981cDlKFRkEeIH+X3ZZY4ege2xMKa22Y
	 ZISieaXajZZEg==
Message-ID: <sashiko-outbox-252850@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/7] ASoC: codecs: madera: Add SLIMbus streams for the
 CS47L35
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fabricio Akio" <fabricioakio@gmail.com>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261206-madera-slimbus-v1-4-0ac48aaacaff@gmail.com>
References: <20261206-madera-slimbus-v1-0-0ac48aaacaff@gmail.com>
 <20261206-madera-slimbus-v1-4-0ac48aaacaff@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 20:51:04 +0000
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] ASoC: madera: use-after-free of slim_controller on unbind in
  madera-slimbus
- [Medium] ASoC: madera: madera_slim_hw_free() frees active stream
  without stopping it
--

commit c2d8360e1db0f7ec62aa8ef2ea6f3ac3e0bce788
Author: Fabricio Akio <fabricioakio@gmail.com>

ASoC: codecs: madera: Add SLIMbus streams for the CS47L35

This commit adds a snd-soc-madera-slimbus module that allocates and
manages SLIMbus streams for the CS47L35 SLIMbus DAIs, looking up the
SLIMbus device via the cirrus,slimbus-device phandle and configuring
channels through set_channel_map.

> diff --git a/sound/soc/codecs/madera-slimbus.c b/sound/soc/codecs/madera-=
slimbus.c
> new file mode 100644
> index 0000000000000..ad89bf720b129
> --- /dev/null
> +++ b/sound/soc/codecs/madera-slimbus.c
> @@ -0,0 +1,247 @@

[ ... ]

> +/* The caller drops the reference with put_device() */
> +static struct slim_device *madera_slim_get_device(struct madera_priv *pr=
iv)
> +{
> +	struct device_node *np;
> +	struct device *dev;
> +
> +	np =3D of_parse_phandle(priv->madera->dev->of_node,
> +			      "cirrus,slimbus-device", 0);
> +	if (!np)
> +		return ERR_PTR(-ENODEV);
> +
> +	dev =3D bus_find_device_by_of_node(&slimbus_bus, np);
> +	of_node_put(np);
> +	if (!dev)
> +		return ERR_PTR(-ENODEV);
> +
> +	return to_slim_device(dev);
> +}

[Severity: High]
Can unbinding the SLIMbus controller cause a use-after-free of
sdev->ctrl?

madera_slim_get_device() takes only a struct device reference on
&sdev->dev, with no slim_driver binding or device_link to tie the codec
lifetime to the SLIMbus device or controller.  madera_slim_hw_params()
then holds stream->dev and stream->runtime until madera_slim_hw_free().

If the controller driver (such as qcom_slim_ngd_ctrl) unbinds while a
stream is configured, slim_unregister_controller() unregisters sdev
without clearing sdev->ctrl and devres frees the embedded
slim_controller:

CPU0                              CPU1
madera_slim_hw_params()
  madera_slim_get_device()
  slim_stream_allocate()
                                  qcom_slim_ngd_ctrl_remove()
                                    slim_unregister_controller()
                                      device_unregister(&sdev->dev)
                                    devres_release_all()  /* frees ctrl */
madera_slim_trigger()
  slim_stream_enable()
    ctrl->enable_stream()  <-- use-after-free

The same missing lifetime link also leaves an open stream pinned to a
stale unregistered slim_device after Qualcomm ADSP SSR/PDR tears down QMI
and DMA state in qcom_slim_ngd_down().

[ ... ]

> +static int madera_slim_hw_free(struct snd_pcm_substream *substream,
> +			       struct snd_soc_dai *dai)
> +{
> +	struct madera_slim_stream *stream =3D madera_slim_get_stream(substream,=
 dai);
> +
> +	if (stream->runtime) {
> +		slim_stream_free(stream->runtime);
> +		stream->runtime =3D NULL;
> +	}
> +
> +	if (stream->dev) {
> +		put_device(&stream->dev->dev);
> +		stream->dev =3D NULL;
> +	}
> +
> +	return 0;
> +}

[Severity: Medium]
Does madera_slim_hw_free() leak stream->runtime->ports and leave SLIMbus
channels active if it runs while stream->enabled is true?

In DPCM error unwind paths such as dpcm_run_update_startup(), if
dpcm_be_dai_trigger() starts this BE and then fails on a later BE,
dpcm_be_dai_stop() calls __soc_pcm_hw_free() directly without triggering
STOP first.

Because slim_stream_free() frees only stream->name and stream, this leaks
stream->ports, leaves SLIMbus ports connected, and leaves stream->enabled
set to true.  Disabling and unpreparing the stream when stream->enabled
is true before calling slim_stream_free() would clean it up properly.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206-madera-sli=
mbus-v1-0-0ac48aaacaff@gmail.com?part=3D4
