Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798326874;
	b=JjiAywiJP1Y7QnbhqXMTbzuGi2QEVvV7tmmzaCr0M8J5ZobLjIdnQ2MqK4sxS87+jI2X
	 pLcb6rFBh6hZFkDYeMVn7/9pVjtvC2XYT6BQNi1AhpL7OcBE+TPJCt18DFYZNFIPTStIf
	 uw5HkHXvAcWSS+vuh10mdMxm6BjP5Yu40GJ+n0yrA0TlewrmLB0tAhDeX/fGI2PZBSnVe
	 MVNZ5PYMPnzWw0MbWE30nQt57FVNQZBPDD3dOVJVqARUC9FNJ+ywc9yeNY+sjgJffrKR3
	 OglgPMsfOtUe6CLxtcN7Lc/PptJWmMQfslOyTwAuqcOdS2h/Qr70pWtAlTaw3rewz9A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798326874;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=A61lffoGOhpUgSnO1mJmDdCJQV4NZp3DIRQdlR40jvU=;
	b=nRWs0U4iigDQWI9nd8gYibGSN0+mDTxlldb777aH5gaOJ6UxEcrqHh1BaG+ZL/JcVIGI
	 FQb9OpOsCDOElfxpt34MeIdjl/eNllYGwiEuVhbGxscwSM+NPkN+k/qi3MorQVyxxMOaX
	 GFGI3LYUsrLEHnm+hgD39hdQn/ydZRyABwlosGciQ+1Dy8DE3XRCy9CGyRYuOqMd2WaQD
	 sZT6mF1kgK6p7GEi8rcRKJ3dunrPJrAJh/upnFRX4QTPkKnzhrSXlp2YylLGS2eUjIps9
	 HwA3npV4EqbfyRySs+FzbSiF5WbM6ZSd/Yt8RzuezdpGA4ROAjU4E1AhLHXFgTsWqaA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w9CRw6q8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBD5D606A31A
	for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 23:14:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBD5D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w9CRw6q8
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f59f770a06so23989875ad.1
        for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 15:14:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798326873; cv=none;
        d=google.com; s=arc-20260327;
        b=T4+wem/FoPwzlIcw6ouk+YVBXYYyEvDmMVykYkXIIQP9HnAsfaUaJcKTGizsWVtmi4
         03g8E/xsBw1pTplIcQaUrOTbqqWqFzp4qXfV6xvuVHnBLcf/ckgqKAFNA4HpYK8/PA/f
         Af3CQMHkWJ7nBFzWisqG2yPlNFvOABrw2n349dD6W96sMdomXB/M2kqJVJnd/r8QoEdM
         wr2P7e7+XUqV1HjAfIELMXhEJQtQty7K+EneqqUjclq5nF4zAwxONYmGfEl5Cotse77z
         M1UWcVPLof7XG38PrHfnwsgvNmf4MPrZZUJ+hjAAWg4XYed08rY7OW7FyJo4+kYTyTUV
         qFkg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=A61lffoGOhpUgSnO1mJmDdCJQV4NZp3DIRQdlR40jvU=;
        fh=aAjySkCCJ0w505SsLN5frkjdB4MN2noKaJ5lPmOKroY=;
        b=QYqOpWa8Y7Wxr2a50NyP14KokekEg8+gG8qevYfDp45tbuIq89lKfDatnW8i9/fU3f
         uo4GVeJhKXMVvbqZAvnL9uxmIAeNpWQGWCliNaaa3EWCLRtvfJFnyix+HRhEr2cH9Iwg
         QJlJ3jMvtE5e5cC/K64/o35iOyryiYbiRjXZVXcpkAkpBwar4KM25D8vQJ4JY78vaALV
         PSkUjzWDv9sUJdyjf1mNivRLp+ErHOCIrpzCksMzeEykdNiGvOa9Kam6rXHotj+RGeH6
         k9ZtBUllqRlE0hclDSnz8W1N02GiG6/dxF/X9sv+cCr4bOscfVI/a6Ebwh3T3AiIi4dD
         iEUA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798326873; x=1798931673; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=A61lffoGOhpUgSnO1mJmDdCJQV4NZp3DIRQdlR40jvU=;
        b=w9CRw6q8VmFcV+HQ8ur/5cvz4w61fXdpXztuJOWHhlkcGz+eW+t9RzhLFy/1ECmqKL
         XAZ2H3G0kIS+JM3z1ufLDVQ8NFh0Pri/BARporY5GBIhemeMTCyCaRFw03rcBcceUyNC
         xChNjzPz+RmYsGf9NFX5qM4ERArjzlUASXX8RiT34+rj7xeazNVmRlAl1CVhvngXKMZE
         Tx3xCtSAIafH6jAdDlMzzE8PVmWhe7nNH2IX+35UwHhWycOllsU4ve3QMVCVpJFpau9U
         817uZk2E/jfI8yXtrWUbqgGoDY/o0sGCwyAi6aCRliNhYCGTncPbkOm/gkZY9MCI5ZUt
         g6FQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798326873; x=1798931673;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=A61lffoGOhpUgSnO1mJmDdCJQV4NZp3DIRQdlR40jvU=;
        b=Gdfth6MMB6roOoCDQNw2Lsu96UFDS8yySFHu3nhzi6zqQLuW1VL8VFJSjwQ5DhyTf7
         FqJoovgUiqHCHmSEKf/E0SrMopeFsgT81Vqqchl+4+6Q2ghKJUFCjzJM4KRbCTA81l2j
         ge6IBFEBYcidLhOwenXEVUutGaXFgcP3GpMeBqZ3JBo0b7DEtbl4Q6JqUnuGvei84gj3
         jn7XFge+yLBQM7CS7my070JMyIvmtWFqKCwWWGU4stKL7N94CtjrTYiyP7kjsVV0g6xe
         MHNBC1vZ9fj1/yDXlqTOu0OTF/4rCVcdMxcozNob1njSyuSwjpGf10GbhxD971nEQffr
         w5Jg==
