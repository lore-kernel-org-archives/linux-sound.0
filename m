Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796665871;
	b=CBwlY9fzyd9ZEFbOBtDbGuqqnPKw7Q4o7WTFAF8hGE2CuOfuIg96NqitDZEgL5pxOvGP
	 dzSIcQ9f/aImoViFRD6EX1RiMN1Nw4M7DOHYDNmOb7q58/DyJ72rq7oeAOxXUomWDc3g0
	 4A5oWj8N2fHIP6HObqXwnqyskJ6iRRNOz6JaYByZusWYQJl16FvwPYAr0t2w8fBzAgBnn
	 AnfZXE7kp1pQ7cXA2F8ktQE5l/eoYfu6cnNGe+Dehh+/4KtlrlYm0nqEEvCSvyQe/vdvv
	 6uo5f515JhbcDbL77LEJlUHkefA8Y1eshAb8Moj+EsIkjDKcNjizXDTFVpXudAX1oYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796665871;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=bEjNGcr8VUYeCSU0WiP2qafv798d4rUHrkDgRKtGvik=;
	b=eXqBINwSKgoXoJ6nv/12XLASF6LUQhA14LtqggFE0OgHgUMtqdy4xc0C7g0qwpg25UYd
	 etuk/L9sgCiceVzb2i1O3PQuW7EBt3DveuKFSoAWInY9YQVCBLLmyyS/dvBe0gKt+BQrM
	 WDRZcp/9tkDv5nXMSOiF48DNZolunuuMi2kUbI7ZLnGBWGlWbaQ+eFTJynmSDLsJZ+Fjq
	 cFla7Y2fSC5hV2u5lS2dZtvc9UhXPfyDY8hwDZDmt+YdvkV4xAsPoK1FwwXY+nK9WyrIK
	 E/LhgB8ogVWGra8XC2bnaW5HCrWTCwbtlQ8BkfjSiQegNaGiN8AueXltswz1rvM82Ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gv+lYR2K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FDA1606A31D
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 17:51:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gv+lYR2K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 19F5B1F00936;
	Mon,  7 Dec 2026 17:51:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796665871;
	bh=bEjNGcr8VUYeCSU0WiP2qafv798d4rUHrkDgRKtGvik=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=Gv+lYR2Kx1B4fyMZW1FAUuW3i09JeB/EISyBVM2Im2ZlOiakmW+UQhGu/EkM5Rfqt
	 6RvE4HZgtwE56pNuXFygeWVdMPrIkAeII8s1dSbN/NwEGhDLDb0dOz/2Q7jwjx2LqR
	 5O/bxPm0xkJaGEQEyxRdmZ1tql1z+It3fiGs+q+2oOZoaDaJmC8Vkoezw3n69zposf
	 2bW2o9VcZG36A6Vn9lILUCNWHq8uZ8QisqzZZp3CNCTpbkeNPQNiSW0lRjbPqhbECA
	 FOMrJKppSiXiD8zurNFDnjqXJmNERh0K8gV6n7Rio86HTDRSrBSetvRJfDlJpu8/Ry
	 J9EPSqgE17UBw==
Message-ID: <sashiko-outbox-254662@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/5] ALSA: core: Add snd_device_free_sync() helper
Reply-To: sashiko-reviews@lists.linux.dev
To: "Takashi Iwai" <tiwai@suse.de>, linux-sound@vger.kernel.org
In-Reply-To: <20261207163534.2395807-2-tiwai@suse.de>
References: <20261207163534.2395807-1-tiwai@suse.de>
 <20261207163534.2395807-2-tiwai@suse.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 17:51:10 +0000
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
- [High] ALSA: core: snd_device_free_sync() deadlocks in
  snd_card_disconnect()
- [High] ALSA: core: snd_device_free_sync() skips sync on non-PCM and
  has bad doc
--

commit 1378b11169b67532914e49aaf7b5c49e3f500dd2
Author: Takashi Iwai <tiwai@suse.de>

ALSA: core: Add snd_device_free_sync() helper

This commit adds snd_device_free_sync(), which disconnects a device,
waits for its open files via snd_card_file_sync(), and then frees it.

> diff --git a/sound/core/device.c b/sound/core/device.c
> index 5f2aa476d89b3..6f8525d406987 100644
> --- a/sound/core/device.c
> +++ b/sound/core/device.c
> @@ -142,6 +142,27 @@ void snd_device_free(struct snd_card *card, void *de=
vice_data)
>  }
>  EXPORT_SYMBOL(snd_device_free);
> =20
> +/**
> + * snd_device_free_sync - release the device from the card after synchro=
nization
> + * @card: the card instance
> + * @device_data: the data pointer to release
> + *
> + * This releases the device like snd_device_free(), but it explicitly ca=
lls
> + * snd_device_disconnect() and snd_card_file_sync() for the given device,
> + * so that all pending open files have been released beforehand.
> + *
> + * Note that, as snd_card_free_sync() is performed to the given @device_=
data,
> + * the synchronization works only when @device_data is the actual device=
, that
> + * is, the key used for @snd_device_register().
> +  */

[Severity: High]
Does snd_device_free_sync() actually synchronize open files for non-PCM
devices?

snd_card_file_sync() only waits for card->files_list entries whose
mfile->data matches device_data.  Currently only PCM and OSS PCM record
mreg->private_data via snd_lookup_minor_data_file() or
snd_lookup_oss_minor_data_file().

Other device classes (hwdep, rawmidi, compress, control) call
snd_card_file_add() with NULL data, and timers add no per-device
entries.  Calling snd_device_free_sync() on them returns immediately
and frees the device while fds remain open, leaving a use-after-free.

The kernel-doc also writes snd_card_free_sync() instead of
snd_card_file_sync(), and has an extra space before the closing */.
@snd_device_register() misuses parameter markup and names the wrong
API, as matching uses minor private_data from snd_register_device().

> +void snd_device_free_sync(struct snd_card *card, void *device_data)
> +{
> +	snd_device_disconnect(card, device_data);
> +	snd_card_file_sync(card, device_data);
> +	snd_device_free(card, device_data);
> +}
> +EXPORT_SYMBOL_GPL(snd_device_free_sync);

[Severity: High]
Can snd_device_free_sync() deadlock card teardown when called from a
plugin driver's remove callback during snd_card_disconnect()?

Plugin synth drivers like emu8000-synth bind to SNDRV_DEV_SEQUENCER.
snd_device_disconnect_all() walks card->devices in reverse type order,
disconnecting SNDRV_DEV_SEQUENCER before SNDRV_DEV_PCM,
SNDRV_DEV_RAWMIDI, and device_del(&card->card_dev).

CPU0                              CPU1
                                  open(plugin_pcm)
                                  read(card_pcm)  /* sleeps in PCM waitq */
snd_card_disconnect()
  snd_device_disconnect_all()
    snd_seq_device_dev_disconnect()
      device_del(&dev->dev)
        sdrv->remove()
          snd_device_free_sync()
            snd_card_file_sync()  <-- waits forever for plugin_pcm close
    /* SNDRV_DEV_PCM disconnect never reached to wake CPU1 */

Because snd_card_file_sync() sleeps uninterruptibly inside
snd_device_disconnect_all(), a task holding the plugin device open
while blocked in I/O on a lower-ordered device of the same card can
never wake to close the file, permanently deadlocking card teardown.

Even with a single open file, sleeping in snd_card_file_sync() during
snd_card_disconnect() breaks the non-blocking contract of
snd_card_free_when_closed().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207163534.2395=
807-1-tiwai@suse.de?part=3D1
