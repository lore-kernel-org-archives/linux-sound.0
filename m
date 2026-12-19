Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797709834;
	b=5XTLAPcS9GZmpSrNWcE3WBb/7BsIR2nUF8XCQ0//OFeLc8q+KZCgcMPft4A+6irj1xK9
	 3E4tN1dV6quwOCZiQLdARBNGe8l10Mb7Psm8Hb7YRjGVSO9m5JsOxlUAHGq5DftZBBxuW
	 1AYlbDXvH2KYJwZaIaF1u9w9p1zP0K9WMOsaVE4RZ3RB35QiFpV4V3t2VBuL3GsZ+DHAL
	 zQSapGh9BR/MPeFukAB90Q4qqUCB4W8j6qpVTWQN3xzBjy3ZEb+hmBR4XBGAqcZGN+5EY
	 WD+sRwAL8+sbXED1yc+Zg+DkmIDD7UWSXkqWB9kzF2Q1jtFyzGX4jCHymr8lfBwdPqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797709834;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=bVbKkP2pcna1W3HgqCSc6BF7r5nDeGwrJWB/2a9ofL0=;
	b=kF4G52/76DJBHI2vEX/411hrVI5KKiyD2OgT4Ed7hSowfXrbYSCXOiTSqX14+dCwUyYA
	 Az8VbFOLfO4ptvBitS6FSfxQj2Xo1DaGCSb+X07ArH+WF/aUBk8F+hs05jxUoVkjUYCAZ
	 ctSkbJZbCOnbVJ+MHgsE8pYHJxtFa04K+i6tV40wmIRiig+UxFDJoAi4ZfOWD6ngSbRD4
	 0qIfpzCQBez8ks5B7knY1aWxjs9g0SLWd8mMJ55lzaUrbZub97tBafU9f7J8UG458vZu1
	 VpH2K2LEqHeH2jpqVG2oS9eKnXUIhdWtFx6486XQkPjyDYhgDoXyWW8yLT6dWMkgpFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=eYO0vxKD;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 717F3606A32F
	for <linux-sound@vger.kernel.org>; Sat, 19 Dec 2026 19:50:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 717F3606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=eYO0vxKD
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-386d1859e1cso1529048eec.0
        for <linux-sound@vger.kernel.org>; Sat, 19 Dec 2026 11:50:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797709833; x=1798314633; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bVbKkP2pcna1W3HgqCSc6BF7r5nDeGwrJWB/2a9ofL0=;
        b=eYO0vxKDCAITci52l/vMa7ImvnzPua7OfJSoVERrgw+blMgpvm/ky53mWUzPV3cXXm
         ZbnRsXE9id9IF9cOwE/9s05DOknnQuovqzK2X5osYwKG+a9g4uUBv8L+rLi8t1UkbMGS
         qli/MnPv6ghI1OZKe0isIB7zKizCznqGzQ3yo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797709833; x=1798314633;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bVbKkP2pcna1W3HgqCSc6BF7r5nDeGwrJWB/2a9ofL0=;
        b=NUDgzf/XSdbaEWoIxC68Waafn5V3N4OGHBU0C2woteZwpg0ETKHjg1L9trbobhRRCF
         5JwzqUZ9grAReaSFQAIZGRhcf28M3EqYzUjK9BFUIxm3b0inUFub/NcPQpdYGo8jvakT
         IyyP+mmhqFuGSD9aYeZDNk0Ca8bKM2yLfKXJHNEP/WFspezEtzqtHz/k8nwNhPnwhEzA
         zOFbIiM6LgcZnOMfTGYwR7PfVnHd7JxHzz1XuLav8S7s27bMUdino8qX6k/VPsAUfSUM
         78xSwDs0e5jwzkKPn0AfxjMiY3FDn5mb8jx1mvNO1ZWsmpwxl7+p2hEqbFckmhduAFMf
         krSw==
X-Forwarded-Encrypted: i=1; AL+hErFjna8ESNy1hzleRW5mHP1ODvaEv1HxqhMqGSCRZBY8CzGMGVnnnV84FGRokSYlFI84FhkhSOQ9T2NtyQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHL/bMLw9Baarusow0K6FIaCmKI0HBImCmOdSAeYVi3CGVkRbPI
	BWrM1j72vFQ3NUYNBXIXn2q42cRDPa8C08sF2q/q2M6bZAFWrgPmXMbZkg5uKTeB/A==
