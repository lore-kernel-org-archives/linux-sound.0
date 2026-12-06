Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796580288;
	b=TB4tEfDAJB926nM9pBg3MfLgla609O0Rs0CDv+n9DlL3MTqT444f3y6XYm5rmia0H0dZ
	 1OdjK+Skg3WSCY8gbXqoLiGfmMcWJ7oB4zl1egTpjciT+3iUo597TvDL07u0bDppiX3N4
	 v8szCpPJrlv+7onDKOeBarXkPUv+G+UEyAQUDjQJCYnQIIuBuckQ+Diw1Ahj1NG1F9K/T
	 a0dQdxoXlal2JbiTBnJb5+n2qhpC0+/sZVYSaw37KbJH7ltACbhpfZURfWoS8Adr0lcFr
	 xGLcDpKBv8zUcGsYrwkR4ReTiVC5QlYLotkCrtNxcNnvG1bDw7M5vXzm6KPSEJ/Dt7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796580288;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=pCBkPN7AwSTHYi/OZW+aROHgk7Xp5NyUz2/FGfNRVW0=;
	b=dDCbiCP7cA/3O5nqN+YEAp8D3Gn88KFWMnRtLCIs4jPVkU1kasmnv5Jf7SlYhDRGQfD8
	 5ckgpCu0I0SzhYZja0A/I14YSegGNzq6C3Zh6fpMjWgyMbnwZYE/aey0leOpXLnVJI7ai
	 DGkys3jSbYIj+UzqtPrsvqWosw/Zza/irpWxoBJsR6yrYEJchwij+hkshgKQYC5SbATSV
	 z1B3VWN7l+8dkyWEmr11Cgk3oIedT3BFGWoB/l3/qz14CSCL3rNienGgvbAHRygRf0YzX
	 Hhp56DbOaE82rsO+Sj/GbY/WWQy6MCPoTTX2psz9NBxgYkLNi8TqAdEZyC63yvxAnDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fs4FZ8Cc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87DC2606A31F
	for <linux-sound@vger.kernel.org>; Sun,  6 Dec 2026 18:04:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fs4FZ8Cc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 152791F0092B;
	Sun,  6 Dec 2026 18:04:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796580288;
	bh=pCBkPN7AwSTHYi/OZW+aROHgk7Xp5NyUz2/FGfNRVW0=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=Fs4FZ8Ccals6ppgnC3vke1VLaA5ixURsX9gETMlghHOX8Z/7U3PXRUFok+gxr/SvB
	 Ot03DBaUUbAC0J1Xye7exBfPxAS7K/P3r9c6I8SsOJBu3xfGjJrIvlLItMYBJFTFox
	 LoVnqSEqCIBeFTgyJTmwssiG7rWNAcDMX/JvE3WIaykHZfcOlzMcMD7j2MghTkq1/x
	 rXHEBUfpnkd8TO3UPSibH67nwau+qk2gq89xHoge8cBiH6iAGED+VLOogx/639bPhz
	 Og8swoTHd55ftCNCO8zvF9XiPxpD/aZ83FnQU15uQ3Cxn0tXFzComZnLnABhjhfOnw
	 SwS8516MJKd4g==
Message-ID: <sashiko-outbox-252689@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 7/7] ALSA: pcm: oss: Fix locking in
 snd_pcm_oss_sync() around writing out
Reply-To: sashiko-reviews@lists.linux.dev
To: "Takashi Iwai" <tiwai@suse.de>, linux-sound@vger.kernel.org
In-Reply-To: <20261206173412.2111488-8-tiwai@suse.de>
References: <20261206173412.2111488-1-tiwai@suse.de>
 <20261206173412.2111488-8-tiwai@suse.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 18:04:47 +0000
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
- [High] ALSA: pcm: oss: unlocked writes in snd_pcm_oss_sync() bypass
  buffer gate
- [High] ALSA: pcm: oss: snd_pcm_oss_sync() returns early and skips
  capture sync
--

commit 17dccf437094461296869904c825f14fc6aab6f7
Author: Takashi Iwai <tiwai@suse.de>

ALSA: pcm: oss: Fix locking in snd_pcm_oss_sync() around writing out

This commit moves the snd_pcm_lib_write() and snd_pcm_lib_writev() calls
in snd_pcm_oss_sync() outside runtime->oss.params_lock to avoid potential
deadlocks while writing out pending data.

