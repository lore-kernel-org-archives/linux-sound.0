Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796677370;
	b=unk6fshOPXA561SR3yUmf8UEFiDXv9Fe+fongPdAjtm0Hr1YLd/pbEfq5SOCE7hIQeLk
	 zndB4Fecb2o2dMoINYZefWcnSQvzzIBwfVEwhzXApeSA2Nl/guW4uTBdZvZtiWLYCfH3i
	 I/tU52FApkozOyIIefkRb328mN0aHPGj2X8NEDp6Hh7az3t2fcnEu8oHJCwvf3qxvstjY
	 dbGfyCXxbcdx+0/F64VWpeHuvIrzF9Utw/LLAINcjzZ1uEgraLE2thSbZGmLO5pzpqKTf
	 HRUtC3xeLjZYkP15mwVXICNJONSmrTmi8pBMHYpZBHXkxOuUI7f7/nP1WBt2007KISg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796677370;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=CnbzTolcqpN8WOLtUBxTA3KWFoxiUf7we20Q6Db1D3g=;
	b=goAKgAUcnVbj7jt8gosO5fBOV3dW6ZfHtz/X5lZ/krlDsGyDiX9g5fFGSgA2CbbMBIp4
	 uTvGoBGyT/K8rC8d+xgyQbWG5Ajt8NeaL1jwQBHuxeAvPaSx7JC8h3Z/v/O4LKMOhrihl
	 bX5jr3bTBdi9K1avmPjWAUmH07vbVi9IE4IGFh7hHG64EYz7zeuY6tQ14/NjyynLcukIY
	 5Bz5cWd5iUhc4mGFYo9at75dW1MCq7QHgoaRc5IDGyM8/4Wzrl1OnX3viYHmY1uqQ4rjx
	 JVrrtZm0js5a7zvli6WnY/QPyatPJ8X5ZUENYsQFdgfJPdCUhL5MDBdMzlq258PQFGA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NubOvYDc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43A76606A330
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 21:02:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43A76606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NubOvYDc
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b567ae3d54so104158a91.0
        for <linux-sound@vger.kernel.org>; Mon, 07 Dec 2026 13:02:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796677370; cv=none;
        d=google.com; s=arc-20260327;
        b=NDTWzBG0OumAQlQpf+kPCTTce2JT+Qn9luOstOY/8G6ZG3EoaehsYGUCfWrx5JSV0n
         VKK61HtSnC16GEXe6d9c/1Lw7+8cdGu2+S/p5ZfEhsF9rqJJ0wNNHqbZfGMxZbezsvk9
         AHWdOtl+E7oZi0k4l0drPFjeqdAHOR5YWOmMSj7g/v91oN1vHvk+skYS04MuWVhWP1/Y
         EoJOfwZiW0tEFFHD8T2b0jkMFE15+HIcOry/XELuQ4RJTsTRMH29UdBSS6XKx1CI8oiD
         lsUWpS1GRelJV+4RTwQbC+jmpa6wHz7fjW36ZIrJcTQM45fP4B18cbzHloN8hR7yA8wJ
         UY9A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=CnbzTolcqpN8WOLtUBxTA3KWFoxiUf7we20Q6Db1D3g=;
        fh=j7qE0RlvzNR5Qm6xA4ehUDBqPqcz09gsE3Wa6zaxdUU=;
        b=fqVEAxh86lU3HXC1WmQhoPS/bZ/soOeuFgDNNoErRG9a461Fb1AfWQJAYWC8XWaF0m
         y3eToUirfqUen2DE/SQdfU2BoIDpQNqT0oMoO6AcbeCvp/GxrnvHLDsqGS/4Cq2B7I9Z
         KZz7ZNoP/oXF8QpaGne8nYCBWyZMccEsm3AKGxzI6Ek7qcYKZqbeRxuAI52kb1xXNzJG
         FhXqbZajkcMB0PeSpzZnEjQmXP8rvlI2AR9/kCtbI9TW7UTOThUgAb62yOFUY1SmJ1nP
         IsGPeBJhUJOUFAzexmP+TPlQhf2iuq7MyM/mb6ubB/HZbEEr2OKCrPaiDhikgoGdIZ74
         n8Uw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796677370; x=1797282170; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CnbzTolcqpN8WOLtUBxTA3KWFoxiUf7we20Q6Db1D3g=;
        b=NubOvYDc9kDTa1fRot+bMjPlvNIKAHOGYbhR7qFEIdw3L+u1PZO7PL3f6T9ZHGIQEo
         kTtEsfyS03o6KNBbkFwLMOGQxS+YBvxSvWEZPyR7h4L0BWoFICiVG2og+BchgGBKLRJg
         d24WdiPPNmZdpURKXahcOsgOeUF8yvnuIa3LNzPKVtEscMYDDyZK7W7Mb+i9eM8X/ML2
         iFsWM7GDYi9NK0+lzNTvhz1IfRVkaXsqajllfTYZRS8GjA6ODkcs3xnIVJQMcDjZo9D7
         88DmUA77NZ9s+FfM310g5mP40LLtNdThWvihn2APvTMXJ7cGwnggMQaJlmOEaUxv6TYC
         qLbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796677370; x=1797282170;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=CnbzTolcqpN8WOLtUBxTA3KWFoxiUf7we20Q6Db1D3g=;
        b=AMPw9SOHOjBOwLsjfu7TcI6tIWShLF208ilggbDXwMCcYwvzdbm7JbMAbCblHLrUNl
         VkgUuh8Lwsf7cKGZu9jQ2ROi94NBx9HJHeKYXbgFy6c7V2y3S0sIjl9p7S4P8RJsftIV
         biWiC9hZbEZg6ZC0FvttteU4tN63UqeOvfOG14VWDinfRHrtg92btw1nOB3jJVGaSvwO
         Bei3MC6Q8udo8iynW8iQSaKbnfgPXoztAhiw8UqppyNz6hWplxyIlniuoKx1eoMJzwhV
         Y/AuY8ReTpJFeTVOYfNxctRcmBwrBM1A6YGgDFOmW1xkG2DhH/hk8orJfLfLl1niChw6
         szXA==
