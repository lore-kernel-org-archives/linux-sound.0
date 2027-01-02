Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798856156;
	b=kWxPPOAq0yLwNHWyvu4ZU71SPHAhN42xjgq47DlMTDcOhdhCuGQJS4dfHFU9zH6U3xQv
	 NwM4PFcPzaWa2/PCz66zLGILyui8mjdMXy6yF8j3Z9JYiWvQHIjQB4tXocXFvv/MGWrWN
	 iBgDR60/IM/rD+B8pxHeQ5x2GcOzk7IjY4WvkvgwWprLrfO8ImUXLK+FVSTXgxOk+TY2T
	 knINYBihpXwKb2VgkVxrEwrmigcRRbhwqQS9yTVXNK3fffeQvbi+v9bNS6YYu+ILPp5gK
	 RjoT/LobBNXCujdJLln4BrX3mjiA4cSyA9c65ARZIHdu771GP1IyHGUFd6/GSAmUztQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798856156;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=kUxvvbpC7Rmm/tLHiYk2tXYSb3qB/IaJl96yLfako7M=;
	b=NJan8DDe4iZni35KVL3qHGJfiCAxuJBTAXh8yuBstThYyZuWCg4dw1X6cuC9HXFSJNKM
	 IJRUO9mgmao63yQCFqwDOt1p38zSRPOSRBRVcEAlPa2RgHjyVU7KkMS8RvYMImLI4vJhB
	 9cVrYRrjSvR3e/ntu3Ban67mswIeMKNaePONDfoJeYORpubkXTetGKo+ea6bdA1oWTIap
	 gvbvg76HPXS799Gmzw8JBo0JyCIUm5hX0AHbti6anuKvFVjRanhyNLplroFtt0zu1mEEC
	 lYrjoXvVlywYY8jqR0u3xE2YomjNLx1PuKsarzqxdoxT4mTYB/Cu88o90fD7uWCrPQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bX+kFQkU;
	arc=none smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC2A8606A684
	for <linux-sound@vger.kernel.org>; Sat,  2 Jan 2027 02:15:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC2A8606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bX+kFQkU
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-56070770cafso74150631cf.2
        for <linux-sound@vger.kernel.org>; Fri, 01 Jan 2027 18:15:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798856155; x=1799460955; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:subject:cc:to:from:date:message-id:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kUxvvbpC7Rmm/tLHiYk2tXYSb3qB/IaJl96yLfako7M=;
        b=bX+kFQkUeinp5Gc8A61QkY5rSn0rAd6lRgSiwoIxu21SRy/TtncL7oX4+UpnwfDcs3
         spXHp+6eoMo+vcGSDY7/oMCWw+qL7I7eCsIHw9LMiChv0QCqzqZJIJkTv/+c5+pBqAVY
         +A7JYpbqGZ4fReVkWS4T3s8xWJfltT82ix5ad7J0IY/3K5/qvWxwFulucY7A1wYx62/F
         W9RnoCY6Fsw984C1oroS/dQwUk60b/+NPbNOb5Ltl4j1SFebQ3XwL936GRPhgYIZycom
         bxsEF4dbcu93zLxHM09RzwbFI1xRTQ4kdDGEjvDD4vYH0hNiEJhyuNdbtaReBWILCGgX
         P+uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798856155; x=1799460955;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:subject:cc:to:from:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kUxvvbpC7Rmm/tLHiYk2tXYSb3qB/IaJl96yLfako7M=;
        b=jlKAV3/A2Yyy4nhMHQ4nhOqHDabcT23VCRXzPF0GvZix7H6mSIXAZehpyOPBQhzRro
         Mbn77k2P0NiemB4zz5VV/bCty5UvhWutNt/O6qbP0GTXcn0ZFFDgDT6MWfSv+7uYdRN1
         Idyi3F/IWI+G+wYja6iqimepCRP8yuLO7nHA7vmYnkzyqJ7wMByot1vtCcVdNhoFwaLo
         fRu83Kd4ODJkiCh5/6B4ZNlV7txaTUE5m16EKbGEu2iDSmG2PjVfZVBTThRCO+bTRDUO
         m4BACVJyp9VkJnIB/PZtaeCmMcwtXYFOxYePSRM05q+JZyKFvmMYVFehjrrF02oQiS64
         Ou3g==