Link: https://lore.kernel.org/sashiko-outbox-252459@kernel.org

> diff --git a/sound/core/oss/pcm_oss.c b/sound/core/oss/pcm_oss.c
> index 0ee4c433872dd..0571c932b9051 100644
> --- a/sound/core/oss/pcm_oss.c
> +++ b/sound/core/oss/pcm_oss.c

[ ... ]

> @@ -1682,17 +1682,20 @@ static int snd_pcm_oss_sync(struct snd_pcm_oss_fi=
le *pcm_oss_file)
>  		 * Fill the remain portion of ALSA period with zeros.
>  		 */
>  		size =3D runtime->control->appl_ptr % runtime->period_size;
> -		if (size > 0) {
> +		if (size > 0)
>  			size =3D runtime->period_size - size;
> +unlock:
> +		mutex_unlock(&runtime->oss.params_lock);
> +		if (err < 0)
> +			goto error;
> +
> +		if (size > 0) {
>  			if (runtime->access =3D=3D SNDRV_PCM_ACCESS_RW_INTERLEAVED)
>  				snd_pcm_lib_write(substream, NULL, size);
>  			else if (runtime->access =3D=3D SNDRV_PCM_ACCESS_RW_NONINTERLEAVED)
>  				snd_pcm_lib_writev(substream, NULL, size);
>  		}

[Severity: High]
Can calling snd_pcm_lib_write() and snd_pcm_lib_writev() outside
runtime->oss.params_lock race with snd_pcm_prepare()?

Unlike snd_pcm_kernel_write() and snd_pcm_kernel_writev(),
snd_pcm_lib_write() and snd_pcm_lib_writev() call __snd_pcm_lib_xfer()
directly without acquiring runtime->buffer_accessing.  Holding
runtime->oss.rw_ref blocks lock_params() and mmap, but not reset/prepare:

CPU0                                CPU1
snd_pcm_oss_sync()
  mutex_unlock(&...params_lock)
  snd_pcm_lib_write(..., NULL, ...)
    __snd_pcm_lib_xfer()
      /* buffer_accessing =3D=3D 0 */
      snd_pcm_stream_unlock_irq()
      fill_silence()                snd_pcm_oss_reset()
                                      /* drops stream, prepare =3D 1 */
                                    snd_pcm_oss_post()
                                      ... -> snd_pcm_prepare()
                                        snd_pcm_buffer_access_lock()
                                          /* 0 -> -1, succeeds */
                                        snd_pcm_do_prepare()  <-- races
      snd_pcm_stream_lock_irq()
      /* applies stale appl_ptr */  <-- overwrites reset appl_ptr

Driver ops->prepare() and snd_pcm_post_prepare() can run concurrently
with fill_silence() and DMA buffer sync, and __snd_pcm_lib_xfer() can
then overwrite the freshly reset runtime->control->appl_ptr with the
stale pre-prepare value.

Switching these calls to snd_pcm_kernel_write() and
snd_pcm_kernel_writev() would acquire SND_PCM_BUFFER_ACQUIRE() while
preserving the NULL-buffer silence-filling behavior.

> -unlock:
> -		mutex_unlock(&runtime->oss.params_lock);
> -		if (err < 0)
> -			goto error;
> +
>  		/*
>  		 * finish sync: drain the buffer
>  		 */

[Severity: High]
Does the unconditional return at the error: label in snd_pcm_oss_sync()
skip syncing the capture substream on full-duplex handles?

In commit "ALSA: pcm: oss: Fix races at preparing substreams", the end of
the playback block was changed to unconditionally return err:

sound/core/oss/pcm_oss.c:snd_pcm_oss_sync() {
	...
error:
		atomic_dec(&runtime->oss.rw_ref);
		return err;
	}

	substream =3D pcm_oss_file->streams[SNDRV_PCM_STREAM_CAPTURE];
	if (substream !=3D NULL) {
	...
}

When playback sync succeeds with err =3D=3D 0 on an O_RDWR handle,
snd_pcm_oss_sync() returns immediately and never drops the capture stream
or resets its runtime->oss.buffer_used and runtime->oss.prepare.

Guarding the return with "if (err < 0) return err;" restores fallthrough
to the capture block.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206173412.2111=
488-1-tiwai@suse.de?part=3D7
