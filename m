Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798164747;
	b=KCXWhfwPSOEz0MH9T1M9w4FSXmuJaXisqBXfYwlOuiCZrgoE3d3mikwRLT+MUaq6TiQw
	 agmm1BllmuP7OYQmV4abaqSTsspfcb3mwxuKSvaOnTyBDgsP8pmvyJWON1s5qByU0FVN5
	 fqi/MgdIHLQNoCtDtRmeMOlHPPmEWrGEZtxfQJ8KJKdrC7NegRagDxrabaSWWGFL6IooZ
	 vtg62Ft9EREKIBNcsKAseEWM+Asrg5C663JQXKZG/zMwyROGRQ4mvwoZ6n4NgKZkVrE6Y
	 nDbv2jOzraltEVfK+m0bhg0AR0ykr0T5iBLiaOYPPtMMYKDoRi73RzRnk0IsvrQExFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798164747;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9XqGgQG1lAQ/QD4M0c7Pxbk5Ho2B2mE26Rf+Ku6atEE=;
	b=EuNZXP4BD7/h6pn6SA2gx9Wjcx8AS/+6cS6AVWDRBoJ2BJlTofIs3ryt9smupk+MGjcQ
	 Fiu6pWkRGOURzUpdMADQv6XiwSjgr9sNIpZLOp4fH7jvTI8uOixvOgT7tL3RupoGg0LRZ
	 kN+3R+LixxFoCQrOsQ98IdQBCRG4U7IBETbHFc6yTCWtt5daxG3aTv69IC+Q95sltwId9
	 fWqsfJUzRzhlkvyIl7MXvLcGVOC9pKTEwsiShXAZjuiOfqgfy2be/SdQrwb3rzink98j0
	 +dPeXBmASl8KrNOviqXqMPEV2t9CTtYZLgA9UTaubdYALx2VgJzvF7OGCCKC6WUcxrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GorCWATM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F174606A31A
	for <linux-sound@vger.kernel.org>; Fri, 25 Dec 2026 02:12:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GorCWATM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 56A701F000D9;
	Fri, 25 Dec 2026 02:12:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798164747;
	bh=9XqGgQG1lAQ/QD4M0c7Pxbk5Ho2B2mE26Rf+Ku6atEE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GorCWATMaCvwzHKoHC66WLGTfuWd6UDwwv+40tmhqyOYo8UwwlPXDYJbxzq545+my
	 YnnJzal3m4npI0tKzQuL/dUPJTi9nZHFOwL6jM49TbEyBeymSzFqXaMBm9HmpaETXV
	 RFJSR90loYDDEIdKyCtZ+UtABtmOkpedzAZViqW0HWZ27gHBaDkifHhHMY3KvUqMYi
	 2pjCWrZJwLQn73/ucQHKLWom3NBXThzCZbQUc/YABHa/ZgyAnC1wY7Vc6giJswbOLn
	 5wuGkRcHtYxkqKKY57LZDJa+f/TvebWBmEBNI8JzsOxkVWlknMnfhR7cp2WNZukWm6
	 zLmG2d+fP/pOQ==
Message-ID: <sashiko-outbox-287850@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ALSA: rawmidi: Don't send data before it is copied from
 user space
Reply-To: sashiko-reviews@lists.linux.dev
To: "Danish Khateeb" <danishkhateeb03@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261225020056.40918-1-danishkhateeb03@gmail.com>
References: <20261225020056.40918-1-danishkhateeb03@gmail.com>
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
Date: Fri, 25 Dec 2026 02:12:26 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] ALSA: rawmidi: per-write vmemdup_user() adds -ENOMEM and copy
  overhead
- [Medium] ALSA: rawmidi: concurrent write() pins unaccounted 1 MiB
  vmalloc buffers
- [Medium] ALSA: rawmidi: vmemdup_user() TOCTOU breaks append and
  O_NONBLOCK write()
- [Medium] ALSA: rawmidi: IRQ-disabled substream->lock held across 1 MiB
  memcpy()
--

commit ef28b25ed003678f1d9f23c707244170df47d2c1
Author: Danish Khateeb <danishkhateeb03@gmail.com>

ALSA: rawmidi: Don't send data before it is copied from user space

This commit removes direct user-space copying from
snd_rawmidi_kernel_write1() and instead copies user data into a temporary
buffer with vmemdup_user() in snd_rawmidi_write() before copying it into
runtime->buffer under substream->lock.

> diff --git a/sound/core/rawmidi.c b/sound/core/rawmidi.c
> index 630d9fc8e9da0..88a4b80cc679e 100644
> --- a/sound/core/rawmidi.c
> +++ b/sound/core/rawmidi.c

[ ... ]

