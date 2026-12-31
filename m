Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798688174;
	b=Xu9Z4Bh4UWqMVr8LukmhpbOIBDqWQ9apoHFH3LSCgFc21ycs632ltfmOl0CVRoRfMsvn
	 c6/LSUCFxuiCUxw40hQikG9PNzYEwSsems22a98h7EFExGO4UFBwGd9rQ75HL6ekIC+s5
	 KkeCptvT/4/Jb5dWQ/mWxH0ze3Annh5JeTnfH+1/DikEB7DdUyPLvY2BV01/ru0ZawSy0
	 8tiVPF9wqUyjZ+CQOfYgGpupvh6arlY0QU/JKtNf8933e9SynbhCGm5FZQEzyB/GrSsHU
	 AZo1PV6tJAqf7N2Ci+6vaS0LODu593nijabecfqOMOILaooM58PlrBg6IBZsRBpWCIA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798688174;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=6sz2nhFSfsd9iMaF/9LbnJ4c1Prfd3CwpirHNJBjPKg=;
	b=hMWC/NfUzDy0Z/6pEOZPWKA7gRiJUAUFJ0kS+r0XKk/W4fIjXPEpcjnMT3cVdHfNAwxe
	 B9btUJk2Lg9k0zDwQ7XXdUcsER7Tc1eJeyUxX9qYUjbld23ztNYhRO/UulVWCyuq2vyRm
	 IzOPYxPHQuB4TUD/g0mRpyoRBsnjyswGSS336yBznpmyf+3r1HjJ1GK+1kqqaRNCIYQts
	 //IRNOC8YAV56Ey+pqqUabEHr0Dk/lU5rm/6b805frE09Z1xB5NWoKPHE6Su+ROw3rtkg
	 SUjmNIbEFh4o5Q7iY5b/xiYwH91krQipzixqEFxdI0t0GnfgTSHDXg8a72VW/AI4PZA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WFrsmcNJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.176
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57F00606A31F
	for <linux-sound@vger.kernel.org>; Thu, 31 Dec 2026 03:36:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57F00606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WFrsmcNJ
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-ce1b6a65227so3150343a12.1
        for <linux-sound@vger.kernel.org>; Wed, 30 Dec 2026 19:36:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798688174; cv=none;
        d=google.com; s=arc-20260327;
        b=P9ydBIRsRYYpSmeWsKVCJNQk1y4h3eHq0Z1wNpC66++rx9StaVCIXG0/I8NOikaw7a
         yUNELYkVt7VSfAWCEEyD31UWV57mswmCacXnBaEvN06xR/LX0fG+dmlXmC+nnr7Lbi31
         y7fbXpEhHj0eHtnBt7PJM3yN9Ss1l+2hpUsBaUs2cGLlMIHfm8KefBmoHLy94W2Tq/7Q
         e5yVJ4eLz6Prpg9ag5mWL/6LRq/Kl8Jj9MekNBXDeUtoALD+BB0lf7pi1tbL9uBLg5Ly
         N+uk40y9nJ/adiMt0b//PbxRnoK+2SifUUZWXrRQcv5eWSviJTTGvy4tRz/7fAZzasKv
         ln2g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=6sz2nhFSfsd9iMaF/9LbnJ4c1Prfd3CwpirHNJBjPKg=;
        fh=8gi3B6Z53VSCwbH/SmWfxV/sqAFGsXWKMQN4CWiaWaA=;
        b=S/8OW1Ybs1SUTY08ndTuA4fm/EWMrWN3YFKiXYFPpRmTdI8U6iPL9GppJ3kWdR9Jnj
         0yfoaidsx0SN7oWtdKIAg7JEk1quv86rQ3ftlagcCedCksmKLi5LDd0hAO5xk5dkMis9
         wIGYixNwxXdkGYPH4V738VKjS4q4aQ4EN6fi0YbMr+Og69lO6wNMbKzWuI8JyuSwPUsr
         R1RxSnx1w67SPJ1+/4djPKB7jtSk+xwMA/IBlcPxf8O42J9sohaOkV5muzi55hSYeObM
         t4ce3oNb+Kj2/paA/8jqzg4dmcXsi22fPSsyqsLDgVQTZYZMDoHTnA0IEe7ZgYgfLheB
         D9uA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798688174; x=1799292974; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6sz2nhFSfsd9iMaF/9LbnJ4c1Prfd3CwpirHNJBjPKg=;
        b=WFrsmcNJs5qapH3QRHkOwvMdZKX++IJrgL/vNbAZbydRJXU0upeFOfikAZddztJTip
         ErA1q5DJNPsXvhgIEuy4sSIFhgfQHdKINYEK/SqeY+djadLpKWmcHRPmmZZYroxe0hj0
         +ef0n/r6RferjGcTCRbNRp4YKu/AqWMLrpc+7CzfPS6Lhd7+OaV/W/5wp4qZwUzHbK9L
         TbedcEM5olvO/Jk6R2hC0ljyvR0++18C8OaaNyYZQGm9OwY8xnFv2zNn4Id+0uIZJgpY
         hSBdm3D4KQYT3rUFYXFaBZox7+QKhRqBILjuwXWYik+Urjb03UdO1UVXhrXho7axN9Ln
         NFiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798688174; x=1799292974;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=6sz2nhFSfsd9iMaF/9LbnJ4c1Prfd3CwpirHNJBjPKg=;
        b=j6nRrqv7+kPLBk8QqxjFWqEU9xokWhN5KHMM0+ZwPg/6p2R1k29UoiNgvWDj5vZWPT
         p/2h4i0I8mRsI0ThlzNsnMWnb450rNvNluVYQ/riamIR7qzQneQsfvkxT/sAc/DcR0K2
         b5ZfyD7o/YDnuuXoyrG65jpHyia663y4KRH4hlztl+kEXTi79TqDQK6Y9sBkhh67kd4S
         E9GI3myk0HiQaocmfDW9Nc1akQuUZUc9DGQ4SSPW/NfTcbOs2D0SupnK0ZsdGwAUStvt
         SNJCjt0yjg3KIFI3jN8QZQXCf8ow365t41VLPuzXcT3WrixvxCLV+1g0HA3sbUCPXq9T
         FvCg==
