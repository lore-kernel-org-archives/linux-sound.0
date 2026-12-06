Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796599210;
	b=vU9np/9HeR6imggHXM3g6nFSpxN906+Uj8Se1q/5eeEDGrWksqYIx75UEKbXJtgWh48b
	 oZQ+Sx7atpNLjIWoyXI4tKipaFXDwkS0ZQEVdFWYNxhGNRyrdPfHUjssl9+N3wtdvvpfU
	 9er3lBDItUtgjP30DOrjQ9fqz78bBNP3QUMyHqYJi1KjoeniTujYY//8nXmqdTWwMyQxp
	 LGSLZzyHRBTmgI8+mGhTOLVE3kYjPv//7OjKE86tPD16kkIhaBgOJPApXwb3ml9s0N0XN
	 FHXciL+PKpnDqDwH3y4z9omChPYzlWJ509t+vjnYSmdY4MSRkepU/1BSY6IQTPvsWcQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796599210;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=jg6ZB3NuUcSafQ3/T79HOWQWYrh5DG65jqV8/mFvD6Q=;
	b=5esNBEk0jm2NMPrQ4TAX/Ktm0a37y+g+z7kD5Nl0cqcq5c1oXnqhqnF+t89ot5k7EPB5
	 AvWiO66JXyfFuhkE9H/d8ZY8dEOqnEM3lTlzocmKoG5mEcvM3gOS+eKmAUvsrHZDRpIrA
	 GLWbqzu+Db/myYN22C1xjfsMOviGWjvITbufpwQ65XLjdFcd44X8I/YaqQosd9FoHubMo
	 9d1CH/x223hF1/CsCY2lKWRmAL5m2YQPbFOgpETWrEYAC+gyYFApPkEOGY3I12wchJxRo
	 e57kUgkozfho3ogqCaMpPF3F2ETm95ZzXtYv8DEhEnwzxY04DoPcZZJk7x6ZaxW8XPw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UsNfzREL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.182
