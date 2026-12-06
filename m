Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796580096;
	b=T3UzCDwgHOnfBIdiKRY+wk04KQ15e5aZNaGAM0GLQG5Y1A7NDd//8ORKNr2DtfbkHiWf
	 0csm/odtMkjrgqbbRrTejlS/AtXC2jlyue5aimmI3tA8Qgah19DttWUypL5zPMc/a9O0T
	 1uYy3ZHoE6TVx4tccsWp9VXj8Y7vdmWuIM8tu8Od4UFmizxiZd0Xto0/9PsSen0gq5ijq
	 1oBuiZBzX427MQpi0Zka5MIpPbMxC7x9iA0Vhs6Fw9dG9NiBFRQ9fjMGN3hqgbh5LvuwE
	 ZimIdeHE0cAmqffq47B+Fla1I7Usyy516ep7cakpaNb9PBdrWtaijL7PcTM1fg0Y7jA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796580096;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=aBRncBrzQjGnySU9vDR4oseiVpq/rldYSyz05n1QQq4=;
	b=TnsrYhVYEzkOHZen2ODn52HnAmiIF3t1XEbZ+fm6KtBDFju5WVcXtg2eXKVkTnfK6SoB
	 CxEKEy5+xKImXIz+k0ly/W0dKXCVEBwxytiUE/dfK2YdngUNkxi0jplHsmTL7FMggwbop
	 oSSt2ZqGRNxg5lqamopdJL8G1idwzhashaQcaX+/Lw+WyxgofuHtivzSWnSdJWxp0oib+
	 LyEupsXvRVCn5TUhyt8Vi1nX+EToHBXfZICrudo9LnQGHr/9YDdGD22Hr4QelU0990m87
	 de6Db/5dpH9Hz6c+xrGIWC9KO0GEW40hS7F9PScjyAOI0vzCT//HBU+vs5V2F6D3LRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aNMdAgfo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AEB2606A322
	for <linux-sound@vger.kernel.org>; Sun,  6 Dec 2026 18:01:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aNMdAgfo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE4891F00A07;
	Sun,  6 Dec 2026 18:01:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796580095;
	bh=aBRncBrzQjGnySU9vDR4oseiVpq/rldYSyz05n1QQq4=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=aNMdAgfoQQm1B7TnR5JPrFnWI1rAF6mGSji4XhQzg9AQO0BZsQhqkr/ZK76iVUNim
	 b7Tn2EkVyDVOwrv0XJNMG0d3cjPisYVfMJ1pJimOdknsZGyf9vjnxrTnTRdqqwgoML
	 eQdjqu7gQst8e0c8CnD/yd0odvuImR0+/8x5W7p9ckm5g7t70uI/j2rwRHxtDvV6DM
	 CfpWglLmZX61b0uwdx45Dn+5tJbUtuO2BXy6SwD1apUbOfHNk+WDUWaQjwB6YQ2o9B
	 V6nvnVh8WvaW32Et4U4uoXx08uvNjrqNvHUXY+bnKq/LLpj5YB0bTA6ChxBtiPwDDv
	 4RTmnPeG/zoWA==
Message-ID: <sashiko-outbox-252688@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 6/7] ALSA: pcm: oss: Temporarily unlock during
 readv/writev calls
Reply-To: sashiko-reviews@lists.linux.dev
To: "Takashi Iwai" <tiwai@suse.de>, linux-sound@vger.kernel.org
In-Reply-To: <20261206173412.2111488-7-tiwai@suse.de>
References: <20261206173412.2111488-1-tiwai@suse.de>
 <20261206173412.2111488-7-tiwai@suse.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 18:01:35 +0000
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
- [High] ALSA: pcm: oss: period_ptr/buffer_used race across unlocked
  writev3()
- [Medium] ALSA: pcm: oss: plugin buffer race during unlocked
  writev3()/readv3()
--

commit d7d42330f7c02d487adc919b43e047b74e2fc74a
Author: Takashi Iwai <tiwai@suse.de>

ALSA: pcm: oss: Temporarily unlock during readv/writev calls