X-Forwarded-Encrypted: i=1; AL+hErGzzcJhSb0y8EeyfWTmVB0e0LCgdMOk+a3x6FMOrvt2YQwpgTg+jYetsm9Cr0RipIf7oQIRKQ3XeJQHIQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEUgRdYGp3gG0hPCIvTKUhICwgiN/5iIxn6/moajI6/sRJQaUgf
	P5Vbqxy4SRX0N4ul6BBEJpD4JeDIY5l3UkA/npm/W7+3J/kBCabSKRY3sN/x3AgKViK7iUpNPel
	inNRbd278a4SiHoPY+aaYu3h9Z8WkJMgNARwi
X-Gm-Gg: AZFdTZeNgmLhvq/BAqfHGUt8r3nIsb7t573wBFk0Ti7cmPV+3cmCBVfvJTXBM/6s3jR
	jG6jQU8n81PuWRGczOZ5hyEFiI6YCSSQdZe9Uz4iYQpsUVCAHI3QFLDZba0dS1bIyDrW4/2cZ8W
	VBZI8aU2n3PVfeqLfYnWmxRA2Ey5AHGfx9SzIERVOHVJYS37+hXHM38M+yqJzRH9eeOJkPFDujG
	+tt3pzDpTBVV0xMEo2beC03YL3bKW8dkUODQBeRbpCCZzhNVfO6PkU9sqxRYmU9HRYv7+0FzgT6
	jSG/xDwIiGpBaUpmVth1B8bhMx2kGBcauL7ZKiuXYKX14dk3T5xkRjG40f+S6pt7vHNPRKKiLer
	VQiv3xP3T0ut32m0ZEE2iwu8jCiXUcYOUxaOaNWa8KX+/4ZJ00zFGY4PnImAdbJ49XGPiw4XWnp
	NDxl4kOW3ikIT6j/VKICq23nGlfkefK4J+A5VrlWzeOQODTC2PnR4s5lMpQbglKTK5PO/exg==
X-Received: by 2002:a05:6a20:10ca:b0:42b:b79a:3459 with SMTP id
 adf61e73a8af0-430de3f3676mr24425406637.61.1798688173524; Wed, 30 Dec 2026
 19:36:13 -0800 (PST)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261231031705.261930-1-phucduc.bui@gmail.com>
 <20261231031705.261930-2-phucduc.bui@gmail.com> <sashiko-outbox-293531@kernel.org>
In-Reply-To: <sashiko-outbox-293531@kernel.org>
From: Bui Duc Phuc <phucduc.bui@gmail.com>
Date: Thu, 31 Dec 2026 10:36:01 +0700
X-Gm-Features: Aa3M54phvQjD2dSrRU0dpjWOA6r6B5brgedKpMjhfAR2QeCoSBXsWGZREC41zis
Message-ID: <CAABR9nG1p33ozR+zrZNLDrtZaa2oOi-Evm+sfShf0pVZQxj+cw@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] ASoC: codecs: es8328: Allow arbitrary SYSCLK in
 consumer mode
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, linux-sound@vger.kernel.org, robh@kernel.org, 
	conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"

> [Severity: Medium]
> Can es8328->provider still be false here when the link is actually in
> provider mode?
>
> During card init, snd_soc_card_init_pcm_runtime() calls
> snd_soc_link_init() before snd_soc_runtime_set_dai_fmt().  Generic card
> drivers invoke snd_soc_dai_set_sysclk() via simple_init_dai() in link
> init, so es8328_set_sysclk() sees es8328->provider as false.
>
> Because es8328_set_dai_fmt() does not re-validate the clock when enabling
> provider mode, an unsupported SYSCLK is silently accepted with NULL
> constraints.  Card init then succeeds and setup fails later in
> es8328_hw_params() with a misleading "No MCLK configured" error.
>

This Sashiko review is the same as the one from v1; I have already
addressed it in detail in the v1 thread:

https://lore.kernel.org/all/CAABR9nEgetFz3zSRcQriwisoR9TpG3O+7R=fX-N+d4tkFEL+Pg@mail.gmail.com/

I have kept the current approach because this change should not cause
regressions on existing boards that are already operating correctly with
their properly configured MCLK, as the existing SYSCLK validation in
provider mode remains unchanged. This change only extends support for
arbitrary SYSCLK frequencies in consumer mode.

If we want to improve early detection and reporting of invalid clock
configurations when bringing up new boards, that can be addressed in
separate commits.