Received: from mail-qk1-f182.google.com (mail-qk1-f182.google.com [209.85.222.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED0BB606A321
	for <linux-sound@vger.kernel.org>; Sun,  6 Dec 2026 23:20:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED0BB606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UsNfzREL
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-94965745d92so274906685a.2
        for <linux-sound@vger.kernel.org>; Sun, 06 Dec 2026 15:20:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796599209; cv=none;
        d=google.com; s=arc-20260327;
        b=ZqF864auINXtCp7Sd46ENchlxfrP/3WdHG9OdsfPd4VvRAtE4I2hc1y9iQ+wqkEDVo
         89NG/w9Ii4zoCOuuqCSwuo/xLrJmGjxCQStRPlqeTwUTw8QMTgIvK5JSIxWp7cSli7+o
         cwxPnPP8pP8hCl79YI+LuhqVjg1p+jdcLTNnwcNQQZdvboyQUYdDTt3L4mp5edw+3rK8
         5ErXIKcP8fT0WvwveqWxyjkDFcLC4YJXXOUbPxCChGpNNov/4Myt4S/IhAMCP4E5RjV6
         VYZocCPWvS4rsO0FGxGHT7XHL/1V+bDpVGLYt2E98avkiZf9efkNtCMkOb5wO4vV0UCH
         MEOw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=jg6ZB3NuUcSafQ3/T79HOWQWYrh5DG65jqV8/mFvD6Q=;
        fh=qHDPl8A0o0i2G0ackSfZZJsToZa7Gee0DE5EfJPR3p8=;
        b=GwKzY49RSeKNWxlvwIOqM925V6x91Fc2cORwLlDtdJ1rwqPY1lx6YOlgOsgeIsDT4y
         W9zmXYnPXOi8a0GEPLRgmBTqFgn+AiCPQ10Fn0JUCFMyG6ov5p/iEeHqwHLHxH+zxeJw
         zlbBNxdopOHJ9vyI7NBp5xzBUcdeSuaRgPPJWqAZLivikRd67YoIK2YrZ4aHEsBbhX+u
         7Otpdv9M2rdh33tdgvuYwYJn5KeNbYpf9LfQU4/o+YA6Nj+n+AnHYtc/8KHHWtwlHD02
         0GzjdyCAQfJkwmidYdQJEk9O9m4fSJMsVInI5I9QJD+zCNw0fRyBYbM1BAN2hh3fmNnU
         u5nw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796599209; x=1797204009; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jg6ZB3NuUcSafQ3/T79HOWQWYrh5DG65jqV8/mFvD6Q=;
        b=UsNfzRELnM9c3ZTLOJZojQNORYs59z5i6r65fBrFMTOb/ZOrP1uQEeHacAlxYhHuaV
         x0KGRlZHkq/ZW5WY+fqDOUXmlX1EUfJYlE0Lizxux8opneWgB2iqq9JY+8eLdl/WxwpK
         yfxyVh/tGcYZGCC9BdMkdDRQmiZrk8AYycTq7yUc2J9kcwgj8u0daEwVx5bNTshMOio0
         ykNqu1M1+1JmkWGCWnwb+V92EXrqYfPIha2LPbXWTfOgEOmUsECo5ED/zDKgcvNgxAP+
         IuKl9DzJs0xh+AX4pZsAoh6g5W5m3vP35W0avVCymLF9+qeEHNL/YhytwrJNPQbX28eA
         4c1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796599209; x=1797204009;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=jg6ZB3NuUcSafQ3/T79HOWQWYrh5DG65jqV8/mFvD6Q=;
        b=rWJmC3G9vSV4Aso/w2mrC/Vp1In1tU2aVRSzhMDu2r3Fn7CyIVU7NO/ZYPG2EAR3uL
         sLeazfTIyrLNVsmsUugCgd93O05PWsvr5tkfr0z3RmOZoE1rHPb1ecxrHxeyP4ZtTYHY
         JhF7iOvGjshbuQTs/odoHf/xYY2PRf5JaEzRhS7QKBIL3YPTvZ6a96MpqiB7SK+JGP+F
         Vbr0IjR07GJsgOeNDJvhiTApsuyEbprKYpnAwSlM5zKJpq+IIhduN1T4xMtGF3rZ59mV
         DMYAVMbXSVi5tWWyMD+8AVsWgHQy+sXprmDpyZ4QL5wHQp9o/wGCTLRzyDUVvLjWD1nB
         i3NA==
X-Forwarded-Encrypted: i=1; AL+hErHKgir0OP2WMMAmc1iHm581s+W/M3CfLAg0qLLFKWUycc2Q2DcTxWTVVKpeaSshduXAkzcymF7u2Aa1jQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z8q8g6uq0Wht3249gxRDay28xKK2GMPSWcXnxEZY+qH0eo/G3N7
	p7eu82RNUYUjIBbGRT9tFBymeiz4Gruz/B9Zwk7NByRYZJ/cfLjCOY1VgLYqy4oUBINBPSY9Do2
	+jrAyCO42yPmmZiAjP4FlS44OVpQp+nI=
X-Gm-Gg: AZFdTZezQ7ltEdcOzfLyyaOUlswJvJ3toTspg7TgAGZlrehT/WI5U4OmetEbXIkKDBa
	XhOXxx18WAUZ/N4PFpC7smYwNupHYqm6lcu2TPUkq0uYKKk23wNLlQOwE6wTLV8065Mw5Seq6dF
	tbBloVQvnQ5BKblE0Eo4hbguQcqpNXcmsiayikEk1vkysRKWGHAS4pfIleBLC1iEysnDH92GMoo
	UJhDrm/+vpX2Ww+uJJDKVCGaRP/gNb4EEypanQ+w9RQzAax13fNxSa0uUkshHLBbptdNOlaxyDI
	Po187Clf/SzEtzxQJ6WM+bJ/PJJ0dua0xaVq//29dHgGeTsBhb5D4v9LxCTfWJYQ3x9Xc2W8XED
	q9F9mLvDClv3/76r4LYQHlQlPDC+/Eje8sN84YXUNOJ5ALel07KyLprca+zxmnvix7ywH2aNR
X-Received: by 2002:a05:620a:aa18:b0:94a:9db0:8ed7 with SMTP id
 af79cd13be357-94a9db090a8mr293953585a.16.1796599208856; Sun, 06 Dec 2026
 15:20:08 -0800 (PST)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206-audioreach-shmem-payload-size-v1-1-9a61f46e9bb2@gmail.com>
 <86cbca62-4465-45a8-b99b-f443abca45dc@oss.qualcomm.com>
In-Reply-To: <86cbca62-4465-45a8-b99b-f443abca45dc@oss.qualcomm.com>
From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
Date: Mon, 7 Dec 2026 00:19:58 +0100
X-Gm-Features: Aa3M54o10BTMqw9HjCMyHrc5o7giGj2p0AcXA2zVK8ACaKaTnrA32TLXx5rbyxU
Message-ID: <CALemegH7F+xcOgpjH5Ups++36JFBY_VU_YH4f44o4SXpVaECoA@mail.gmail.com>
Subject: Re: [PATCH] ASoC: qcom: audioreach: Fix payload_size in audioreach_shmem_set_media_format()
To: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Cc: Srinivas Kandagatla <srini@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, 
	Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
	linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sun, Dec 6, 2026 at 10:28 PM Srinivas Kandagatla
<srinivas.kandagatla@oss.qualcomm.com> wrote:
> On 12/6/26 6:52 PM, Lorenzo Golluscio via B4 Relay wrote:
> > Fixes: 25ab80db6b13 ("ASoC: qdsp6: audioreach: add module configuration command helpers")
>
> can you please help me understand the failure usecase here, how exactly
> this is triggering any failures.

I caught this while auditing and verifying the 8-channel TDM PCM media
format packet serialization on Qualcomm SM8750 (OnePlus Pad 3) against
AudioReach's media_fmt_api_basic.h, rather than a stereo runtime crash.
Because APM_SHMEM_FMT_CFG_PSIZE(ch) = ALIGN(28 + ch, 8), the current
expression writes 36 bytes for 2ch (exceeding param_size = 32) and 44
bytes for 8ch (exceeding param_size = 40).

> > -             header->payload_size = payload_size - sizeof(*header);
>
> How about
> header->payload_size = payload_size - APM_MODULE_PARAM_DATA_SIZE -
> sizeof(*header);

That still includes the trailing 8-byte alignment padding from
APM_SHMEM_FMT_CFG_PSIZE(num_channels): for 2ch it yields
48 - 16 - 12 = 20 instead of 18 (sizeof(payload_media_fmt_pcm) + 2),
and for 8ch it yields 56 - 16 - 12 = 28 instead of 24. Using
struct_size(cfg, channel_mapping, num_channels) matches the exact
media_fmt_pcm_t length and stays consistent with
audioreach_pcm_set_media_format(), which derives header->payload_size
from the struct size rather than the 8-byte aligned container size.

Thanks,
Lorenzo
