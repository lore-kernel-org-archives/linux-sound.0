Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.229.5
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797856917;
	b=OOnsndaz3RzkFjWzOeO0vR0BFof4Y7U1nMJ10HKmMTv3XIebJnSpDFCZbYwkQq5X7hly
	 Xqoy2Vw2bTgKOnOt2nIS4L+8ZCABGQnpMqE0OvedeKgOji+6+MsTP3saAvxjXIt2H5uwk
	 rvZcZaVtibYNiF8jw783XqEQids7CWD50tKBt4z8gGYso6frlnY/khy1aV4ZYgWNHTpql
	 m86ZNsE4JxFLAAVAqwBNiif5Z5OBdB3GZQBiS+zpUF/Rg3EEhO81Ryq1mZihue1clKza7
	 fzygE8xyvjcwTaEf905KA6IBI+Rf6l+JirgHWbOBtWD08T7sdY0SCYzJ15ajqCBWDyw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797856917;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=5ZXTpRBYm9KvuKE7u1/nD4vwJoj5t8QbWhQAK4fGHqA=;
	b=w2nu6STrSyGwXJTJp9b/H/RbRIbzJR7m5PRfevqM3xmJmRzndx0rsieiyK0darMbBSY2
	 1AiqPCykvw2GayARZFNwC+lSjGFOLWCbh4tnCoyH7WzbKFsjjUAlt9FDLKH0ijY5htZs1
	 CmdQHFgsEEeSNP1MsStgTfwIKEASUL2m92JPVbLouGfKsjm71tZn25u6wABUCxAvEzYG6
	 1YFSVCsx8ticjhUMLN+Wdv0J/JYvh3omrmPUaGVpU7sxJG+8ErkRCNuzme/0+r1XeGLW1
	 +tTmtqtXrSyTmRR+VBNOkGYeDQjuW1X3QRQHPJJqsDvaStFeQ3caJ91nyajY2HVbryA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NV7aZszR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.229.5
Received: from mail-dy2-f5.google.com (mail-dy2-f5.google.com [74.125.229.5])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8BC5606A31A
	for <linux-sound@vger.kernel.org>; Mon, 21 Dec 2026 12:41:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8BC5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NV7aZszR