This commit releases runtime->oss.params_lock around snd_pcm_kernel_writev()
and snd_pcm_kernel_readv() in snd_pcm_oss_writev3() and
snd_pcm_oss_readv3(), matching the locking pattern in snd_pcm_oss_write3()
and snd_pcm_oss_read3().

> diff --git a/sound/core/oss/pcm_oss.c b/sound/core/oss/pcm_oss.c
> index c8be37332c060..0ee4c433872dd 100644
> --- a/sound/core/oss/pcm_oss.c
> +++ b/sound/core/oss/pcm_oss.c

[ ... ]

> @@ -1293,7 +1294,9 @@ snd_pcm_sframes_t snd_pcm_oss_writev3(struct snd_pc=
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
Can releasing runtime->oss.params_lock here let concurrent writers
desynchronize runtime->oss.period_ptr and runtime->oss.buffer_used in
snd_pcm_oss_write1()?

When snd_pcm_oss_write1() flushes a full period, it updates period_ptr and
buffer_used only after snd_pcm_oss_write2() -> snd_pcm_oss_writev3()
returns.  If snd_pcm_kernel_writev() transfers a partial chunk and sleeps
with params_lock dropped, another writer on the same fd can reset both:

CPU0                                  CPU1
snd_pcm_oss_write1()
  lock(&params_lock)
  /* buffer_used =3D=3D period_bytes */
  snd_pcm_oss_writev3()
    unlock(&params_lock)
    snd_pcm_kernel_writev()
      /* partial transfer, sleeps */
                                      snd_pcm_oss_write1()
                                        lock(&params_lock)
                                        /* flushes full period */
                                        period_ptr =3D 0
                                        buffer_used =3D 0
                                        unlock(&params_lock)
    lock(&params_lock)
  period_ptr +=3D tmp /* > buffer_used */
  ...
  /* next write with partialfrag: */
  buffer_used - period_ptr            <-- size_t underflow

After CPU0 reacquires params_lock and adds its partial return value to
period_ptr, period_ptr exceeds buffer_used (0).  In default mode, the next
period silently skips its first period_ptr bytes.

With partialfrag enabled, a subsequent small write underflows the size_t
subtraction buffer_used - period_ptr and passes a huge frame count through
copy_transfer() to snd_pcm_area_copy(), reading past runtime->oss.buffer
and writing out-of-bounds past plugin->buf.

[ ... ]

> @@ -1327,7 +1331,9 @@ snd_pcm_sframes_t snd_pcm_oss_readv3(struct snd_pcm=
_substream *substream, void *
>  			if (ret < 0)
>  				break;
>  		}
> +		mutex_unlock(&runtime->oss.params_lock);
>  		ret =3D snd_pcm_kernel_readv(substream, bufs, frames);
> +		mutex_lock(&runtime->oss.params_lock);
>  		if (ret !=3D -EPIPE && ret !=3D -ESTRPIPE)
>  			break;
>  	}

[Severity: Medium]
Does dropping runtime->oss.params_lock in snd_pcm_oss_writev3() and
snd_pcm_oss_readv3() introduce a data race on plugin->extra_data and
plugin->buf?

OSS PCM file descriptors are non-seekable and runtime->oss.rw_ref does not
exclude concurrent I/O callers, leaving params_lock as the only lock over
the plugin chain.  io_playback_transfer() and io_capture_transfer() fill
the shared plugin->extra_data array with plugin->buf pointers as bufs:

CPU0                                  CPU1
snd_pcm_oss_write1()
  lock(&params_lock)
  io_playback_transfer()
    bufs =3D plugin->extra_data
    bufs[ch] =3D ...
    snd_pcm_oss_writev3()
      unlock(&params_lock)
      snd_pcm_kernel_writev()
                                      snd_pcm_oss_write1()
                                        lock(&params_lock)
                                        io_playback_transfer()
                                          bufs[ch] =3D ...  <-- data race
        noninterleaved_copy()
          do_transfer(*bufs + off)

While CPU0 is unlocked inside noninterleaved_copy() (which loads *bufs
twice per channel without READ_ONCE()), CPU1 can re-enter the plugin chain
and corrupt plugin->extra_data, plugin->buf, and plugin state.  On capture,
downstream plugins can also read plugin->buf while readv is writing to it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206173412.2111=
488-1-tiwai@suse.de?part=3D6
