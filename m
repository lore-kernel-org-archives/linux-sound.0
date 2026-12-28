Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798462064;
	b=4Y/rsWQMGblHv2QTypcAmw8YGvHFyECIuFgc0aYLdbbVKi1TXCIRkmoqch8J/zbo6CfZ
	 jEXB8yCnISFIZnWWmU4EKGwUBhBnQNFfY4kfhZ0GXu8aIoUYu4QQaBKWyZdNSzT5zl0K6
	 AdSniiG1OIV3SJC2OOKcdtpwVGoFZVgNiO699ZDpmwnmE40VMCiQ9nO87MIYQVKiEsx8v
	 xjzT0tf6kHbF5A3Tz5j8XAzI72f73/iT21AeAp3o0zOku+Hc73F40HkY5EQUrdA+hGkE1
	 rLeaNHDe9ucAMNob7nEHwUCDj3Fa7+DFupNGRgy3VVvST5pXgeiqGk/8o9XkPdExhmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798462064;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=GHl0mv7WiTrxrc+dMAIbBVwQmnxf8eeVCPhfb5FyLIk=;
	b=zrJyAc90GGMJ0fnz7JKhIH4mWNhzPr3XJwoWwgl6QSrzoOH66jgYmChstt6eOAndAi3a
	 tZXc2Q48ywGqfIHnNtQ5mJfb82Z68f7Smk17cPAZ3RQ3Wfvl2y7ssNr5W8jKW62pJ0vh9
	 BLSRjfZtBbKGGm8UJqR+yuAnC3y27YBT9nLIyZgj1eqyQi+GBzgTlz9LaOODjGFMy0WxN
	 oCm/d2acR+LLtYWNUd4cuM9n4oEKd1epsvqsl88kXFBUPlvvUuklk0PH8qB9Lu8wgjRcc
	 DBMMjOUBND/hEmAYJZXb4ZyzLyWeZqJHGJstTZn/Hres8cUHeV6uJNNRsuO7PkVWaGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aMVl3ByR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9715A606A31F
	for <linux-sound@vger.kernel.org>; Mon, 28 Dec 2026 12:47:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aMVl3ByR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 14BD51F000DA;
	Mon, 28 Dec 2026 12:47:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798462064;
	bh=GHl0mv7WiTrxrc+dMAIbBVwQmnxf8eeVCPhfb5FyLIk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aMVl3ByRbumsQpegUVovKykAdwnAblM2hhcIKP5rlddM3gLLypoQlzq15CF3abb/Q
	 gF1agZgsV8GawKyausvhXgTWofdO0Rgk85G6c4diieAok/gy8uRf1Sbui8wWRzf4S5
	 AoQNkiCbxlwF1VTOAuO93Vq9vV75cvn/+GAbQIElm/qAxXDCdmpINo3yo3q529yj3J
	 YDqdKI+AB9Zq6SMc6mTdwtuzR+FVywGlz9IH4UjTQ6GQmTGx/e/yHkP9rDNVAQEyNG
	 RBjCfi8lW71is39aPn5XinrEDNKVPtFP8TQG2aCE0AbdLv1D8et4LC0GOEJNhIZi6i
	 /cLq8wUN8mv+Q==
Message-ID: <sashiko-outbox-290386@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ALSA: rawmidi: Publish output only after copying user
 data
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?R2llZHJpdXMgVHJhaW5hdmnEjWl1cw==?= <giedrius@blokas.io>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261228123101.1719172-1-giedrius@blokas.io>
References: <20261228123101.1719172-1-giedrius@blokas.io>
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
Date: Mon, 28 Dec 2026 12:47:43 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Medium] ALSA: rawmidi: unconditional vmemdup_user() adds -ENOMEM on
  non-append writes
- [Medium] ALSA: rawmidi: unlocked staging makes blocking append write
  return -EAGAIN
- [Medium] ALSA: rawmidi: unlocked staging makes O_NONBLOCK write return
  0 not -EAGAIN
- [Medium] ALSA: rawmidi: per-chunk vmemdup_user() alloc in
  snd_rawmidi_write_user()
- [Medium] ALSA: rawmidi: IRQ-off spinlock held across 1 MiB memcpy() on
  user writes
