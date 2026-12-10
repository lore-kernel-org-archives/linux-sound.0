Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796922097;
	b=PKfEUAEmeqKZgnUuc9qP7yKWZe3X4+COPv0V9TwCjpfxYuz5v2EJapBWcRbKq2zs22qX
	 ukH/qYB6yVbwAS5GBmeAw0nmXgQ/F33ROEgGxLfKOSJGphtZjsifpmos5TEZv4mFxZtxJ
	 2JGd1lhrssGDC6F4alv9GTyMM89je7aLP4gN1fxe5AZ9+JRTll8xocmQzMOhndFN9LFhQ
	 DsJTJPsZYSQ0q9HqE6Y9/GKm3vAjBMkNKQAH77f+nlrzg9+WvG9mCFkRP3ldt9WUYIrc0
	 Je8I1AbH3gYLy9YQ3E8uY+CvQVV2P5YwcvMjhqVIt1AQraqBSC/NKrVX59Te13njIHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796922097;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=lfUhLF1oU87QzQ+e0hlx0dKLbfEDVq9OgokgFP1OVKY=;
	b=pvAct1SXTQkXwJkGnY6iwu5dkoW8OUo4ed2lU25dh7iGbYnb78WJ+OHfamUoMGXKMjS6
	 D90OXLIvnue2+6etyCrMYCIH/V1jVV0UJD4PRWPA0NUGLnZRHNShWxHxlyhNTq4E4nzcn
	 8NVyjFBE2RMDtxCLAkivZx9SDB1kGy5gtzN38vxFhtLmXBJwaCZiqpz6b4FdrftXcpvJh
	 WGRdDiqP/m4rakQzovAK/9yQLGfRgN5O178/BHWNO3AJrON7hzaQgimq1++4BRo0gfqXc
	 oCDEUzJvCw8DXu8iaWWbLQeXBUss80N524DjH4RSfWvrepiM/v6FElU7lscJxpwuGrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZoThQdNM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A5C9606A33E;
	Thu, 10 Dec 2026 17:01:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZoThQdNM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 545F11F0092B;
	Thu, 10 Dec 2026 17:01:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796922096;
	bh=lfUhLF1oU87QzQ+e0hlx0dKLbfEDVq9OgokgFP1OVKY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZoThQdNM1Z0meiF/OQ8vUqTuwjcIvAliBBtXRqnZ4QIFlbhJqZ80vblXMjjACl9hu
	 urKyulhC5wXmNFrY7WHlgGytOD2p5VH+MVTWJk4QkpCtmOx83wVdNJWbdZ9iNH19Pn
	 v2Ch673sXQUFSzvv1nI4R5USszoEo4aUkIT3BRCxyUZULKoVSd+Nf+4Xk22ezUWz8O
	 xM4TI64FwMQv79579nPNMgs0cE79KYN5etifKHfLbkRdlPYAHlJGdfn1UlOLvLhVA/
	 PgXuj2bSWpcFTlupDjSmQTcIrUexQzCutk5fmevT/92j9IcGG0Xd4MU0IvTwPn9wpU
	 bbL8+9nJDYP4g==
Message-ID: <sashiko-outbox-261698@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 4/7] ASoC: codecs: madera: Add SLIMbus streams for
 the CS47L35
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fabricio Akio" <fabricioakio@gmail.com>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, mfd@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261210-madera-slimbus-v2-4-dab7c9fbcab1@gmail.com>
References: <20261210-madera-slimbus-v2-0-dab7c9fbcab1@gmail.com>
 <20261210-madera-slimbus-v2-4-dab7c9fbcab1@gmail.com>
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
Date: Thu, 10 Dec 2026 17:01:35 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] ASoC: madera: crash in qcom_slim_ngd_xfer_msg() from
  madera_slim_remove()
- [Medium] ASoC: madera-slimbus: madera_slim_id only matches SLIMbus
  instance 0
--

commit de6614ed32bf1433af158d38be207b255fa07047
Author: Fabricio Akio <fabricioakio@gmail.com>

ASoC: codecs: madera: Add SLIMbus streams for the CS47L35

This commit adds a snd-soc-madera-slimbus module that binds to the
CS47L35 SLIMbus device, manages SLIMbus stream lifecycles in DAI
callbacks, and switches FLL1 to the SLIMbus clock while a stream is
enabled.

> diff --git a/sound/soc/codecs/madera-slimbus.c b/sound/soc/codecs/madera-=
slimbus.c
> new file mode 100644
> index 0000000000000..4743544dd4514
> --- /dev/null
> +++ b/sound/soc/codecs/madera-slimbus.c
> @@ -0,0 +1,429 @@

[ ... ]

> +static void madera_slim_remove(struct slim_device *sdev)
> +{
> +	struct madera_slim_stream *stream, *tmp;
> +
> +	guard(mutex)(&madera_slim_lock);
> +
> +	list_for_each_entry_safe(stream, tmp, &madera_slim_streams, node)
> +		if (stream->dev =3D=3D sdev)
> +			madera_slim_release(stream, &sdev->dev);
> +}

[Severity: High]
Can madera_slim_remove() crash the kernel when the SLIMbus controller
tears down during an active stream?

On qcom-ngd-ctrl, no runtime PM reference is held while a stream runs, so
autosuspend calls qcom_slim_ngd_exit_dma() and sets ctrl->tx_base to NULL
without resetting ctrl->tx_tail.  On ADSP SSR/PDR, qcom_slim_ngd_enable()
calls qcom_slim_qmi_exit() before slim_unregister_controller().

madera_slim_remove() calls madera_slim_release() -> madera_slim_stop(),
which sends transfers via slim_stream_disable() and
slim_stream_unprepare().  With ctrl->qmi.handle NULL,
qcom_slim_ngd_runtime_resume() returns 0 without reinitializing DMA.

qcom_slim_ngd_tx_msg_get() then computes a non-NULL offset from NULL
ctrl->tx_base, and *pbuf =3D 0 in qcom_slim_ngd_xfer_msg() triggers a
kernel oops.  Should madera_slim_remove() avoid issuing SLIMbus transfers
once the controller is tearing down?

> +
> +static const struct slim_device_id madera_slim_id[] =3D {
> +	{ 0x01fa, 0x6360, 0, 0 }, /* CS47L35 */
> +	{ }
> +};
> +MODULE_DEVICE_TABLE(slim, madera_slim_id);
> +
> +static struct slim_driver madera_slim_driver =3D {
> +	.driver =3D {
> +		.name =3D "madera-slimbus",
> +	},
> +	.probe =3D madera_slim_probe,
> +	.remove =3D madera_slim_remove,
> +	.id_table =3D madera_slim_id,
> +};

[Severity: Medium]
Will madera_slim_driver fail to bind if a Device Tree uses a non-zero
SLIMbus instance ID?

Commit "ASoC: dt-bindings: Add the SLIMbus device of the Cirrus Logic
CS47L35" constrains only the first reg cell (device index) to 0, leaving
the instance cell unconstrained.  slim_match() requires an exact match on
instance, and madera_slim_driver sets no of_match_table.

With a non-zero instance in reg, the driver will not bind and
madera_slim_hw_params() will return -ENODEV, breaking SLIMbus audio.  If
CS47L35 supports non-zero instances, madera_slim_driver should match them;
otherwise the binding should constrain the instance cell to 0.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-madera-sli=
mbus-v2-0-dab7c9fbcab1@gmail.com?part=3D4
