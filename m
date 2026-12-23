Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798032541;
	b=mzh1w62HcgguLTi3fpLKRIGTP/I7OQ8pPKBAlKxuurwtFXqVcGAL/SvIS0IS2n+8xbxU
	 qUNVuxazRB8OdSgpbnMii2EjC55iRpryUoQXz6yi+KD/Jro4OGL3QRgr14YIDoqnBOcD1
	 ZdMmlwxSly9zjfx58s2oy06mg9K0OHRVZ3b8O28YmKfQwYnldjViOnpDiSurH5evDx1zI
	 8wh0jiCNnYtYQIgdkqUHVpWXqAR06cpQ0HJcnnpcHaUj5qjBJZlyx+ZjeaGQlk0raMECK
	 7vhq6bO9MZFlFdY4rmpUI5NRf33xf2PDM5ivQoVGZpHfJRyj2H8oFINQo1cweSxgaDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798032541;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=aXV1fgi2LjMzJliSa6xUJWtSCcoNbPLWTGR1F33lvyA=;
	b=hrU4dilofQsk3kKcHt9hQv1KhVXmE7otj7+Sjd8CWMV8+XGzCR/CcDB4HgBTVlFH+NEt
	 S/Hg7tLJCx+q3klDrFEo4DENxwj+nTF7GzrsgVALP63daAxDFRFGX6mvZ8IVof6GWEs4P
	 sPyCEu4ig5npRhUgcTnj7lQWOINh6EXc5O3CTgDjfkqtjyRF1TqyWCts+ts7CtKmlQF4p
	 zL0ynbvRPXDUUHQvYQ06CLiaIBVbqApaA5H0R5oF50nMDwTsiP4Hnaz/En09LYKc9Fsfl
	 XewaMcMd9U0PwoLV7IZlB11KGllLJlehMnGFa4+KrTZjVujmfSChFPy1fpicc/sR8gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l9gB05Qr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D3F9606A31A;
	Wed, 23 Dec 2026 13:29:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l9gB05Qr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E039B1F000D9;
	Wed, 23 Dec 2026 13:29:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798032541;
	bh=aXV1fgi2LjMzJliSa6xUJWtSCcoNbPLWTGR1F33lvyA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=l9gB05QrMCxU0hb8lgnGi5tiZp7HuLN3xpraOAvmPas97oqKHHtMcwZMz+pTdlgIM
	 ZpzjIvvSDHs4byyKN2i81r4Pkf6CF3z1tCjtVU+9CeAKrcDBfWVJm8hYYyS9OrMKR7
	 6JlvCFZGStD929yag5LcgTv/AnYo7g6hhGof793mNfPnfNM/wyrU0vftHJwCY8K7zc
	 EwFC43aIvVR9pwJFgB34zG6UJnYuY4VH14bEhhk47TL/H524qKf9u5W2+4flyE+1xR
	 lC66w2k/e0nioUMtmWUvNtuy8YW/XTiaJBrKPgFKtQ1U+EviZPJZo6r93zMm2mgH3K
	 Oo/VNpn3/FiMg==
Message-ID: <sashiko-outbox-286224@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ALSA: usb-audio: shut down chip on unbind of unused
 interface
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wencong Xu" <xuwencong2003@foxmail.com>
Cc: linux-sound@vger.kernel.org, linux-usb@vger.kernel.org
In-Reply-To: <tencent_B121139B701C70C59A9D1282D15EF51E6B06@qq.com>
References: <tencent_B121139B701C70C59A9D1282D15EF51E6B06@qq.com>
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
Date: Wed, 23 Dec 2026 13:29:00 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] ALSA: usb-audio: PM callbacks run on disconnected chip after
  unused unbind
- [High] ALSA: usb-audio: usb_audio_disconnect_unused() skips offload
  disconnect_cb
- [Medium] ALSA: usb-audio: race on subs->data_endpoint in
  prepare_qmi_response()
- [Medium] ALSA: usb-audio: runtime PM leak in snd_usb_autosuspend() on
  unused unbind
- [Low] ALSA: usb-audio: unused card parameter in
  __usb_audio_disconnect()
--

commit b55335482f3acf882e3e0b455f7013c897fb812d
Author: Wencong Xu <xuwencong2003@foxmail.com>

ALSA: usb-audio: shut down chip on unbind of unused interface

This commit extracts usb_audio_shutdown_chip() and invokes it under
register_mutex when usb_audio_disconnect() is called on a
USB_AUDIO_IFACE_UNUSED interface, shutting down the associated
snd_usb_audio instance without decrementing chip->num_interfaces.

Link: https://lore.kernel.org/all/tencent_751F019FAC9D28B51911574FB1D632210=
B0A@qq.com/

