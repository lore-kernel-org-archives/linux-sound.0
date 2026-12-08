Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796719843;
	b=wTI+Ul7Tj/e/Oi7cmlZXESljljdQ4d3+kIecM5QR4/hQJ3qWS32r/M4s1LIYJr+UbYXB
	 cJNijx3dK51dBKJ40rdkB/Msy/ueCS19XondCltj1O8RRoqYeqAXfpuFBA+FzpI+lXE/Z
	 pmhMyhGZg1SjUus0ewPxfeAIIUOnFFBYEFlbkvLwk4p+U0alkagtZLfMgPGO2GqEDIoVA
	 GX1fFTruGjuk+KC0exVPIo4WrYB6DPY3bvK9tQJvQ3sSpxEfggmSo+F0ezgC5pluttXm6
	 32ruJ6Gv/Uc9wOnJPuIqALSUuSIb88u7Tr3vCYtPs+Pu7hwfusoARQyHpJNQ28zi+cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796719843;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=BFSmrgWfJNtKVd9kssqGyzOiQndrOTWPPsHq8vLoLRA=;
	b=THyJm4YsBz2tAY1Gi2FKUFE6xl0RUPMHEsFjiP6X28KVQa71kKbR8c0JCn7MOYUf3kXs
	 YCFgQ6yivg+b2t+HJ80PMj16/FnjEfXHw/XgEIyBgpDQs+dXKx1zPP2BVZcZD5RkMlOku
	 O8JIv2ap/kxm9QDl7NjNKM39xUKi8I8yOlrDLHeMWK62Cy8l08H1HGRGI3tWDIXSK6Aii
	 hEXqDYphrRph/oxPQGbdSTf1Gi2GGQEMEui8C0S/RrZNq4fdzBNpylmY14K5EqpzmiMpY
	 Mx3uyfO/oyYxfrLp/h/ELgnh5nSERR/LMPrmzHDAXQ8o6+ndYJCrRDQFyOIlOBnAPZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aIpZo+Kc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 156C0606A336
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 08:50:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aIpZo+Kc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C3F211F00A04;
	Tue,  8 Dec 2026 08:50:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796719842;
	bh=BFSmrgWfJNtKVd9kssqGyzOiQndrOTWPPsHq8vLoLRA=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=aIpZo+KcFcQcRYbWAb9aTktH1jn0kibGhkO7b2Y2QZtlj56LgebHZOFmF6AY3UIi8
	 ATLcJUEdC5p7TpjHRtPRjIFntSuEsEsbuDq4x1c51wEr4XZJbMJ3Q/fVw+H956kXD6
	 gXaYndJhhKhgzGqNzmUv9fOgJLGw+/hsioeOjjJHcWP7/Iym2KQq4MQcWkX06H+YVk
	 SrKhLkdiL+p7WidUDyvXp3ju6Ilnsv3tIcwv+McYZJDlEQ84B2pjSor3Qq5kBsU1z/
	 LZpOY+Rr2QF0tPvzeRdPYD50Y5e9UB7r5GCuZSZBbx4Kt6A4ImQ1qiP2XcWOCAlf5T
	 BRjTOgtU5a2Fw==
Message-ID: <sashiko-outbox-256021@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 09/10] ALSA: pcm: oss: Temporarily unlock during
 readv/writev calls
Reply-To: sashiko-reviews@lists.linux.dev
To: "Takashi Iwai" <tiwai@suse.de>, linux-sound@vger.kernel.org
In-Reply-To: <20261208080939.2483722-10-tiwai@suse.de>
References: <20261208080939.2483722-1-tiwai@suse.de>
 <20261208080939.2483722-10-tiwai@suse.de>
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
Date: Tue, 08 Dec 2026 08:50:42 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] ALSA: pcm: oss: writev3() unlock races with reset/prepare on
  period_ptr
- [Low] ALSA: pcm: oss: missing Fixes trailer for params_lock deadlock
  fix
--

commit 26c71ca5f6b2cf7c8332634618e294e39331c1cd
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
This fixes a potential deadlock from holding runtime->oss.params_lock
across readv/writev transfers.  Should this include:

  Fixes: e3a5d59a17e9 ("[ALSA] Fix races in PCM OSS emulation")

> diff --git a/sound/core/oss/pcm_oss.c b/sound/core/oss/pcm_oss.c
> index 9f6ea5493648e..c4ff80a1a4444 100644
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
Can unlocking runtime->oss.params_lock here race with snd_pcm_oss_reset()
and leave runtime->oss.period_ptr greater than runtime->oss.buffer_used?

snd_pcm_oss_reset() and snd_pcm_oss_post() only acquire params_lock, not
buffer_lock, so they can run while snd_pcm_oss_write1() is mid-write:

CPU0                              CPU1
----                              ----
snd_pcm_oss_write1()
  mutex_lock(&oss.params_lock)
  ... -> snd_pcm_oss_writev3()
    mutex_unlock(&oss.params_lock)
    snd_pcm_kernel_writev()
      (partial transfer, waits)
                                  snd_pcm_oss_reset()
                                    mutex_lock(&oss.params_lock)
                                    SNDRV_PCM_IOCTL_DROP
                                    oss.buffer_used =3D 0
                                    oss.period_ptr =3D 0
                                    oss.prepare =3D 1
                                    mutex_unlock(&oss.params_lock)
      returns partial xfer > 0
                                  snd_pcm_oss_post()
                                    mutex_lock(&oss.params_lock)
                                    snd_pcm_oss_prepare()
                                      oss.prepare =3D 0
                                    mutex_unlock(&oss.params_lock)
    mutex_lock(&oss.params_lock)
  oss.period_ptr +=3D tmp
    <-- period_ptr > buffer_used

On the next buffered write, snd_pcm_oss_make_ready_locked() is a no-op
because oss.prepare is already 0.  In default mode, the first period_ptr
bytes of the next period are silently dropped.

With partialfrag enabled, a shorter write underflows the unsigned
subtraction runtime->oss.buffer_used - runtime->oss.period_ptr in
snd_pcm_oss_write1().  snd_pcm_plug_write_transfer() passes the unclamped
frame count to plugin->transfer(), overflowing plugin->buf.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208080939.2483=
722-1-tiwai@suse.de?part=3D9