Received: by mail-dy2-f5.google.com with SMTP id 5a478bee46e88-38ac0bf9bbfso381765eec.0
        for <linux-sound@vger.kernel.org>; Mon, 21 Dec 2026 04:41:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797856916; cv=none;
        d=google.com; s=arc-20260327;
        b=pbvz+4WSS9v0Y3GSz83xFXvdpDxlsEIMC93at/SRIF4tBR3QR2iT0XNVzsbsnrzppI
         q6JIxNzkhjpIJ1IjaqSqyFGQhmY2bHxkdsS81Ne+rZrnt/a0ZKv/7D/WC6/cUH3HQwer
         RCluzbYzwf7QodAfOSfMmzmFcR3StCOYMj5XsxGqQu4Bm7ea9UmQOE2D00Bq7MIfT0xo
         hX3GNGM5qEohfmvV1lwjY5u6ypGnwU1o3YA4ViW5mG0hS9DdmFSz8oOi7LII5MzMr6In
         zF1JcwvQBBVKRKYk1j7j4SggEko3DYDbIWB+y2Pu84qvAjMIK2jF1OtffFEG5volyecQ
         qt0w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=5ZXTpRBYm9KvuKE7u1/nD4vwJoj5t8QbWhQAK4fGHqA=;
        fh=DWFRGUKoHxHIZ4YAkKXezr+cIfkbeNBsSkgYV/LJc9o=;
        b=CeuzKGTB2lRw7TzrNc0C9wMAGsthrTOtmIo8NgcseYa3QO6doi9c/LVrj35O5x8WuH
         YfqWyjkaKj40O+CkRK2hMNfk98S4i01UYDrbDESlKpvCF1nGOmm43LX6Y+w7Ae3/ZGJS
         549cS5KzkGxsNI2mETdPHhh3lWp2/MXjE9QxAjnG7/WXHWds4kZFSPqm91l2CSGZ1e4c
         mXmMHMGhJ11Lqhr2zZl7g4hCLDpUC0zjVuvirdvhjL/9claSIWkYYAWs+R0BltpQzVdG
         Ibu7oJDiF7ZXPqHYkOMAvqx1GnP0lwtrfoxrOn9CweNrXn0HKSGyWkxfR6/zgA1/t8/G
         28Cg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797856916; x=1798461716; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5ZXTpRBYm9KvuKE7u1/nD4vwJoj5t8QbWhQAK4fGHqA=;
        b=NV7aZszR95XZ/dSu7Ny4YhgXSyNIREUUwbzevtUD/D1DwmQOr2E4zle9F2h2+2ecDB
         /cN1DtvWOzRALeg2+G4b+RsQr7FzYhmm5p6072h/54tkPnDdL9FPp5+HIMM3f9FjYspU
         Z6WsEbney6V1zLm6paFu5qPzgGy18Kt+0j2hFQ7PYBiyn8+ps1pFiyl5053Wrin1yzZV
         XWPz/B2YwvkuHQNJGbQdicFZwX0Rqy3yS/lFzKJnYPVpsTjzkfmsAbbuODxJI8s93g5W
         +P4fXz7v6ioIV7FT0i6/ztlQRpt3bGGNABC6eCoqaUDyz9dXmIaNvPvBGRn7eHhV8koa
         Hm3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797856916; x=1798461716;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=5ZXTpRBYm9KvuKE7u1/nD4vwJoj5t8QbWhQAK4fGHqA=;
        b=DFZFlRf96MaJ612C1vYurg771ggLfAQUd6zL2PBXss3Nw6o4hgaWhMUw5qXnrlLsNR
         xwU7B9z9fXXks0mVkNb4U+1hndMttnSNgYvs5DHo+qfntj/99mgwGKz2Aw4WVogMiSeo
         DM3w3k3wlq/UNrY1FKw0PKD2lcoLP9DNnX6kfZR9DbM9hebd4aWFES84m4PtN9i31H9Y
         MnKLLapfh9vFUn6KyxXyFZEkdObpS/7fCoah64rd3YrgT2LbpgQ1O//dVr2MmOTuzJPX
         vOC2GHbIBpTlBKjCHHuNWnOqlWBD5DyWwyImAYOcvxdK9/4D+7YYDQ/Ob5Acv3nOwIBe
         N/3g==
X-Gm-Message-State: AB4q+uFHUaYtraQFdyh5CBJdycaXqNea4moOY5f7mtMyGt/HhjrdNDWu
	Yz4S6LP7VSE4txVLashWN/DytWFskREVtoFo60EN3cT1Yj48KmvRwqMlQIEUykfJKJmb5GQzi8X
	LXDIvqubMzY74M4xVZs6Uy6A+LlYQ3nUVcXJAg4k=
X-Gm-Gg: AZFdTZeg06MvcbhTLuDnrBngNBdatEchF6kIqQzSEO8XTNfPT9pBRu0z9zr6Wytdsuh
	pZYhAGcbPnfXax35TU3AyKtucdmdk4JqrR/WBG/km4bAStU6j4kMNLtUgKwqPux6tJseEHSfJk9
	xpDKe2q/trF8J9byLCJSe74V7IpN04xRXghQR1vpEDcLFOKgDuTc9fP0fC3LXY2o597YU9N1YOU
	NG+GBzV4oAfvtEsF0ogUZYsJwd8szq4NlpqQnqzo0/XtE+MGOnjbMtC2pEfKThxI7G9zzVh+g3M
	Q41ALt2NGY8TnKtgu37EGK/RVY9kywbe2DYtrw3pK0ZEkfI8P9X4noTEGXaQiX4kUuUjne9MBs8
	iKyMRgjVNyiGo9jr10iAflK7A4K+4xbejNV1ngfkGl20TKtWElIYa5bdQ
