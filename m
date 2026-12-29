Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798579513;
	b=qOWeXUbmIVtAFKYZpp6qWbbAJEtlrF964xDkFQT6YQOBiD6kiKjoCiZ7SlaC1sD3Fz63
	 UQkZEbyB1M90v95myxWgq4bEr+Jl4jMYpkpvBI4Rg8iWcRwxqG45X7oo6I8212L2w9J21
	 zmrtnHqUr5Bz4wVXu8FuV2kwEiVoLJ9KWYHevz1D3P5XawO7nglqQddb0CQCuyYPjCdx4
	 CVZekV1ostRJWTMVV7QE8dc8x2C1HBEZicDITMOslIfRjdjf6vajAKJYVldloAEr2+Aib
	 d3mwpo6dF35cXHuvmaUORHrQrh+e6OFT+1p0EK9Tcah8hofJjJbt3fYZgZ4/tx2yIOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798579513;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hhkbgApY2D8nFievO18B4uE/dTD2xYZ+RFcs9WbfKfM=;
	b=m+oRmsNWCWJkr1jtTNLO6lRgF5piQunVXbCMLf6NN1PcfzhZXcdqRtQX8lzPhz98H2Q/
	 nR6zadwo6bxNIcgpknv9MMSugxCXinIgB6M9gecq/vW0/9hhabcGo4JdVIeezsNCkEQ0L
	 MQJxGsE8Y0SJVn8HncISIGJsouX8SnKh/xNpHizg3VM5DCHz5Kybn+9E9XRxrz5RN0hxm
	 cYHsee+GlkUxwOTxvBvVkuZhhLe9sJLYJ4iJ5s0Yio9YAm90Flj/3FIBPoWx92LTu6N67
	 VYgl6Tq0tgPbkLMNa/gDx82jv8P4xxXozk8qHy0FSVkpZ6DkhtwHiF1lq0k5WgACJkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DQqvraPl;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3F6A606A335
	for <linux-sound@vger.kernel.org>; Tue, 29 Dec 2026 21:25:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3F6A606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DQqvraPl
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bcb9d0f8c0so47484865e9.0
        for <linux-sound@vger.kernel.org>; Tue, 29 Dec 2026 13:25:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798579511; x=1799184311; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hhkbgApY2D8nFievO18B4uE/dTD2xYZ+RFcs9WbfKfM=;
        b=DQqvraPlA3LSBM7Y0oPNuuh8hkZfd5pAO98LgMenDzmGm/gE7KfzikVr8zhQ4X0RcB
         Uh8Iq6iiKeuNKm998ti6nt7L2F0SdeVjZlZm33+4rUsX1mCN0j4J5ISh9IvqZkpVT8n6
         N17cykGCeWssWUtJGyuUl0YsEFlbW7C2lH6xpyRKEXKfZ+/M2X+d32Rf9Czjutx3rV/E
         xYrrlMbgcO4JXcmAFkGVvwXLAbh3suiIUp+WdiS4wiFODiwsB2SPJfaY4uzMqLa/lahI
         99fF8VjO8WZfrLERoBrIUOUetZYNaqHbKdCE70oS1TJKfDtBP9vkbbie010OxQJGoCpe
         vfBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798579511; x=1799184311;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hhkbgApY2D8nFievO18B4uE/dTD2xYZ+RFcs9WbfKfM=;
        b=zg8zBpl0GBimNUlIjeJJ7MyyQ4a/1OOdC3rNbrKoWMTky1kGTS+E3OE+D1uFSqPXUT
         hvUJzBXUoMET1wauPoSr7PjYZMd5OpcCf76iEjhs4uaRwph3NB9c7JyS5VEmVy4NKZTL
         ZRSlGELTR9wZl5BcIsWrQLcJv0jzy4ZSnSnIHNXF+uPkL0N+6Uu7sKcKXQkAZ1P1SsXu
         2Sh3yMBL1eBSKlA/IATZTHEtRfDovZmf+W7+b144JZW69vurlBQDRhP9Zl5mLKjWmD4z
         0lfxcIMORr3gYMeUBnT+DSrsAz/DdofiU7mRT26P5/IRE8iNtaQfct0oEO7b8ptpUtdg
         uO/g==
X-Forwarded-Encrypted: i=1; AL+hErHdWmdiLy7EI/IuXOZi/35/ELAd/Vo55/ofP9I5rM5i2xH9bsumIQe7BgAuvotfR3aMJh85aclOldiAcw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFVNH+aCFSDcX1alEWH0Z5JjR9S1wdw1K7Nn+bdIqCgrcQRAz1m
	3fPPJKwRODTlwEECtnuPxJZ0A25G2I98tdJmHEXeayQYumzs2jNvTX4Z