- [Medium] ALSA: rawmidi: unserialized unaccounted vmemdup_user() in
  snd_rawmidi_write()
- [Low] ALSA: rawmidi: missing Fixes trailer for commit 81f577542af1
--

commit b40c2aa3609067c5fdc1ddbefb25ef06487d8171
Author: Giedrius Trainavi=C4=8Dius <giedrius@blokas.io>

> ALSA: rawmidi: Publish output only after copying user data
>
> A driver polling the output ring can consume stale bytes while
> snd_rawmidi_kernel_write1() drops the lock for copy_from_user().
> The write has already advanced appl_ptr and reduced avail.
>
> In a DIN MIDI loopback test, four corrupted bytes matched data written
> exactly 16384 bytes earlier, one full traversal of the RawMIDI output
> ring (PAGE_SIZE on the test system). The Pisound driver requests four
> bytes per call to snd_rawmidi_transmit_peek().
>
> Stage the user data before publishing it through the locked kernel
> write path. Limit staging to available space and keep append writes
> atomic. Short writes use a stack buffer. A copy fault leaves the ring
> unchanged for that chunk.
>
> Signed-off-by: Giedrius Trainavi=C4=8Dius <giedrius@blokas.io>

[Severity: Low]
This fixes the stale-byte publication race introduced when appl_ptr and
avail updates were moved ahead of copy_from_user() in commit
81f577542af1 ("ALSA: rawmidi: Fix race at copying & updating the
position").  Should this include:

  Fixes: 81f577542af1 ("ALSA: rawmidi: Fix race at copying & updating the p=
osition")

> diff --git a/sound/core/rawmidi.c b/sound/core/rawmidi.c
> index 630d9fc8e9da0..5983748729cd9 100644
> --- a/sound/core/rawmidi.c
> +++ b/sound/core/rawmidi.c

[ ... ]

> @@ -1602,48 +1598,53 @@ static long snd_rawmidi_kernel_write1(struct snd_=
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
Does running this memcpy() under spin_lock_irqsave(&substream->lock,
flags) hold interrupts off for too long on large userspace writes?

Previously, userspace writes released substream->lock and re-enabled
local IRQs before copying data into runtime->buffer.  Now a write can
pass up to runtime->buffer_size (configurable up to 1 MiB via
SNDRV_RAWMIDI_IOCTL_PARAMS) into a single locked memcpy(), potentially
across vmalloc-backed buffers.  Hardirq transmit handlers such as
snd_mpu401_uart_output_write() -> snd_rawmidi_transmit_peek() contend on
substream->lock and will spin with IRQs disabled until the copy finishes.

For non-append streams, looping in bounded 256-byte chunks inside
snd_rawmidi_write_user() would avoid holding IRQs off across large
copies.

[ ... ]

> +static long snd_rawmidi_write_user(struct snd_rawmidi_substream *substre=
am,
> +				   const unsigned char __user *buf, size_t count)
>  {
> -	return snd_rawmidi_kernel_write1(substream, NULL, buf, count);
> +	unsigned char tmp[256];
> +	void *data;
> +	long ret;
> +
> +	if (count <=3D sizeof(tmp)) {
> +		if (copy_from_user(tmp, buf, count))
> +			return -EFAULT;
> +		return snd_rawmidi_kernel_write(substream, tmp, count);
> +	}
> +
> +	data =3D vmemdup_user(buf, count);
> +	if (IS_ERR(data))
> +		return PTR_ERR(data);
> +	ret =3D snd_rawmidi_kernel_write(substream, data, count);
> +	kvfree(data);
> +	return ret;
>  }

[Severity: Medium]
Can this unconditional vmemdup_user() introduce -ENOMEM failures on
normal non-append writes larger than 256 bytes?

Before this patch, snd_rawmidi_write() copied directly into the
pre-allocated runtime->buffer and performed no dynamic allocations, so
writing to an opened stream could never fail with -ENOMEM.  Staging the
full chunk at once is only needed when substream->append is set;
non-append writes could loop using the 256-byte stack buffer and remain
allocation-free.

[Severity: Medium]
Is the per-chunk vmemdup_user() and kvfree() path acceptable for
sustained writes larger than 256 bytes, such as SysEx dumps or bulk UMP
transfers?

Every chunk above 256 bytes now performs a GFP_USER allocation (exposing
audio threads to direct reclaim), copies the payload twice, and frees
the buffer.  When runtime->buffer_size is configured above PAGE_SIZE (up
to 1 MiB), __kvmalloc_node_noprof() falls back to vmalloc, so kvfree()
runs vfree() with vmap teardown and cross-CPU TLB flushes on each chunk.

[Severity: Medium]
Can concurrent writers on a single RawMIDI fd use vmemdup_user() to pin
large amounts of unaccounted kernel memory?

snd_rawmidi_open() calls stream_open(), which clears FMODE_ATOMIC_POS so
VFS does not serialize concurrent write() calls with f_pos_lock.  Because
snd_rawmidi_write() drops substream->lock without reserving ring space,
N threads writing to a stream resized to 1 MiB via
SNDRV_RAWMIDI_IOCTL_PARAMS can all snapshot chunk =3D=3D 1 MiB and stall
inside copy_from_user() in vmemdup_user().  vmemdup_user() allocates
from user_buckets with GFP_USER (neither sets __GFP_ACCOUNT or
SLAB_ACCOUNT), allowing an unprivileged user with RawMIDI write access
to pin N * 1 MiB outside memcg limits.

Capping non-append chunks to the stack buffer and using __GFP_ACCOUNT
(or serializing large append staging) would prevent this amplification.

[ ... ]

> @@ -1681,8 +1682,9 @@ static ssize_t snd_rawmidi_write(struct file *file,=
 const char __user *buf,
>  				return result > 0 ? result : -EIO;
>  			}
>  		}
> +		chunk =3D min(count, runtime->avail);
>  		spin_unlock_irq(&substream->lock);
> -		count1 =3D snd_rawmidi_kernel_write1(substream, buf, NULL, count);
> +		count1 =3D snd_rawmidi_write_user(substream, buf, chunk);
>  		if (count1 < 0)
>  			return result > 0 ? result : count1;
>  		result +=3D count1;

[Severity: Medium]
Can a blocking append write spuriously return -EAGAIN when another
writer consumes ring space during unlocked staging?

Blocking append writes are reachable via OSS emulation (maj =3D=3D
SOUND_MAJOR sets SNDRV_RAWMIDI_LFLG_APPEND without requiring O_NONBLOCK)
or by clearing O_NONBLOCK with fcntl(F_SETFL).

CPU0 (blocking append)            CPU1 (concurrent writer)
snd_rawmidi_write()
  spin_lock_irq(&substream->lock)
  snd_rawmidi_ready_append() -> 1
  chunk =3D min(count, avail)
  spin_unlock_irq(&substream->lock)
  snd_rawmidi_write_user()
    copy_from_user()
                                  snd_rawmidi_write()
                                    ... consumes ring space ...
    snd_rawmidi_kernel_write()
      runtime->avail < count
      return -EAGAIN              <-- returned to blocking caller

Because snd_rawmidi_write() immediately returns count1 when count1 < 0,
the blocking caller gets -EAGAIN instead of looping back to wait for
space.

[Severity: Medium]
Can a non-blocking write on a non-append stream return 0 instead of
-EAGAIN when a concurrent writer fills the ring during staging?

Because stream_open() clears FMODE_ATOMIC_POS, two threads writing to
the same fd can race here:

CPU0 (O_NONBLOCK, result =3D=3D 0)    CPU1 (concurrent writer)
snd_rawmidi_write()
  spin_lock_irq(&substream->lock)
  chunk =3D min(count, avail)
  spin_unlock_irq(&substream->lock)
  snd_rawmidi_write_user()
    copy_from_user()
                                  snd_rawmidi_write()
                                    ... fills ring (avail =3D 0) ...
    snd_rawmidi_kernel_write()
      avail =3D=3D 0 -> return 0
  count1 =3D=3D 0, O_NONBLOCK -> break
  return 0                        <-- should be -EAGAIN

With count1 =3D=3D 0 and result =3D=3D 0, the O_NONBLOCK check breaks out o=
f the
loop and returns 0 to userspace instead of -EAGAIN (or enters the
blocking O_DSYNC drain loop if O_DSYNC is also set).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228123101.1719=
172-1-giedrius@blokas.io?part=3D1
