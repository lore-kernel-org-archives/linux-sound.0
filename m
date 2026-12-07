Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796674828;
	b=tcog8w0iERuU3lu69C6XJWZC4eU8kU3oZBq0lsiKph0f/kMge3+Yvj16x9i3hnjmIJsN
	 KI5x8cGszdWSW85c8hI5lNNLGqvfl/uNq6tlv0kPFRZB+VQ55+pCohQ3Mc0HBwV8s6pC9
	 gtbs3yu+KzMnLbSa2sZg1zG/+9RccDwje1jJRja6Q2/j91zkGzR73ZGTSd5Q5owjWIT6k
	 aPMCoXkBnbU90XWtKd54auSucqsaf2CMZlLV1XeSkwUJ+MTfQQ8mO+2OJa+7n4gyVZpSb
	 JuOSOAT3i+9/16Y0565FYpxDA5JoaZrGOgJtFz1EfsCr1rL6yEOK53jJiVil3z6NUCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796674828;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=KJzacplTVbc5oi4nZeo69ztLx9GDACiuOhPgtu1w2kU=;
	b=teJ+ksBBR6vvGfND4o3No+Uq0zg5goc6YOZYuLqR15symgr92T3g24+TlsN/0Zak/NYw
	 jlkYog8IBjPiIIZdIek+9/m23lYjllVIsZk6X/UEEGoaOXlt6krA5/pUkBGrTyaTjERCI
	 L1CKya15wUy8tTr8jh99BPiZ8yJW6QiISDtnKjpiOy/v/l1pltmG69nCIaZyXqKZdhoKu
	 Y8hDqhGJo9sUtQu3wHaQnY1xOaj5md1t64HSm1aPJ8r3d60KavsrNrn07eBFpYCBug4Rt
	 o9B010fRexiaQze/E6GIVPKL2itykrxtvA8d9MMmQu1hzN4+tpqyGGLAWsinNvlhcJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a7xy2HH2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D68B606A31C
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 20:20:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a7xy2HH2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 67EF51F00A04;
	Mon,  7 Dec 2026 20:20:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796674828;
	bh=KJzacplTVbc5oi4nZeo69ztLx9GDACiuOhPgtu1w2kU=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=a7xy2HH2fhoknAAgSCOrBaUTZUa/ueu7uJK4wyRi7DM7B8TyihIXDIazgTfsn3Y+K
	 RDFgHvdIcU8JRULXkjVOt8j+Gjo32mNPJkhJnVz3fwcWz+VDs4UYJ/Ccwjrv2GnU/7
	 lw7/mxqdr2bTTJpLpL084CQQB2TTlAP8an+dDas/f2fPpUCOy4HyR3LYct2/EjI4Jm
	 UmJzguO10PwHqEBgZuzbzTIceopZmx/06+UI/tv972l6ZyQZbYE0JWCYvdKvFQiAb9
	 UMdtUiX1TE51dAMSRcrQ4JbwQEbpRIg9EfflhUv69poBBjwUegKEPwfO9LYJTLoE9V
	 fKWlh4UxjzhzQ==
Message-ID: <sashiko-outbox-255000@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 11/12] ALSA: pcm: oss: Take buffer access lock before
 temporary unlocks
Reply-To: sashiko-reviews@lists.linux.dev
To: "Takashi Iwai" <tiwai@suse.de>, linux-sound@vger.kernel.org
In-Reply-To: <20261207152546.2367344-12-tiwai@suse.de>
References: <20261207152546.2367344-1-tiwai@suse.de>
 <20261207152546.2367344-12-tiwai@suse.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 20:20:27 +0000
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] ALSA: pcm: oss: snd_pcm_oss_sync() races with write1() across
  params_lock drop
--

commit c8a3de7cfdf6292981a0d2e4736a69865098f32a
Author: Takashi Iwai <tiwai@suse.de>

ALSA: pcm: oss: Take buffer access lock before temporary unlocks

This commit acquires the PCM buffer access lock via
snd_pcm_buffer_access_get() before temporarily dropping
runtime->oss.params_lock in snd_pcm_oss_write3(), snd_pcm_oss_read3(),
snd_pcm_oss_writev3(), and snd_pcm_oss_readv3(), and releases it after
reacquiring the mutex.

> diff --git a/sound/core/oss/pcm_oss.c b/sound/core/oss/pcm_oss.c
> index 74babd3bb71e2..44aab7387c7e7 100644
> --- a/sound/core/oss/pcm_oss.c
> +++ b/sound/core/oss/pcm_oss.c

[ ... ]

> @@ -1214,10 +1215,14 @@ snd_pcm_sframes_t snd_pcm_oss_write3(struct snd_p=
cm_substream *substream, const
>  			if (ret < 0)
>  				break;
>  		}
> +		ret =3D snd_pcm_buffer_access_get(runtime);
> +		if (ret < 0)
> +			break;
>  		mutex_unlock(&runtime->oss.params_lock);
>  		ret =3D __snd_pcm_lib_xfer(substream, (void *)ptr, true,
>  					 frames, in_kernel);
>  		mutex_lock(&runtime->oss.params_lock);
> +		snd_pcm_buffer_access_put(runtime);
>  		if (ret !=3D -EPIPE && ret !=3D -ESTRPIPE)
>  			break;
>  		/* test, if we can't store new data, because the stream */

[Severity: High]
Can snd_pcm_oss_sync() still race on runtime->oss.buffer and shared
plugin buffers while runtime->oss.params_lock is dropped here (and in
snd_pcm_oss_writev3())?

snd_pcm_buffer_access_get() only takes a shared reference, and
snd_pcm_oss_sync() does not call take_exclusive_buffer_access().  A
concurrent SNDCTL_DSP_SYNC ioctl can acquire runtime->oss.params_lock
during the temporary unlock and run snd_pcm_oss_write2() on the same
buffers:

CPU0 (write)                  CPU1 (SNDCTL_DSP_SYNC)
snd_pcm_oss_write1()
  take_exclusive_buffer_access()
  mutex_lock(&oss.params_lock)
  oss.buffer_used +=3D tmp
  snd_pcm_oss_write2()
    snd_pcm_oss_write3()
      snd_pcm_buffer_access_get()
      mutex_unlock(&oss.params_lock)
                              snd_pcm_oss_sync()
                                mutex_lock(&oss.params_lock)
                                snd_pcm_format_set_silence(...)
                                snd_pcm_oss_sync1()
                                  snd_pcm_oss_write2() <-- buffer race
                                  oss.buffer_used =3D 0
                                mutex_unlock(&oss.params_lock)
      __snd_pcm_lib_xfer()
      mutex_lock(&oss.params_lock)
  oss.period_ptr +=3D tmp       <-- period_ptr > buffer_used (0)

Besides corrupting runtime->oss.buffer and plugin state (such as
plugin->extra_data in io_playback_transfer() for snd_pcm_oss_writev3()),
snd_pcm_oss_sync1() clears runtime->oss.buffer_used without setting
runtime->oss.prepare.

If __snd_pcm_lib_xfer() returns a partial write count,
snd_pcm_oss_write1() advances runtime->oss.period_ptr past
runtime->oss.buffer_used.  On a later small write with
substream->oss.setup.partialfrag enabled,
runtime->oss.buffer_used - runtime->oss.period_ptr underflows size_t and
triggers an out-of-bounds read past runtime->oss.buffer.

Acquiring exclusive OSS buffer access via take_exclusive_buffer_access()
in snd_pcm_oss_sync() would serialize it against active writes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207152546.2367=
344-1-tiwai@suse.de?part=3D11
