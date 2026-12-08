Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796742077;
	b=q/4kI84k540YiwXTttmljtjSn8fdqhVeVS5DmXHLNp9EKUf8xSBV21Wem5wequklaezF
	 KpADX6uRP/Bs1S287lr0SYhFMFAjTB0wWiiNsUDKiRzx5DV6OpKqEXAS3+m4OyrdhxVHe
	 pvU2M8ifNDUxbtJ5dbNwPcFh5RCMw6wntTfxNoAeLy7bddZyRWC+3oO6PnXFzuYilofzI
	 pP+LcF2n2+XQs0Cu3P58Wu9UXNcFg1/53gJeKx9kpfRBkuqBAj1c8O4EcgA9d7sSVu2+K
	 vLpWybSXrVWH/VTuz3leN2vJL6dx0VlkGonjtD/YvHy2PQdfGN6AvnvEG1PcTydwy4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796742077;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9R1aPonh0FkeIKzbxdoKhA5cTJ/LN7ag6LqftR6W6uo=;
	b=SMfzHMEhe0R7E5BWXMiRFRO7KlHksNzXdM4aH/Hsli0hzi8ozVa3lsVkz7PeZNB87yG3
	 +B5r2AKihhbdbqjSa/jJCNZWX1pJa5DmmggptgKek65jP5JhQMSDUowwEune4tgbfiV3N
	 dENuEE4zr1HK3GhHTCfnsTNPp2jgSEDRz0CPulLxlwRWXPKYpOEFuJ8z9jTeBuQJ9IJYF
	 wvm82mdzDvSg7JOc8cleDnaRrAH3WOhCDL1IwUwMiTVhCfR6zBObHn3ay8eCrrUzWlNVi
	 h9pCYRrWEiL4KRZ1c9Nqlrsb3siQPneNxi0uBRG2CA31dA/ex1/S9eMJ+aw86YAWtwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gqdxUPwH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68900606A31D
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 15:01:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gqdxUPwH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EEA3A1F0092B;
	Tue,  8 Dec 2026 15:01:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796742077;
	bh=9R1aPonh0FkeIKzbxdoKhA5cTJ/LN7ag6LqftR6W6uo=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=gqdxUPwHBriayQazIxNa5iIVMbF97VkTDSXU7dKWzugXWwbPMRrcm+5C2XGJ0nYW9
	 MHUSIpoJLsCUqrmExBizjLtl+wI+4zeWEhQcIkBM5FVT0FUUAweiQNp+OTQRpQMrzt
	 yJnOlQYUng78WIZVUzgwdfAcCDutKcTfHOQpoPjUsRRVR9FW4PFm41zHWPy+LmpQ1X
	 4jkoLGeCb8NIig87+aJmCRuqAuJx9OF9ZPELziJtEejiPGWn/hS73VM5tTXyRdak+i
	 BqXUmw6aEwT28TowZXXGIQP155gPoRzVt58R9WgQXW2sXKVVB9/m2ODs5FRmHTbNeP
	 yQ3j20HdE2wbw==
Message-ID: <sashiko-outbox-256824@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 10/11] ALSA: pcm: oss: Temporarily unlock during
 readv/writev calls
Reply-To: sashiko-reviews@lists.linux.dev
To: "Takashi Iwai" <tiwai@suse.de>, linux-sound@vger.kernel.org
In-Reply-To: <20261208142155.2730929-11-tiwai@suse.de>
References: <20261208142155.2730929-1-tiwai@suse.de>
 <20261208142155.2730929-11-tiwai@suse.de>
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
Date: Tue, 08 Dec 2026 15:01:16 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] ALSA: pcm: oss: writev3() unlock races with reset/prepare on
  period_ptr
- [High] ALSA: pcm: oss: missing params_lock unlock on error in
  snd_pcm_oss_get_space()
- [Low] ALSA: pcm: oss: missing Fixes trailer for params_lock deadlock
  fix
--

commit e319bfc60d00f61cca099a75cadca7a6da4fc6f2
Author: Takashi Iwai <tiwai@suse.de>

> ALSA: pcm: oss: Temporarily unlock during readv/writev calls
>
> snd_pcm_oss_readv3() and *_writev3() invoke snd_pcm_kernel_readv() and
> *_writev() functions, respectively, but they don't do unlock
> oss.params_lock unlike snd_pcm_oss_read3() and *_write3().  This might
> lead to potential deadlocks.
>
> Do unlock temporarily around the calls of snd_pcm_kernel_readv() and
> *_writev().
>
> Signed-off-by: Takashi Iwai <tiwai@suse.de>