X-Received: by 2002:a05:7300:6da8:b0:38a:cc6b:bba4 with SMTP id
 5a478bee46e88-38acc6bbd10mr1325034eec.26.1797856915710; Mon, 21 Dec 2026
 04:41:55 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 21 Dec 2026 07:41:55 -0500
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: bobodcf@gmail.com
Date: Mon, 21 Dec 2026 07:41:55 -0500
X-Gm-Features: Aa3M54oJXz7jL7pak0yiAAWYJsHVOmwx_7UZswC8hJ_Uu4MyO5B8mrj2eAgP1SU
Message-ID: <CAOvpnj8nB7sYR_EFw2Oc_h3RVY6s2trNY5_UePqmM3yw2eCT7Q@mail.gmail.com>
Subject: [BUG] ALSA: rawmidi: Intermittent SysEx corruption on USB MIDI output
To: linux-sound@vger.kernel.org
Cc: Takashi Iwai <tiwai@suse.com>, Jaroslav Kysela <perex@perex.cz>
Content-Type: text/plain; charset="UTF-8"

Hi Takashi, Jaroslav, and ALSA maintainers,

I've been seeing intermittent SysEx corruption on USB MIDI 1.0 with a
single writer. Every RawMIDI write returns the full requested count,
yet usbmon already shows altered bytes in the bulk OUT submissions,
and the gadget input always matches the decoded USB-MIDI packets.

Test setup and results
----------------------

This was tested in a 3-vCPU QEMU guest running Ubuntu 7.0.0-14-generic
(x86-64) and alsa-lib 1.2.15.3, with a USB/IP loopback connecting
snd-usb-audio to f_midi inside the same guest. I haven't tested a
vanilla mainline kernel yet.

Each batch had eight pairs of 46-byte and 43-byte messages (712 bytes
total). I ran 3,000 batches per configuration, reversing the test order
after a reboot. All RawMIDI modes used SND_RAWMIDI_NONBLOCK with a
4 KiB output buffer. The drain case called snd_rawmidi_drain() after
each write, and the Sequencer case sent direct SysEx events to the same
USB MIDI port.

                          Up to 6 bytes/call     One call/message
                          Bad batches  msg/s    Bad batches  msg/s
  RawMIDI                      70     1675.3         0      3264.6
  ALSA Sequencer                0     1476.2         0      3263.5
  RawMIDI + SND_RAWMIDI_SYNC    1      305.7         0      2425.2
  RawMIDI + drain               0       55.6         0       456.2

A batch is counted as bad if its content or length differed. Rates are
based on round-trip times for matching batches only. With small writes,
the single bad SYNC batch had the expected 712-byte length but altered
data. The SYNC rate also includes an unexplained ~30-second delay in a
separate run. usbmon showed no drops and the gadget reported no input
overruns.

Earlier RawMIDI-only tests on the same kernel hit 54/3,000 bad batches
with small writes and 1/3,000 with whole-message writes. In one 46-byte
message, four bytes changed at offsets 30-33, counting F0 as offset 0.

  RawMIDI write (returned 6)   57 00 28 31 02 1D
  Expected USB OUT             04 57 00 28 04 31 02 1D
  Observed USB OUT             04 00 5F 57 04 00 02 1D
  Gadget input                 00 5F 57 00 02 1D

I also saw mismatches against the intended data in two physical USB
captures, though I don't have write-side traces for those to confirm
it's the same issue.

Possible cause
--------------

Looking at snd_rawmidi_kernel_write1(), the userspace path updates
appl_ptr and avail before dropping the lock for copy_from_user().
The Sequencer bridge goes through snd_rawmidi_kernel_write(), which
copies kernel data while holding the lock. The two paths also differ
in timing, and I haven't traced the actual ordering in the kernel.

Could an active USB MIDI output worker read the newly reserved bytes
before copy_from_user() finishes, or is there some other
synchronization preventing that?

Thanks,
Owen