X-Gm-Message-State: AB4q+uEKGjiqWzZjTVZPiu467ZBxNDjr3l2AveZak8cfY1dnGlR37ZmV
	zSViS8kCYBvYeUoi2DBsq1Lvv5eAmUINrXiDQmhm1DzSHCsYgkxi9D70et3SD8ad2XhSnT60lFf
	kgXZUbZoka9GTkKmmZk58WEhyGfZ0ZPIu21w9
X-Gm-Gg: AZFdTZd10Z6iROxQ8XdVniIDDyiAca6SRij3Qq7zcA44I2VMdiMmCtk65D9o2rOjzPP
	xqVKMdA42pcnHsWkZuibyzGXKIbedySfhvIWE/apn52vCU697Un+W2GJlt2poQ82/sZbDEccWEH
	zjrOskD01i4/q+UW8Z/dPoq100YI81yo+vfDNg7rTf79OfowM5rrDzIS20Qor0FebW0/3DfErUo
	6EMuu/9r9cjxzQ4PDZzacz2IMtE6dRJts1PybcRNm7KWZY6kfeZhoTUIm9JnmEfeCZ1SPRrLqiZ
	2kAZzUA0ck3qodTZWBmF+kSacM9aUqwKN4WJIn9a1/GoWrrQ2p9U6xVQUGT3yIzaJ3EjjsT5Coc
	uVC4G2zCC6MAAgeYmRR4vwvdsopfxZgLZHasVYAdDPrAqMhe/G+vngFJDVdgoBlH5P7Mtq8Tpwp
	UT+xQeq/6cagoKMKn5xdFKnfgIurl6IfqTl4a46GWCDvmz/nghOI6YjycQFUsfbBULjwD7iW2rG
	CXTzghWc8w=
X-Received: by 2002:a17:90b:2552:b0:3ab:2737:3392 with SMTP id
 98e67ed59e1d1-3b5e06dd899mr10899257a91.53.1796677369495; Mon, 07 Dec 2026
 13:02:49 -0800 (PST)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207114143.491580-1-phucduc.bui@gmail.com>
 <20261207114143.491580-3-phucduc.bui@gmail.com> <sashiko-outbox-254010@kernel.org>
In-Reply-To: <sashiko-outbox-254010@kernel.org>
From: Bui Duc Phuc <phucduc.bui@gmail.com>
Date: Tue, 8 Dec 2026 04:02:36 +0700
X-Gm-Features: Aa3M54qlWTEXdwbCDPjrmW3PnMNbJ2EuVYeIhyK5Jgs-JxpmeA7oy3CGuX4IAkA
Message-ID: <CAABR9nFj-+HjFHO9VwX=qMYGuPko=tNoAt+q2bk=eARivGmCOQ@mail.gmail.com>
Subject: Re: [PATCH 2/6] ASoC: fsl_micfil: Fix clock leak on probe error path
To: sashiko-reviews@lists.linux.dev
Cc: linux-sound@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> The manual fsl_micfil_runtime_resume() call and err_pm_get_sync label were
> introduced by commit 367365051b06 ("ASoC: fsl_micfil: Add
> fsl_micfil_use_verid function").  Should this instead be:
>
>   Fixes: 367365051b06 ("ASoC: fsl_micfil: Add fsl_micfil_use_verid function")
>

You're right. I'll correct the Fixes tag in v2.