> @@ -1602,42 +1598,19 @@ static long snd_rawmidi_kernel_write1(struct snd_=
rawmidi_substream *substream,
>  		if (count1 > (long)runtime->avail)
>  			count1 =3D runtime->avail;
> =20
> -		/* update runtime->appl_ptr before unlocking for userbuf */
> -		appl_ptr =3D runtime->appl_ptr;
> +		memcpy(runtime->buffer + runtime->appl_ptr, buf + result, count1);
>  		runtime->appl_ptr +=3D count1;
>  		runtime->appl_ptr %=3D runtime->buffer_size;
>  		runtime->avail -=3D count1;

[Severity: Medium]
Can this hold substream->lock with local interrupts disabled across a
memcpy() of up to 1 MiB?

resize_runtime_buffer() allows runtime->buffer_size up to 1 MiB, and
snd_rawmidi_write() now passes up to runtime->avail directly into this
critical section.  Previously, user-space writes dropped substream->lock
before copying.

Copying up to 1 MiB between two vmalloc-backed buffers with IRQs disabled
causes local interrupt latency spikes and stalls hardware TX paths, such as
snd_rawmidi_transmit() in snd_usbmidi_standard_output(), spinning on
substream->lock on other CPUs.

Chunking non-append writes into small bounded slices would cap the
IRQ-disabled lock hold time.

[ ... ]

> @@ -1681,8 +1655,15 @@ static ssize_t snd_rawmidi_write(struct file *file=
, const char __user *buf,
>  				return result > 0 ? result : -EIO;
>  			}
>  		}
> +		count1 =3D min(count, runtime->avail);
>  		spin_unlock_irq(&substream->lock);
> -		count1 =3D snd_rawmidi_kernel_write1(substream, buf, NULL, count);
> +
> +		/* data in runtime->buffer can be sent at any time */
> +		kbuf =3D vmemdup_user(buf, count1);
> +		if (IS_ERR(kbuf))
> +			return result > 0 ? result : PTR_ERR(kbuf);

[Severity: Medium]
Does calling vmemdup_user() on every write() iteration introduce a new
-ENOMEM failure mode and unnecessary allocation overhead on the common
path?

Previously, snd_rawmidi_write() copied directly into the pre-allocated
runtime->buffer with a single copy and no dynamic allocations.  Now every
write allocates and frees a temporary buffer of up to 1 MiB and copies the
payload twice.

Because vmemdup_user() allocates with GFP_USER, small real-time MIDI writes
can stall in direct reclaim, while writes larger than PAGE_SIZE fall back
to vmalloc and incur vmap locking and vfree() TLB shootdowns.

Copying through a small fixed stack buffer in chunks for non-append and
small append writes would avoid dynamic allocation on the common path.

[Severity: Medium]
Could concurrent writers pin unbounded unaccounted kernel memory across
blocking copy_from_user() faults?

Because snd_rawmidi_open() uses stream_open(), VFS does not serialize
concurrent write() calls on the same fd.  After raising runtime->buffer_size
to 1 MiB via SNDRV_RAWMIDI_IOCTL_PARAMS, multiple threads can each snapshot
unreserved runtime->avail and call vmemdup_user().

vmemdup_user() allocates the full buffer with GFP_USER (without
__GFP_ACCOUNT) before calling copy_from_user().  Stalling the fault with a
FUSE mapping lets each thread pin 1 MiB of unaccounted vmalloc memory,
bypassing memcg limits and risking vmalloc exhaustion on 32-bit systems.

> +		count1 =3D snd_rawmidi_kernel_write(substream, kbuf, count1);
> +		kvfree(kbuf);
>  		if (count1 < 0)
>  			return result > 0 ? result : count1;
>  		result +=3D count1;

[Severity: Medium]
If another thread modifies runtime->avail while vmemdup_user() sleeps
without substream->lock or runtime->buffer_ref, can that break blocking
append and O_NONBLOCK writes?

CPU0                              CPU1
snd_rawmidi_write()
  spin_lock_irq(&substream->lock)
  snd_rawmidi_ready_append() -> 1
  count1 =3D min(count, avail)
  spin_unlock_irq(&substream->lock)
  vmemdup_user()  [sleeps]
                                  snd_rawmidi_write()
                                    snd_rawmidi_kernel_write()
                                      runtime->avail -=3D ...
  snd_rawmidi_kernel_write()
    avail < count -> -EAGAIN      <-- returned on blocking write()

Blocking fds can have substream->append set (for example via OSS
/dev/midi* in snd_rawmidi_open()).  If another writer consumes space or
resize_runtime_buffer() shrinks buffer_size during vmemdup_user(),
snd_rawmidi_write() returns -EAGAIN to userspace instead of waiting.

For a non-append O_NONBLOCK write, if another thread sharing the fd drains
runtime->avail to 0 during vmemdup_user(), snd_rawmidi_kernel_write()
returns 0 and the O_NONBLOCK check breaks out returning 0 instead of
-EAGAIN.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225020056.4091=
8-1-danishkhateeb03@gmail.com?part=3D1
