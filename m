Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798849979;
	b=fwXFxWrFnjSNwb88ou0EnYpj5cW9ZO5SoBE9RLwIZ6/KaJxEliwCeru895L6Ng9eFcFt
	 sxGCR5TbqNsmJmMTmaMfpsvgQnCgEC+FuveM8n1xP33GuPSLnES+6ItTVUzb/GN0mrH2v
	 3qrwxNUE0Mr76aGAmdg6V4Ny0a7TvGNxtWWIpE9lDLH/9wYCYK936EHpEMDyf+XnvATeq
	 Cqegbyv2hkV+09uj7zEdav1fK6Gaf4qzdA4ZpBIhIJbw1Jo5OU5Qq29PZm5hSbXva3ceZ
	 krZR5qMnvUx1WLf+YkN/fEO7MNPm4wSwsSmGXVfgfs7pX73caFYGJaVjO5jK6XTzHnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798849979;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:From:To:Cc:Subject:In-Reply-To:References:
	 Content-Type;
	bh=VDZ+G9a8CQKrEdZBOTry0PrYkZiySTPerivQlFYc6G4=;
	b=bRymGxtCB5OSG2iqTPQUmPmL+rqRqq7Vwu54t7fFH44CEC4U5Z6ArfEOEpqTbedufIXO
	 tg7fabXutFpM7VyuqqApeIQRu+rSI3AvxObs+6sP0Es+lUeiPbBvcvq+mtdmzi/8mTzGX
	 OYfCkNEzWKBQRkKUZymIHScd5JPs4BKCeSjDyzG/ybUmz1rP3PQ8xKtTHtYnoSzU3uv88
	 QmOgQiWrXuBuQol77Bw15v2t/MRvUL18rlw3ltnyXvBOsHJCEQxo0hervToET1r27sntd
	 dfSJEGDlQ8x2xR3WsqzerTDJsCzFTA5T8SubmJh3ZqZVmeG/HSB3oX1/sO3hC1OvnRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GrupH3pW;
	arc=none smtp.remote-ip=209.85.219.48