[Severity: Low]
This looks like a bug fix for a deadlock with runtime->oss.params_lock.
Should this include:

  Fixes: e3a5d59a17e9 ("[ALSA] Fix races in PCM OSS emulation")

> diff --git a/sound/core/oss/pcm_oss.c b/sound/core/oss/pcm_oss.c
> index 4af539733582a..41b34f488fcca 100644
> --- a/sound/core/oss/pcm_oss.c
> +++ b/sound/core/oss/pcm_oss.c

[ ... ]

> @@ -1294,7 +1295,9 @@ snd_pcm_sframes_t snd_pcm_oss_writev3(struct snd_pc=
m_substream *substream, void
>  			if (ret < 0)
>  				break;
>  		}
> +		mutex_unlock(&runtime->oss.params_lock);
>  		ret =3D snd_pcm_kernel_writev(substream, bufs, frames);
> +		mutex_lock(&runtime->oss.params_lock);
>  		if (ret !=3D -EPIPE && ret !=3D -ESTRPIPE)
>  			break;

[Severity: High]
Can unlocking runtime->oss.params_lock here race with SNDCTL_DSP_RESET
and leave runtime->oss.period_ptr greater than runtime->oss.buffer_used?

CPU0                                   CPU1
snd_pcm_oss_write1()
  lock(&oss.params_lock)
  buffer_used > 0, period_ptr =3D 0
  snd_pcm_oss_write2()
    ...
      snd_pcm_oss_writev3()
        unlock(&oss.params_lock)
        snd_pcm_kernel_writev()
                                       snd_pcm_oss_reset()
                                         lock(&oss.params_lock)
                                         SNDRV_PCM_IOCTL_DROP
                                         prepare =3D 1
                                         buffer_used =3D 0
                                         period_ptr =3D 0
                                         unlock(&oss.params_lock)
        /* returns partial xfer > 0 */
                                       snd_pcm_oss_post()
                                         lock(&oss.params_lock)
                                         snd_pcm_oss_prepare()
                                           prepare =3D 0
                                         unlock(&oss.params_lock)
        lock(&oss.params_lock)
  /* write2() sees params=3D=3D0 && prepare=3D=3D0, returns tmp > 0 */
  period_ptr +=3D tmp  <-- period_ptr > 0 with buffer_used =3D=3D 0

Because snd_pcm_oss_post() clears runtime->oss.prepare back to 0 before
snd_pcm_oss_writev3() reacquires params_lock, the post-reset check in
snd_pcm_oss_write2() (if (runtime->oss.params || runtime->oss.prepare))
does not fire.  snd_pcm_oss_write1() then advances period_ptr while
buffer_used stays 0.

In default mode, this silently drops the first period_ptr bytes of the
next buffered period.  When partialfrag is enabled, a subsequent shorter
write underflows runtime->oss.buffer_used - runtime->oss.period_ptr in
snd_pcm_oss_write1() and passes a huge frame count into
plugin->transfer(), causing out-of-bounds reads past runtime->oss.buffer
and out-of-bounds writes past plugin->buf.

[ ... ]

> @@ -1328,7 +1332,9 @@ snd_pcm_sframes_t snd_pcm_oss_readv3(struct snd_pcm=
_substream *substream, void *
>  			if (ret < 0)
>  				break;
>  		}
> +		mutex_unlock(&runtime->oss.params_lock);
>  		ret =3D snd_pcm_kernel_readv(substream, bufs, frames);
> +		mutex_lock(&runtime->oss.params_lock);
>  		if (ret !=3D -EPIPE && ret !=3D -ESTRPIPE)
>  			break;

[Severity: High]
Does snd_pcm_oss_get_space() leak runtime->oss.params_lock on error and
deadlock this mutex_lock() and later operations on the substream?

Earlier in this series, commit "ALSA: pcm: oss: Fix races at preparing
substreams" added runtime->oss.params_lock to snd_pcm_oss_get_space(),
but left a direct return on error instead of jumping to unlock:

sound/core/oss/pcm_oss.c:snd_pcm_oss_get_space() {
    ...
	mutex_lock(&runtime->oss.params_lock);
    ...
		if (err < 0)
			return err;
    ...
 unlock:
	mutex_unlock(&runtime->oss.params_lock);
}

On capture, if the stream enters SNDRV_PCM_STATE_XRUN and userspace
calls SNDCTL_DSP_GETISPACE, snd_pcm_oss_capture_position_fixup() returns
-EPIPE and snd_pcm_oss_get_space() exits with runtime->oss.params_lock
still held.  Every subsequent operation on that substream, including
close(), then blocks forever in uninterruptible sleep.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208142155.2730=
929-1-tiwai@suse.de?part=3D10
