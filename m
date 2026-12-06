Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796564988;
	b=VHEli8V6z70tNz97cEHe+1H01azdWgTSlTIgWtKboaYdIZ4XGtW0/rMDJ13Bd5qZhRaU
	 OzPZTATeCysDLDVQ1Bbiw71p5gBky32QkCIEOAJOB99wv1toKEejrpExONtPTdMqbuHAz
	 H0apgmMajooS/FP+I0Gh+yrNs8VzcR13++IfLBuqF4QuM2LWXNOr0lAZ4XCxctjpkFaSG
	 Dbz+Kjle03XovRzAQ1b1MrZm/uJrg6WJ05XhZ0WBSA/uwdf+CDmzb+h39nT1A6/6WWjRc
	 8vhhlmtRPOm7qPi6Fn+wuQVOILPySWKn54Q//rtk2CvvYfWwl5DPK82O34VfLx8kgqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796564988;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=DiAPhSBaaD0t9qbXAUntrHjCjpov/Fk8bbxmd88N/x8=;
	b=0J/0m/K8z+PYk34iXqmvZFCFXKolYgyWDRjHwrH3eQG6l8Qc4th7VAT/EtUmuuCjjRmx
	 lH52/qTSE9CH7rISfaRbIohhOVUjrp90CVWutG2yLCRWaZFOBWY5C8FYxnOKjPR/LJHzd
	 sjymzbYKEsOXHYb539M2vSwRO20EJQL4YGBwkP0YehzlHQGy4GtTE2mMFKJyuIstZ1o/D
	 Y11sVf21vW/XzQz7Tcb00zRyJOmeixK9DG53ozJSVybQ+n6NIryFgukWLrT+UEtld6Qoo
	 qGNuHCHTuSUeoGHdE3ViJ2EsAc1ox+gqRRDE6lKM3Ge07ALoYI6VYi+Jk8Jetptzm2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FV8fyaot;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D207B606A33F
	for <linux-sound@vger.kernel.org>; Sun,  6 Dec 2026 13:49:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FV8fyaot
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A23A1F0092B;
	Sun,  6 Dec 2026 13:49:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796564988;
	bh=DiAPhSBaaD0t9qbXAUntrHjCjpov/Fk8bbxmd88N/x8=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=FV8fyaoteKNweLdFcrRsOK/o0SVnC5MWjDm34xX1CDvRqz/Hm6Q/hlMP1BSnhQtDR
	 6Htx/qzMzZBaInhqaFODhOs7qJjddD7HAf3GNTPngrSIoUEsNclO+MUGaS5wzF4eoV
	 3vzA0kEtyalYxyV5lDfdIts86E96yWkLnfehnqEckxsJGD6kWPO2g3ivH3j0QwPw7t
	 0345jcgeH93IznRcp3kJEtQ7aenk0MGIdQLXVlaX2b5wyDpzlQL2+Sda/lP6XBHxX/
	 TabzktX8hWF09+TPa12EK/XW+tb+hPjTLiAaEFmNARg7p/x91P7WXaYo0YaIER49NL
	 bsi8OI+jOb7SQ==
Message-ID: <sashiko-outbox-252459@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 5/5] ALSA: pcm: oss: Temporarily unlock during
 readv/writev calls
Reply-To: sashiko-reviews@lists.linux.dev
To: "Takashi Iwai" <tiwai@suse.de>, linux-sound@vger.kernel.org
In-Reply-To: <20261206132511.2045464-6-tiwai@suse.de>
References: <20261206132511.2045464-1-tiwai@suse.de>
 <20261206132511.2045464-6-tiwai@suse.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 13:49:47 +0000
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Critical] ALSA: pcm: oss: UAF in snd_pcm_oss_mmap() during unlocked
  transfers
- [High] ALSA: pcm: oss: size_t underflow and OOB in
  snd_pcm_oss_write1()
- [Medium] ALSA: pcm: oss: plugin buffer race during unlocked
  writev3()/readv3()
- [Medium] ALSA: pcm: oss: deadlock in snd_pcm_oss_sync() holding
  params_lock
--

commit 643a5a6f3ff9aed433bba210524398142881f904
Author: Takashi Iwai <tiwai@suse.de>

ALSA: pcm: oss: Temporarily unlock during readv/writev calls

This commit temporarily unlocks runtime->oss.params_lock around
snd_pcm_kernel_writev() in snd_pcm_oss_writev3() and around
snd_pcm_kernel_readv() in snd_pcm_oss_readv3(), matching the temporary
unlock in snd_pcm_oss_write3() and snd_pcm_oss_read3().

> diff --git a/sound/core/oss/pcm_oss.c b/sound/core/oss/pcm_oss.c
> index ee5252fee0920..efcd1ee2b06a7 100644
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

[Severity: Critical]
Can unlocking runtime->oss.params_lock here (and in snd_pcm_oss_readv3())
allow a concurrent snd_pcm_oss_mmap() to free the OSS plugins and
runtime->oss.buffer while bufs and *bufs are still live?

Unlike lock_params(), snd_pcm_oss_mmap() never checks runtime->oss.rw_ref.
Since commit "ALSA: pcm: oss: Change runtime->access properly on mmapping",
snd_pcm_oss_mmap() unconditionally sets runtime->oss.params =3D 1 and calls
snd_pcm_oss_change_params_locked(substream, true), which frees
runtime->oss.buffer and all struct snd_pcm_plugin objects (including
plugin->extra_data and plugin->buf) via snd_pcm_oss_release_buffers() on
error or during reconfiguration:

CPU0                                  CPU1
snd_pcm_oss_write1()
  atomic_inc(&runtime->oss.rw_ref)
  mutex_lock(&params_lock)
  ... -> io_playback_transfer()
    bufs =3D plugin->extra_data
    snd_pcm_oss_writev3(..., bufs)
      mutex_unlock(&params_lock)
                                      snd_pcm_oss_mmap()
                                        mutex_trylock(&params_lock)
                                        snd_pcm_oss_change_params_locked()
                                          snd_pcm_oss_release_buffers()
                                            /* frees plugins & buffer */
      snd_pcm_kernel_writev(..., bufs)
        noninterleaved_copy()         <-- use-after-free on bufs / *bufs

This already affects snd_pcm_oss_write3() and snd_pcm_oss_read3() on
interleaved mmap-capable devices, and this patch extends the same race to
snd_pcm_oss_writev3() and snd_pcm_oss_readv3() on drivers such as
fsl_qmc_audio that advertise SNDRV_PCM_INFO_MMAP_VALID and
SNDRV_PCM_INFO_INTERLEAVED while constraining access to non-interleaved.
On capture, snd_pcm_plug_read_transfer() also invokes freed
plugin->client_channels and plugin->transfer function pointers, and
snd_pcm_oss_read2() copies freed runtime->oss.buffer to userspace.

Checking atomic_read(&runtime->oss.rw_ref) under runtime->oss.params_lock
in snd_pcm_oss_mmap() and returning -EBUSY when streaming I/O is active
would prevent this.

[Severity: High]
Can dropping runtime->oss.params_lock in snd_pcm_oss_writev3() leave
runtime->oss.period_ptr greater than runtime->oss.buffer_used and cause a
size_t underflow in snd_pcm_oss_write1()?

When snd_pcm_oss_writev3() releases params_lock during a partial transfer,
another thread can acquire params_lock and reset buffer_used and
period_ptr to 0 (via SNDCTL_DSP_RESET followed by SNDCTL_DSP_POST, or a
concurrent write() completing the period):

CPU0                                  CPU1
snd_pcm_oss_write1()
  snd_pcm_oss_write2(...)
    snd_pcm_oss_writev3()
      mutex_unlock(&params_lock)
      snd_pcm_kernel_writev()
                                      snd_pcm_oss_reset()
                                        mutex_lock(&params_lock)
                                        buffer_used =3D 0; period_ptr =3D 0;
                                        mutex_unlock(&params_lock)
                                      snd_pcm_oss_post() /* prepare =3D 0 */
      mutex_lock(&params_lock)
  /* returns partial tmp > 0 */
  period_ptr =3D (0 + tmp) % period_bytes
  /* period_ptr > buffer_used (0) */

next write() with partialfrag:
  buffer_used - period_ptr            <-- size_t underflow -> OOB copy

With substream->oss.setup.partialfrag enabled, the next small write()
passes the underflowed runtime->oss.buffer_used - runtime->oss.period_ptr
into snd_pcm_oss_write2() -> copy_transfer() -> snd_pcm_area_copy(),
reading out-of-bounds past runtime->oss.buffer and overflowing
plugin->buf.

[Severity: Medium]
Can concurrent read(), write(), or SNDCTL_DSP_SYNC callers on the same OSS
file descriptor race on plugin->extra_data and plugin->buf once
runtime->oss.params_lock is dropped here and in snd_pcm_oss_readv3()?

io_playback_transfer() and io_capture_transfer() pass the single
per-substream plugin->extra_data array as bufs, with entries pointing into
plugin->buf or runtime->oss.buffer.  Because VFS does not serialize
character device read/write calls and params_lock was the only lock
protecting the plugin pipeline, a second thread can overwrite
plugin->extra_data[] and plugin->buf while the first thread is inside
noninterleaved_copy().

Besides corrupting the shared plugin buffers, noninterleaved_copy() reads
*bufs twice without READ_ONCE(), so a concurrent thread clearing a
disabled channel slot can pass a NULL-based pointer to do_transfer().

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
Does snd_pcm_oss_sync() also need to release runtime->oss.params_lock
before calling snd_pcm_lib_write() and snd_pcm_lib_writev()?

sound/core/oss/pcm_oss.c:snd_pcm_oss_sync() {
	...
		if (size > 0) {
			size =3D runtime->period_size - size;
			if (runtime->access =3D=3D SNDRV_PCM_ACCESS_RW_INTERLEAVED)
				snd_pcm_lib_write(substream, NULL, size);
			else if (runtime->access =3D=3D SNDRV_PCM_ACCESS_RW_NONINTERLEAVED)
				snd_pcm_lib_writev(substream, NULL, size);
		}
unlock:
		mutex_unlock(&runtime->oss.params_lock);
}

After commit "ALSA: pcm: oss: Fix races at preparing substreams" moved
SNDRV_PCM_IOCTL_START and SNDRV_PCM_IOCTL_DROP under params_lock in
snd_pcm_oss_reset(), snd_pcm_oss_post(), and snd_pcm_oss_set_trigger(),
a full playback buffer in SNDRV_PCM_STATE_PREPARED (for example with
trigger disabled via SNDCTL_DSP_SETTRIGGER) will sleep in wait_for_avail()
while holding params_lock.  This blocks concurrent start, trigger, or
reset ioctls until wait_for_avail() times out or is interrupted.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206132511.2045=
464-1-tiwai@suse.de?part=3D5