X-Gm-Gg: AZFdTZf7kfGzHAUxU28Ye9OS6Jcla5g+cOY1t1hypQzm9SgfBYq/jFP9jHMGuKgBWt8
	xw1gVqq7SQg9ieDK0kudH5vOz3ITbPyY3TwE2OeACpPeMbrwR+4ti4EzrD3q1f+dVUd1KmgS4N4
	781XjC5XnNJE+ZBod2ufEDJWyCwT52n28e3HpsCyg3ztmM1G3Pb4482LHLhB4vVNiIfFu0VDKYB
	Zxmlh4SIVVmaaiF002hTlk6VX7ItVParSs8u41ioUlInI2G7n2/l3gSknyvRqoD51XiVN6RI887
	W0tfD+tTVYXJss+ZyHfp441L574ktS/F9fGdVIKWdceo004y/f4PIfnuI+HUMOlGUgD+WptDK+M
	us6ejbCivoyGaPPxMEnJVIvnpSo2puXmH1hb0b/G73H2A7z3rOYhp9FnmcEm0durYaa7U3FBQ5L
	kv/FeUc3aO0dIR5xPvh0AEMmmDdYSy7P+qLpv7ghMliXSBvgvB2KsMqopuquQ9OESetIpEEX0kT
	icWJnxSnY/7EulV+uVE32URw72Gxv+TyEUKUesKE0VQm4u31CFlVQxPD4eLQGS37vSSzjjczP3A
	k2SXoMYmVr9NHCb86t/xzTFESSHOUlkzFqiJ78i2Z3fw4LcPsSLHHH+8NNJ8TTlgSjMzVCjj4wP
	PCMG+erZOKO1q8EgCoy8=
X-Received: by 2002:a05:600c:4690:b0:4bd:bae4:b9cc with SMTP id 5b1f17b1804b1-4bdcf8ab6c0mr411899145e9.13.1798579511264;
        Tue, 29 Dec 2026 13:25:11 -0800 (PST)
Received: from andrewsalko.domain.foss.kharkov.ua ([188.190.249.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb101d0a1sm810063555e9.5.2026.12.29.13.25.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 13:25:10 -0800 (PST)
From: Vladyslav Tymoshchuk <tvlad744@gmail.com>
To: sfsarfe@gmail.com
Cc: srini@kernel.org,
	broonie@kernel.org,
	linux-sound@vger.kernel.org,
	srinivas.kandagatla@oss.qualcomm.com,
	linux-arm-msm@vger.kernel.org,
	regressions@lists.linux.dev,
	stable@vger.kernel.org
Subject: Re: [REGRESSION] ASoC: qcom: q6asm-dai: playback stalls on MSM8974 after 222d04cf55bc
Date: Tue, 29 Dec 2026 23:25:01 +0200
Message-ID: <20261229212501.383-1-tvlad744@gmail.com>
X-Mailer: git-send-email 2.45.1.windows.1
In-Reply-To: <CANcvtg1-60ekRS0MgeDHxR2A_WuyP+gZBuSg1f-WaMW+w_FcRA@mail.gmail.com>
References: <CANcvtg1-60ekRS0MgeDHxR2A_WuyP+gZBuSg1f-WaMW+w_FcRA@mail.gmail.com>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi,

Thanks for the report and for testing the changes one by one. That
commit is mine. I have no Q6ASM hardware, so it was only compile-tested,
and I can't reproduce this here.

> - New hardware pointer calculation only: playback stalls.

I may have an explanation for this case. Before the commit, the position
stopped one frame short of the queued data, so the buffer never looked
empty after an underrun. Now it does, and userspace can recover by
preparing the stream again. Without the queue_ptr reset, queue_ptr stays
ahead of the new appl_ptr. Both are unsigned, so this in q6asm_dai_ack()

	avail_periods = (runtime->control->appl_ptr - prtd->queue_ptr)/runtime->period_size;

underflows, and the quotient becomes a large positive int on 32-bit. The
driver then keeps queuing writes until the SMD channel is full and
qcom_smd returns -EAGAIN (-11 in your log). The ALSA core then restores
the old appl_ptr, but queue_ptr is not rolled back, so the following
writes can fail the same way.

That does not explain what starts the stall on unmodified 7.3.11, where
prepare resets queue_ptr. Could you please send, from that kernel:

- Whether it prints the -11 error too, or only goes silent.
- The full dmesg from the start of playback.
- hw_params, sw_params and status from /proc/asound/card*/pcm*p/sub*/,
  with status read a few times after the sound stops.
- If CONFIG_SND_PCM_XRUN_DEBUG is enabled, a trace of the snd_pcm events
  (/sys/kernel/tracing/events/snd_pcm) from the start of playback until
  it stalls.
- Whether plain aplay on the hw device, without a sound server, stalls
  too.

If the -11 error is there, it would also help to print appl_ptr,
queue_ptr, avail_periods and i next to the "Error queuing playback
buffer" message in q6asm_dai_ack().

A link to your kernel source would be useful as well.

Thanks,
Vladyslav