Received: from mail-qv1-f48.google.com (mail-qv1-f48.google.com [209.85.219.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 803C7606A31F
	for <linux-sound@vger.kernel.org>; Sat,  2 Jan 2027 00:32:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 803C7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GrupH3pW
Received: by mail-qv1-f48.google.com with SMTP id 6a1803df08f44-926a49d1ac6so16302196d6.3
        for <linux-sound@vger.kernel.org>; Fri, 01 Jan 2027 16:32:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798849978; x=1799454778; darn=vger.kernel.org;
        h=content-type:references:in-reply-to:subject:cc:to:from:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VDZ+G9a8CQKrEdZBOTry0PrYkZiySTPerivQlFYc6G4=;
        b=GrupH3pW4LIddkhLMd2R/zutMqtNGBhPEA7GcZpe0P16lGTR21R+cjTJ1k+crBnkUF
         +EXnCgpzKVo5Rjy7THKx9b4PvEPA2BRlEgRHj4Ur3eL4TjpzeRU3wOfXLoSIZVIGDRGF
         wyTlrf2uVLw4Kd4fWsQey75euq+CY4iyCLKLdbND9i3QJ1SJiwpMJpRG7OrTGKpBS6do
         m5lE0TIhoUajxl7/+AlPtecwPbcI+e/SnDTzmP8cf2CU/32NrJqpn68YEYkE0IM3p/JG
         JovTfSxK/SYTalqUbYgIolnL0vJi4qqHBLo//sqNQeEwz8Bj89+zjdgb3nkdBYAywE/Q
         TBUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798849978; x=1799454778;
        h=content-type:references:in-reply-to:subject:cc:to:from:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VDZ+G9a8CQKrEdZBOTry0PrYkZiySTPerivQlFYc6G4=;
        b=iix6obUk5uR+Im1W5ebnOI+iYuxwtHIvD39ilacqRyQnpBlvxgEQrZ7KKk8TQIvdLW
         6aMi10oSvlgQINTfk9ZfyHUqW5vgvM0W4wnxNI8ZTbStHCgz6h3+vy8Nt2PBDrjv5HUd
         C9ajFABDg8IcwCuBT/QyE3dOuY7FY76ITnbfZvFehGjLpBl8Vf9dWMB8PuJVJ8TZFLxw
         Z+HcetQtz0bA3rw+6ZPBNe2zPd4qdM1LWrxYMRlbHJlxUutw3ay6P9SnRcjdU9gEEJd4
         8q5A+w5QtfB2TlZZnb8yy3H4bffsXeSH9Cw34WGlfeQhyB97LdneTHqODfGgJ5coDvyT
         4F3w==
X-Forwarded-Encrypted: i=1; AL+hErFlPLUBrq9zfY+rSuaOXnp3o0hFV0eo7F+NeENxBATUvvaCVUTq57/XDoG9owDqm8XODNjqCFi1pCw6MQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHLozNo63oLtuD9CnBENTUCaQpJ4jZqiRyLhSCFyB+UuFgQyusw
	a/5WojmWNSLD9nBb8FS6rMETcf7iFdZvpxbctce126aVA6bwIXSK58wf
X-Gm-Gg: AZFdTZdp4Uuubjtxket6dDj+ymH+CAMOgvjqsH2zmfC/xPgAdaAzst1uAuU/03AWhPb
	mJ7b2baKayaEcJOnix4THSEsYgfbZr0gzihlPTkAEdtLysxCHZwmpq+CNmsO4OfYz81umkFOg7q
	txmu+mvIWyYv4pbOIvd+CZtIvP0zED4hBJLGv24Yvi5dJrLm+zsCoZB0M1WzmhPvUbDMYZ0UDAv
	TiXRhj0JFZylA7p2Z40e+xKtMLviRFGi2BYVCD52/r3jNnTopZFCj0uiaYW1Ax7RzWXq3YB28AZ
	RMtHNj8MBx9oIwExshST3ykCsRnw26xI0+IsiE/U3tkQ9jJ+2BbBoe3xHIg8mCmF8qxU6cJqkwV
	Q0dKzSYFdQkeJFBmnqIpNN2vcBgngMtjVZ1Vr+bObU224rRi/Y/y144JY59qVEhJzs3nIynsWtk
	x+oiBPgm/f8pzrZfydNzGhuKkDpRSeih4gOJUAom1S+NebkoV+2RoUJKUGTH2maYu0QbpjWPHfw
	nk4pyK7Krl3opUo4YSOLweI80mU6j2Fm/cMemFSIS45j4Onhm/d9qWKeP1noKOmgejItiBDfCKu
	7oVrGf4Qs8RE6ktxx1tTZ7cyh30EZh4DOwqylusJfw==
X-Received: by 2002:a05:6214:3201:b0:921:b8ca:a064 with SMTP id 6a1803df08f44-9249fe84831mr622646606d6.47.1798849978381;
        Fri, 01 Jan 2027 16:32:58 -0800 (PST)
Received: from fedora ([74.72.148.79])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92499e66774sm293868416d6.44.2027.01.01.16.32.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 16:32:57 -0800 (PST)
Message-ID: <6b3845b9.9d65e699.142e2.202c@mx.google.com>
Date: Fri, 01 Jan 2027 19:30:26 -0500
From: Chase Fiore <chasefiore@gmail.com>
To: Takashi Iwai <tiwai@suse.de>, Jaroslav Kysela <perex@perex.cz>, linux-sound@vger.kernel.org
Cc: sashiko-reviews@lists.linux.dev, syzbot@kernel.org, syzbot@lists.linux.dev, zzzccc427@gmail.com
Subject: Re: [PATCH] ALSA: pcm: Fix race between non-atomic ops and drain
In-Reply-To: <sashiko-outbox-295091@kernel.org>
References: <0194bfbb-9316-4658-ae48-8fc293c86ecf@mail.kernel.org> <sashiko-outbox-295091@kernel.org>
Content-Type: text/plain; charset=UTF-8
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list

Test results for this patch first, then the two review points.

I ran syzbot's C reproducer on 87b69755cfd3, with syzbot's config minus
debug info, under QEMU/KVM with 4 CPUs and panic_on_warn=1. No delays
were added to the kernel.

- Without the patch: 7 of 7 boots hit "ODEBUG: free active ... hint:
  dummy_hrtimer_callback", 8 to 63 seconds after the reproducer started.
- With the patch: 6 boots of 10 minutes each, about 337,000 reproducer
  runs in total, no reports.

This corrects my comment on the RFC, where I said the reproducer did not
trigger the bug for me. I had built it as a 32-bit binary, and it only
works as a 64-bit one.

I have not tested paused or linked streams, or real hardware.

> Can snd_pcm_drain() still spuriously unpause linked substreams and then fail
> with -EBADFD?

From reading the code, yes, both for linked streams and in the window
after the stream lock is dropped. I have not reproduced it.

It looks much milder than the bug being fixed. snd_pcm_reset() does not
change runtime->state, so the streams are left running with a matching
state, and DRAIN returns an error. In that reset case I don't see a way
to end up with a timer active behind a stopped state.

Takashi, is that acceptable here, or would you prefer the check in
snd_pcm_pre_pause() as well, or no check before the unpause at all?

> Should the Fixes: tag be dropped in favor of Cc: stable@vger.kernel.org?

I asked for that Fixes: tag because this completes acac7b5e0734, but it is
true that acac7b5e0734 did not introduce the race. I'm fine with dropping
it. Cc: stable is only in the mail header at the moment, so it should be
added to the commit message either way.