X-Gm-Message-State: AB4q+uEbUEf00pKHtg/yTRwQAoubR2tDuNT9TtLmn2CIMrJJibOiIU9W
	bICZ+blVH5xKgQ3YMtZYSKsE80sJla6q2FZgTEKRN0KRkRR9p+BaVY+n0qQVWeAnd9wxJC15fXX
	8rRO8P29yooU1hsTsCMbjx4pZcrr1Sa32Tk1KFUo=
X-Gm-Gg: AZFdTZeu7s/HP4jn9IOO/C0WFc9qEaT37+yZsOMROfVxVORjt3xlxHdrIFZ3MXWkYsh
	mZkE124+7splCV48hYj3ewgMEhrODBx7hL3A08943vp3jGVhbrwt39vwczT0AEq46hbLQnUEyFy
	TZuqfcei8UqzWcYU991c+JTELLQJ28eB/COpTpF4liLhf1IW25Pydssxf7YLT7qDS/PX0j0Leov
	KLvOufSOA7FbRZF76lR5T4CX+JFDmUhxPiX1Td5cV4coeO35IX6qbSAuZ74x3X6ebb0hTnRnJe+
	znn4hEwhIuf1MoV78btIlbPSag0lbRwIC/5zESf5AEadqwS5sWUIIUCDW+S/+Zwb42FMqXzcqwP
	4jIDhq8CNQMoxE8wkPaazzWBbiaTlKdU2UCp2z0tY5vEp8Y4URB1z/ERKUws=
X-Received: by 2002:a17:902:f651:b0:2f7:5749:adb2 with SMTP id
 d9443c01a7336-2f77210f848mr116826095ad.13.1798326873145; Sat, 26 Dec 2026
 15:14:33 -0800 (PST)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: "Don J. Rude" <rudedude@gmail.com>
Date: Sat, 26 Dec 2026 18:14:21 -0500
X-Gm-Features: Aa3M54pY5ehGUFG2fVBQAd9Oq3GxsfooRGWn4MXCIyaBW073rqpUil56MnMHju0
Message-ID: <CAKuZNtMOTsmBXOJ4RJp8vLwoPo8qyU3jTs+-AA+7DUahSM8srA@mail.gmail.com>
Subject: [BUG] ALSA: hda: link-synchronized audio time scales the in-frame
 offset by the stream rate
To: linux-sound@vger.kernel.org
Cc: tiwai@suse.de
Content-Type: text/plain; charset="UTF-8"

Apologies, resend in true plain text mode.

azx_get_sync_time() in sound/hda/common/controller.c adds the
bit clocks inside the current HD-Audio frame as

    (wallclk_cycles * NSEC_PER_SEC) /
        ((HDA_MAX_CYCLE_VALUE + 1) * runtime->rate)

wallclk_cycles is the WALFCC clock-in-frame field, 0..499.
HDA_MAX_CYCLE_VALUE + 1 is 500. Those 500 clocks are one link
frame of the 24 MHz bit clock, which the HDA specification
defines as 1/48000 s at every stream rate. A higher rate puts
more samples in the frame. It does not shorten the frame.

The preceding term, azx_scale64(ll_counter, NSEC_PER_SEC,
runtime->rate), is already correct. The link position counts
stream samples: over a run it tracks the system timestamp to
-0.47 ppm at 48, 96 and 192 kHz. Please do not change that
divisor. Only the wallclk_cycles term is scaled by the wrong
rate. At 48 kHz the two divisors agree and the error is zero.

The same expression was introduced in 2016 by
"ALSA: hda: Add support for link audio time reporting"
and is unchanged in current mainline. On v6.8 it lived in
sound/pci/hda/hda_controller.c. The comment above azx_scale64()
already uses 48000 in its overflow arithmetic.

Suggested change, only the added term:

    *device = ktime_add_ns(*device, (wallclk_cycles * NSEC_PER_SEC) /
                           ((HDA_MAX_CYCLE_VALUE + 1) * 48000));

48 kHz is the link frame rate, including for a 44.1 kHz stream.
I have not measured 44.1 kHz.

Hardware: Intel NUC7i7BNH, Sunrise Point-LP HDA controller,
Realtek ALC283, subsystem 8086:2068. Kernel 6.8.0-163-generic.
The controller advertises SNDRV_PCM_INFO_HAS_LINK_SYNCHRONIZED_ATIME.

Reproduce with any capture that requests
SNDRV_PCM_AUDIO_TSTAMP_TYPE_LINK_SYNCHRONIZED and compares
audio_htstamp with the paired system timestamp. No external
pulse is required. Least-squares residual of the system
timestamp against the audio timestamp:

    rate     driver                         sub-frame scaled by rate/48000
    48000    0 ns RMS, worst 1 ns           0 ns RMS, worst 1 ns
    96000    2836 ns RMS, worst 5234 ns     1 ns RMS, worst 2 ns
    192000   4258 ns RMS, worst 7509 ns     2 ns RMS, worst 4 ns

The rate error was -0.47 ppm in all six fits. The reported
accuracy of 42 ns is the 24 MHz clock. The scaling error is
about a thousand times larger. The driver already discards
reads within 10 cycles of a frame rollover, so the sawtooth
seen here peaks near 7.5 us at 192 kHz rather than the full
15.6 us.

A userspace program can undo it without a kernel change:

    frames = floor(T_aud * rate)
    T_aud' = frames/rate + (T_aud - frames/rate) * rate/48000

That is what we do locally. Applications that trust
audio_htstamp above 48 kHz still see the error.
