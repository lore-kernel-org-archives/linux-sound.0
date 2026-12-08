Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796769735;
	b=wf3vq6KHvGg5VWeBfa0KLFqboz8X3N03cwDQq9zIcZSmj/ko1XlaGqt2VG5btrIDhlLO
	 b7lTTVtOEX0GWDPJPu08kJBd7dLQwhg7WJUAnihMJifgyemlyf+8cYQYiF5kke9oPBCRA
	 /s9hGSgNYCL8iKXXdo0utoGSo/7XcrQmpn8zYjeLEUmeZddu4KJJYQq7HmoGOmNYqJaGd
	 KODhZSCDPluSSlil5iuCpohsQjFHIckhhf1+9TQfphNS1fyAEHD1tlgf6DNuOooaTU8wW
	 lUe5javRbnDMhW+eCXEnoR++C+Rdasg6fxTq1BVIpVHRNzeB4Kf1TTaUF9WB5Z3BggA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796769735;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=l/X3Ar/DT7TqnDsOTVI5wrgESfisuJICTL2nwzh+rrk=;
	b=inXP0RsTnarmBltVGgHxaHIm3N38MbM8RgQQrhKWOE0iJ9g1xSRJGIm2rybH5enIs2gy
	 ScHKf/jT8M5bXuzhYp2eEFhQCjJpgO5Hn1TWO/w2pHFC+uvAP/qGM0DquyV2oriqZQFQ4
	 PeDj9VzKxrE733HgoQLcZXhNyHAQBXQAfrgsk0NAHFHoXEolcdYo1BrBK6zLboHhBZ8GK
	 VNx1BLN5DXyw3iO5a7CyFW0RSWePdvFW5geINbeU8wVKz5tGPsJHNVsdHXgsm7RjAnClP
	 6Jg30NxWKk/Wqi58YXbrWI1yshP1H0CLQQOGKarLXK8hzFxtiZXOLBgwU4cppKq6VSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WY0zKp7Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 176D2606A31D
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 22:42:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WY0zKp7Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D52391F0092B;
	Tue,  8 Dec 2026 22:42:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796769734;
	bh=l/X3Ar/DT7TqnDsOTVI5wrgESfisuJICTL2nwzh+rrk=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=WY0zKp7QITG3ZtJRRLBig1KnfQPiRiu7jl0ryYJ7ECJJBLLyaC0HQfmQTsHU78eMH
	 0zLbiM1d5YhKodqjzPm72Mgn7OKqX5uXvrHYx6Yjn7v+TYzgqeehgV6aRqiX0S6YOJ
	 SU3X1nhapVc0KGYdDxBZsDGaK+QCCBWy/SWF5ewUv1zaLdzcE2zpHjYKNRQt2r+MSr
	 Ml0kZ1MGgfpKglLw9D9XYbSqw4nXNjlhl2KMzKSowx2TBTp+2ihJENRp3Oe74nwl7N
	 rUApcvZoqvRp/rJbptoEuqzwMlyOABRnxHZd79dPH31NSNwr6NobdhX+gvcc+jyzjV
	 bkp1jl64oshqQ==
Message-ID: <sashiko-outbox-257629@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 11/12] ALSA: pcm: oss: Temporarily unlock during
 readv/writev calls
Reply-To: sashiko-reviews@lists.linux.dev
To: "Takashi Iwai" <tiwai@suse.de>, linux-sound@vger.kernel.org
In-Reply-To: <20261208193623.58899-12-tiwai@suse.de>
References: <20261208193623.58899-1-tiwai@suse.de>
 <20261208193623.58899-12-tiwai@suse.de>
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
Date: Tue, 08 Dec 2026 22:42:14 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] ALSA: pcm: oss: writev3() unlock races with set_trigger/prepare
  on period_ptr
--

commit bf68d33aa92b858ceb851c9697f14f410eb92a35
Author: Takashi Iwai <tiwai@suse.de>

ALSA: pcm: oss: Temporarily unlock during readv/writev calls

This commit releases and reacquires runtime->oss.params_lock around
snd_pcm_kernel_writev() in snd_pcm_oss_writev3() and
snd_pcm_kernel_readv() in snd_pcm_oss_readv3(), matching the locking in
snd_pcm_oss_write3() and snd_pcm_oss_read3().

> diff --git a/sound/core/oss/pcm_oss.c b/sound/core/oss/pcm_oss.c
> index fafff5ef489af..9814a5bc45ab8 100644
> --- a/sound/core/oss/pcm_oss.c
> +++ b/sound/core/oss/pcm_oss.c

[ ... ]

> @@ -1289,7 +1290,9 @@ snd_pcm_sframes_t snd_pcm_oss_writev3(struct snd_pc=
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
Can releasing runtime->oss.params_lock here race with concurrent ioctls
and leave runtime->oss.period_ptr greater than runtime->oss.buffer_used?

CPU0                                 CPU1
snd_pcm_oss_write1()
  lock(&oss.params_lock)
  snd_pcm_oss_write2()
    old_reset =3D oss.reset_count
    ... -> snd_pcm_oss_writev3()
      unlock(&oss.params_lock)
      snd_pcm_kernel_writev()
        /* partial xfer, sleeps */
                                     snd_pcm_oss_set_trigger(0)
                                       lock(&oss.params_lock)
                                       oss.prepare =3D 1
                                       SNDRV_PCM_IOCTL_DROP
                                       unlock(&oss.params_lock)
      /* wakes, returns partial > 0 */
                                     snd_pcm_oss_post()
                                       lock(&oss.params_lock)
                                       snd_pcm_oss_prepare()
                                         oss.prepare =3D 0
                                         oss.period_ptr =3D 0
                                         oss.buffer_used =3D 0
                                       unlock(&oss.params_lock)
      lock(&oss.params_lock)
    /* reset check bypassed */
    return tmp > 0
  oss.period_ptr +=3D tmp              <-- period_ptr > buffer_used (0)

Neither snd_pcm_oss_set_trigger() nor snd_pcm_oss_prepare() increments
runtime->oss.reset_count, and snd_pcm_oss_prepare() clears oss.prepare
back to 0.  When __snd_pcm_lib_xfer() returns the partial count written
before SNDRV_PCM_IOCTL_DROP, snd_pcm_oss_write2() misses the reset.

snd_pcm_oss_write1() then advances runtime->oss.period_ptr while
runtime->oss.buffer_used stays 0, dropping the start of the next buffered
period in default mode.

With partialfrag enabled via procfs, a subsequent smaller write underflows
the unsigned size_t subtraction buffer_used - period_ptr and passes an
unclamped frame count through copy_transfer() to snd_pcm_area_copy(),
causing an out-of-bounds read and write.

Incrementing runtime->oss.reset_count in snd_pcm_oss_prepare() and when
dropping in snd_pcm_oss_set_trigger() would let snd_pcm_oss_write2()
detect the reset, and would also close the same window in
snd_pcm_oss_write3().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208193623.5889=
9-1-tiwai@suse.de?part=3D11