X-Forwarded-Encrypted: i=1; AL+hErHfLYRgf3hWNwXadZ+ebJNx04u9HUGiXspy4JCU0LKAOSe8sENqIGLSK2pNgcZmrRtZOkt38ZOmMQQiFQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHzRUn9+cVtkjX8S+jcSw2JhdMnmi3Z6m2vtlMQfDn6i6jp/wJQ
	Hbgm7x34lWwzbKxneOUEEPIvGwYP/QyrApHKefTG1wuu9BdQBbECPnlo
X-Gm-Gg: AZFdTZeTuRf5rlgDiwh/SUNLJf8ljCvG1hdNbI4HNAhvVanCgipJQ1kYUqO5rOuKORZ
	Ct9VFsHjZidatifhHKO1krKyDHFRi18YFCb8B/Z1BICSqQ2F14EkTG2tzWqRdwX4kUOz0TjQi1y
	MjYm50OYqJMPsGfHcqEl0XRqYfdSzOt5DvD5fSeJZ4BcMWzTbyiVN41teqagANfZy7mRpz9MQpF
	WTSkTk344WxCCW+HbEuPSeqdWNddg+USfopBsCOWXYOGLhyM5lgvg3HmFvA68OhQXxdIEXFMn+w
	vXt9PUZzseToufeBcUMavDBRqJE3yli5PAXR4BlZ+hMHB8qIbrQ3FxqyFYKKbVbbKs/AiLfub4+
	jwmzVc0kfx2sC0PLyVtQCQCfTVxh/yRD+DUBncBRvMj9mrMwI9+3xGVf8zQeHsnr6mrv3tam8rW
	6xS4mjHz0EiAweM+zraz6Co9v8CrfKrnK0v3e0ttERpr0EAZ4nErZsV3xc31p0nw2Drmdws6R4v
	CvkhOWtvLWf/S57ikNXrTKYDpf2b1dqQrxprxlLb3R/fRv2L3D8S7wW6CG9iUT/4mSd7lzFYZt/
	CMVf9293hWnDErRq0TgHuQ8AhHaOYelKOU+xRbi620M=
X-Received: by 2002:a05:6214:1bca:b0:926:a73b:e885 with SMTP id 6a1803df08f44-926a73becc8mr158869186d6.48.1798856154620;
        Fri, 01 Jan 2027 18:15:54 -0800 (PST)
Received: from fedora ([74.72.148.79])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9249eee1920sm285001246d6.1.2027.01.01.18.15.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 18:15:54 -0800 (PST)
Message-ID: <6b385dda.b315ee9e.286b9a.3065@mx.google.com>
Date: Fri, 01 Jan 2027 21:15:40 -0500
From: Chase Fiore <chasefiore@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: Takashi Iwai <tiwai@suse.com>, Jaroslav Kysela <perex@perex.cz>, linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] ALSA: docs: Fix the resolution formula for snd-aloop utimers
In-Reply-To: <sashiko-outbox-295131@kernel.org>
References: <20270101205639-aloop-period-9a6685ce811f-0@mail.gmail.com> <20270101205639-aloop-period-9a6685ce811f-1@mail.gmail.com> <sashiko-outbox-295131@kernel.org>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does this formula match runtime->timer_resolution on 32-bit kernels?

Not always. I ran the arithmetic of snd_pcm_timer_resolution_change() with
32-bit and 64-bit longs (a calculation, not a test on a 32-bit kernel),
for periods of 16 to 8192 frames:

- 64-bit: the same as the formula at every rate I tried.
- 32-bit: the same at 8, 16, 32, 48, 96 and 192 kHz. At 11.025 kHz and
  its multiples up to 176.4 kHz many periods come out too low, by up to
  127 ns. 512 frames at 44100 Hz give 11609976, as you say.

> Should this note the 32-bit divergence, or should
> snd_pcm_timer_resolution_change() be changed to 64-bit arithmetic?

I would change the arithmetic. The low value is a rounding error in the
kernel, and user space should not have to reproduce it.

It matters for patch 2 as well. For a few odd periods, such as the one
below, the 32-bit value falls into the microsecond below the true period
time. A program on a 32-bit kernel that passes exactly that value works
today, and patch 2 would refuse its period:

  3565 frames at 44100 Hz: 80838992 ns on 32-bit, 80839002 ns exact

With 64-bit arithmetic both sides agree and that case is gone.

Takashi, Jaroslav, unless you prefer otherwise I will put a patch for
snd_pcm_timer_resolution_change() in front of these two in a v2, and wait
for your comments on the rest before I send it.

Chase