> diff --git a/sound/usb/card.c b/sound/usb/card.c
> index 3e12ef1531b6c..127a5f1ff7f78 100644
> --- a/sound/usb/card.c
> +++ b/sound/usb/card.c
> @@ -1138,6 +1138,18 @@ static int usb_audio_probe(struct usb_interface *i=
ntf,
>   * we need to take care of counter, since disconnection can be called al=
so
>   * many times as well as usb_audio_probe().
>   */
> +static void usb_audio_shutdown_chip(struct snd_usb_audio *chip)
> +{
> +	if (atomic_inc_return(&chip->shutdown) =3D=3D 1) {
> +		/* wait until all pending tasks done;
> +		 * they are protected by snd_usb_lock_shutdown()
> +		 */
> +		snd_refcount_sync(&chip->usage_count);
> +		snd_card_disconnect(chip->card);
> +		usb_audio_disconnect_components(chip);
> +	}
> +}

[Severity: Medium]
Does setting chip->shutdown here leak runtime PM references on the primary
interfaces when an ALSA caller is in flight?

When an active caller such as SNDRV_PCM_IOCTL_HW_FREE holds
snd_usb_lock_shutdown() -> snd_usb_autoresume(), chip->active is elevated
and usb_autopm_get_interface() has been called on each primary interface.
Once usb_audio_disconnect_unused() sets chip->shutdown to 1 and waits in
snd_refcount_sync(), the caller unwinds through snd_usb_autosuspend(),
which returns early on atomic_read(&chip->shutdown) without calling
usb_autopm_put_interface().

Because the primary interface stays bound with runtime PM enabled, the
leaked usage_count causes autosuspend_check() to return -EBUSY and blocks
USB runtime autosuspend until the primary interface disconnects.

> +
>  static bool __usb_audio_disconnect(struct usb_interface *intf,
>  				   struct snd_usb_audio *chip,
>  				   struct snd_card *card)

[Severity: Low]
Is the card parameter still needed in __usb_audio_disconnect()?  Now that
usb_audio_shutdown_chip() uses chip->card directly, card is unused and
triggers -Wunused-parameter under W=3D2 builds.

[ ... ]

> +static void usb_audio_disconnect_unused(struct usb_interface *intf)
> +{
> +	struct usb_device *dev =3D interface_to_usbdev(intf);
> +	int i;
> +
> +	guard(mutex)(&register_mutex);
> +	for (i =3D 0; i < SNDRV_CARDS; i++) {
> +		struct snd_usb_audio *chip =3D usb_chip[i];
> +
> +		if (chip && chip->dev =3D=3D dev)
> +			usb_audio_shutdown_chip(chip);
> +	}
> +}

[Severity: High]
Can usb_audio_suspend() and usb_audio_resume() now run on an
already-disconnected chip?

usb_audio_disconnect_unused() runs usb_audio_disconnect_components() while
leaving the primary AudioControl interface bound.  Right after
driver->disconnect() returns, usb_unbind_interface() calls
usb_autosuspend_device(), invoking usb_audio_suspend() (and a later
autoresume or system resume invokes usb_audio_resume()), neither of which
checks atomic_read(&chip->shutdown).

On Focusrite FCP and Scarlett2 devices, snd_usb_mixer_disconnect() calls
private_free(), which frees mixer->private_data and sets it to NULL, so
fcp_private_suspend() -> fcp_cleanup_urb() or scarlett2_private_suspend()
immediately hits a NULL pointer dereference.  On resume,
snd_usb_mixer_resume() also resubmits mixer->urb via
snd_usb_mixer_activate(), and snd_usb_mixer_free() later skips killing it
because mixer->disconnected is already true, causing a slab use-after-free.
snd_usb_midi_v2_resume_all() similarly ignores umidi->disconnected and
calls set_altset() -> usb_set_interface() on the unbound MIDI 2.0
interface.

Checking atomic_read(&chip->shutdown) at the start of usb_audio_suspend()
and usb_audio_resume() would prevent PM callbacks from running after
shutdown.

[Severity: High]
Should usb_audio_disconnect_unused() call platform_ops->disconnect_cb(chip)
before usb_audio_shutdown_chip(chip), matching __usb_audio_disconnect()?

With Qualcomm USB audio offload (CONFIG_SND_USB_AUDIO_QMI), active
offloaded streams do not hold chip->usage_count, so setting chip->shutdown
before notifying offload breaks teardown.  Right after disconnect returns,
usb_unbind_interface() calls usb_set_interface(udev, iface, 0), which
triggers xhci_sideband_notify_ep_ring_free() -> uaudio_sideband_notifier()
-> uaudio_send_disconnect_ind().

When the ADSP replies with a stream-disable request,
handle_uaudio_stream_req() sees atomic_read(&chip->shutdown) and aborts
with -ENODEV, skipping sideband endpoint teardown, IOMMU unmapping, and
kref_put().  uaudio_send_disconnect_ind() then stalls until
DEV_RELEASE_WAIT_TIMEOUT and returns to xHCI, which frees the transfer ring
DMA pages while they remain mapped in the ADSP IOMMU for active DMA.

[Severity: Medium]
Without calling platform_ops->disconnect_cb(chip) to serialize on
qdev_mutex, can snd_usb_stream_disconnect() race with
prepare_qmi_response() on subs->data_endpoint?

CPU0                                CPU1
----                                ----
                                    handle_uaudio_stream_req()
                                      mutex_lock(&qdev_mutex)
                                      enable_audio_stream()
                                        snd_usb_lock_shutdown()
                                        ...
                                        snd_usb_unlock_shutdown()
usb_audio_disconnect_unused()
  usb_audio_shutdown_chip()
    atomic_inc_return(&shutdown)
    snd_refcount_sync(&usage_count)
    snd_usb_stream_disconnect()
      subs->data_endpoint =3D NULL
                                      prepare_qmi_response()
                                        uaudio_endpoint_setup(...,
                                          subs->data_endpoint, ...)
                                          endpoint->pipe  <-- NULL deref

Because enable_audio_stream() releases snd_usb_lock_shutdown() before
prepare_qmi_response() runs, snd_refcount_sync() does not wait for
handle_uaudio_stream_req() to finish.  uaudio_endpoint_setup() then
dereferences a NULL endpoint pointer, and xhci_sideband_add_endpoint() can
also race against usb_unbind_interface() calling usb_set_interface().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/tencent_B121139B701=
C70C59A9D1282D15EF51E6B06@qq.com?part=3D1