X-Gm-Gg: AZFdTZd49XJifgpp0ki8+cNnfeOz+iHIKEhdAq6rwr49FcrUPwjPz1wU/0evbhS1tig
	QmVVVxVLQlu8EGS0gwHLycHiAO9KLJs3UZeuxkIwcLsJSHFBbvNu2AFHIuV4F75kjuh5D5LusPa
	P0prggtd8KNKf3hFoYbk8BZp+LRxPlQkKlX3ZLGM4voFfVGcTrj5cNuFtm4fIqq5Jfoi6y02iF5
	RkcamNMZWu+j6nyNa/eqfMXk86uFuJ9wIn4kxBKgic3DqIXFj3xSyGPdOXVBQ+KXgQhMggXMsh8
	b569CqMAPcZj3QuP+nBIDcjEGkwiLMj1BZi/Bm3MdKJSih+2rztAdxU8FL2B4XDTbry+wdE5QQb
	qNmY9ZSe99jmie+L+kd91c1QeJ5FuPX0M1oXyE/AEa+UHfaX4PNrmP0r/dNiknq1VzJaP3omi0K
	W5+Wpo6wUPiKdbajhoxo4R9TCoV/SCvaDREg2WZ0eY1oDGZ8qXhqJiEnuq9oDyR8bq2Hpj5vgOD
	BGqocqxj6DBBiNSu6tmEBVuddWTDK273M7aAf6V1e+mmPTy+dFQeC1pnr65UY/ziFrRduJruEzS
	ALRTBD1LH8ccB1egpc5SvbnA/l/5wVxLhUHMj+mjRv3TNdZEuV5131VcJsfVGXiwkIJrkKJniDi
	dBHLwjcUSU5M8eA==
X-Received: by 2002:a05:7301:1630:b0:38a:a7b2:5ee5 with SMTP id 5a478bee46e88-38aa7b2627bmr968060eec.6.1797709833321;
        Sat, 19 Dec 2026 11:50:33 -0800 (PST)
Received: from localhost ([2a00:79e0:2e7c:8:16ba:6dd6:508d:3e02])
        by smtp.gmail.com with UTF8SMTPSA id 5a478bee46e88-38a9a3375b8sm8619671eec.11.2026.12.19.11.50.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 19 Dec 2026 11:50:32 -0800 (PST)
Date: Sat, 19 Dec 2026 11:50:30 -0800
From: Brian Norris <briannorris@chromium.org>
To: Quan Sun <m202672221@hust.edu.cn>
Cc: srini@kernel.org, lgirdwood@gmail.com, broonie@kernel.org,
	perex@perex.cz, tiwai@suse.com, linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
	rafael@kernel.org, ulfh@kernel.org, dianders@chromium.org,
	stable@vger.kernel.org, Lei Guo <M202572300@hust.edu.cn>
Subject: Re: [PATCH v2] ASoC: codecs: wsa884x: Avoid dev_get_regmap() in
 runtime PM callbacks
Message-ID: <aybgBs8rC_Ipd5I4@google.com>
References: <20261219045602.2833991-1-m202672221@hust.edu.cn>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261219045602.2833991-1-m202672221@hust.edu.cn>

On Sat, Dec 19, 2026 at 12:56:02PM +0800, Quan Sun wrote:
> From: Brian Norris <briannorris@chromium.org>
> 
> Unbinding an idle WSA884x can cause a NULL pointer dereference in
> regcache_cache_only(). The devm action registered by
> devm_pm_runtime_enable() can trigger runtime suspend when it turns
> off autosuspend. By then devres_release_all() has detached the devres
> entries, so dev_get_regmap() returns NULL even though the regmap is
> still alive.
> 
> A pending autosuspend can also run after the entries are detached
> but before the action disables runtime PM.
> 
> Use the regmap saved in the driver data in both runtime PM callbacks.
> Probe creates the managed regmap before enabling runtime PM, so devres
> disables runtime PM before freeing the regmap. The driver core clears
> the driver data only after devres_release_all() returns.
> 
> Fixes: 54c121eaeed8 ("ASoC: codecs: wsa884x: disable runtime PM on unbind")
> Cc: stable@vger.kernel.org
> Reported-by: Lei Guo <M202572300@hust.edu.cn>
> Link: https://lore.kernel.org/r/ayQuizILj9b0Az7j@google.com
> Signed-off-by: Brian Norris <briannorris@chromium.org>
> Signed-off-by: Quan Sun <m202672221@hust.edu.cn>

Seems good to me.

> ---
> Changes in v2:
> - Fix the WSA884x driver using Brian Norris's patch. Reordering the
>   PM core calls in v1 left a window for a pending autosuspend.
> - Update the Fixes tag to identify the managed PM conversion.
> 
> v1: https://lore.kernel.org/r/20261217144228.3203975-1-m202672221@hust.edu.cn
> 
>  sound/soc/codecs/wsa884x.c | 6 ++++--
>  1 file changed, 4 insertions(+), 2 deletions(-)

Perhaps I wasn't clear, but there are many other drivers with this same
problematic pattern. I think it would make sense to patch them all while
we notice the problem.

My searches show:

sound/soc/codecs/rt9123.c
sound/soc/codecs/rtq9124.c
sound/soc/codecs/rtq9128.c
sound/soc/codecs/wsa881x.c
sound/soc/codecs/wsa883x.c
sound/soc/codecs/wsa884x.c (current patch)

I also think many other dev_get_regmap() users outside of probe() may
have similar problems in non-runtime-PM contexts, as the use of devm_*
may hide the fact that such code runs in the wrong (post-.remove())
context. But I'm not planning on auditing all of those for you.

Brian
