Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.216.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797335560;
	b=ZI6IkWRHQiSQ5/wfNsgNuUiPMqVV2mHCx2tcC454wPuoNzRllcNE0lArwV6usdu9FepE
	 DfneaykahIa8i/oZNqhIPBcCL94Y1aOq5X/FZ/ORQP9uynM8tDJHj4/3u5MEkAqPiK1WN
	 WXda1Y/11cLMX8q1JwsKKSOt9WYeJk9d1xtvw3nYOqLhHWwaBJj26IhntHA3VsoviYT3q
	 7m6ILbrTTz5FXXXu8JHAIecw+anp0Tx8n+y8a93n/ovrwpX9ofnE3edfxUTfIar8zrC5U
	 hluafclGhrlM2KHiQiQCeJHX5XptQZLF9XQc7rjbBorDc8ctB1Eg9AjyXb6+GpXRM1g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797335560;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=9lsbm9ozcbMzbuxl5vR3w+ok/ykkcfiu2b7nlPByHss=;
	b=SZ6pJHW117hmZx8PV6r5TzK8tNwORIxqMX3JFNqkYDZLBy+LM2LWpV19k0TYSYeXsT5w
	 hlrdpHTJ0na8RdbYsP9jZ/cinglF7JHZfJ/VDF2PRroC3jRvHqN3QAC2AKGFYyynY/6m4
	 KrmJxPr4i+UYGQnSQHE3TDqY2slDS2+3XQNqcj/8YqrziADsu7oNrFOEw1+CxroNO2q6v
	 T0XbyVCsziRg3RNgI5aLFEn80dGhcHo6bCXsgymzzTyli4PIPkwaLKf4+wtZtklKyWds0
	 OQ8ewwC2xqGRXAIStTF/EmLZqiadRpEN6qwCuTWwv+PZHfnYNBywf5ajKuN2EhjWklg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GrOxb77B;
	arc=fail smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E99ED606A31D
	for <linux-sound@vger.kernel.org>; Tue, 15 Dec 2026 11:52:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E99ED606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GrOxb77B
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b53db3d0a5so342009a91.0
        for <linux-sound@vger.kernel.org>; Tue, 15 Dec 2026 03:52:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797335559; cv=none;
        d=google.com; s=arc-20260327;
        b=dXaLBrUnAtcyFmkq0c6G69xsQWxdf4i8bNbSlDn0/gpbHrYzfGOuOhpyqSCkp4nG/D
         mkzwj1guBrZAHxfP2Ea8Oa5z0AkomqUL2xZQvQZlSgxAzavFIP56//ENFYIaK//8BUzG
         EggFOKX2fGQZGRTFgR2EQwYghFZ9PlfDZFw7ZUILWZ3hDzlFFOQXD/JsrAyRZ4+PBMvh
         QHY+rn95rKcXl948sRu2+9UOKyyRefwlSsNo7i1+9zWehj36+vVtSTXQSzl6BgEpQ/D9
         GjFVT69XtMlnzhy9Jb+Eb24lYhMZnr/bV9LnlVKV5El2yRXlA/o8IsvEzfK6mBU8ZXKn
         rFiA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=9lsbm9ozcbMzbuxl5vR3w+ok/ykkcfiu2b7nlPByHss=;
        fh=j7qE0RlvzNR5Qm6xA4ehUDBqPqcz09gsE3Wa6zaxdUU=;
        b=ZXL8T4zTYlkQnNDPwCSxZ5nl8wA+eQq21Y2PLFYm3Kz+mxE0bHD7ABMXFAl4PhLG2s
         cdgZiUaJ6EjLKEaXWQCcDtYDWBPUdi/vSjL1xxW8PK4OyqY2cK2b66iFSI3MDTEG0ku7
         sMu7qoy7dEZkEFQuiUHzxH12kNxVUGuDaYnbX5I0l4UuWqv2NQ1sLCdVOM1eZ4+RqR2I
         xbMVelpHTCDkaO2VJ09wHgcwknSYp/egnKhCN2SeZ47jVcWWEWy2bUvTPpVE/5eseBR3
         wG1ztfEsv+8lEb7vq1oDheL6T63pKFjrCWPGisChaBMx/axP1SI/tkb+bLuWnYzi8lLS
         IjDA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797335559; x=1797940359; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9lsbm9ozcbMzbuxl5vR3w+ok/ykkcfiu2b7nlPByHss=;
        b=GrOxb77BYB9atUFI+KuOXWtz6gGyWILJY6hRJa4e+dmzxvjUO2kI6BOOjLZLlv4pN6
         KPnO7mpENhgFVjyeuozlWYhIN6c2mKOJKhFu4JfqauQ2MeCU2CdheS7KMyyVSfoFX0bb
         3h/vfyggjBLqCATDqwWIiKgbZgDzbp77MD4Lq6tAn2d4LcdEYFzfO1yue3rU/dRXTM2N
         t2FbpB2PHiUxNdeLx1NbtKlB4H8czDbr04DXaIAHSzx/46Co2C68AxhoE1lfvIaMar+2
         TalGRoE/22xUnHPEgEJLbag6vtPQzh8DEt15zRi3zSKHeYUUsD9LLo3/wZJdzo/wW+IY
         5fvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797335559; x=1797940359;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=9lsbm9ozcbMzbuxl5vR3w+ok/ykkcfiu2b7nlPByHss=;
        b=L4KELj39OSAG8eKzn23CBnEWQv8+RQIl6Xal71xRzY42ueCnszsmsVH3a5gflnPiMC
         UULZD1DFsHBHIps3mDFryn1yEbXnGKKyQ7qEpu2tjjeT12/+ipfFHNZNvMOWnZvkFKLs
         nrnmGRxEZ3OEUuOMxUOs74hDD4A63NEg4PKZyrgsBHS+cGxWko2i4oR0rp5sDtDflluE
         ObjJwwazqB+w1QHqKGlD3BTSMx6U2gTIHaajOm01Xq87U2TP5yjRV5fjgv20eumkgmy3
         +nDAPIoeJQvQWe798Hnecji3NIpaWbwQKp/C0GLtMvTTSYnaBklBxEWFndDDKwp1SADH
         o6xA==
X-Gm-Message-State: AB4q+uGge8AJ6Xhrf+M4lz//yQrcHQcSE1vajOlTtuEz01AzI3o1qYAg
	ZOzRAHBq+nyhtMT7jHgxGApVUyXHzGFlfWEvDzkY+XTJPSHag2u+9/xo5SGfLo2WEqf2acnFkQV
	SIDuWa1qaw3H38tAvMZ2RO/XTbzwR0Jc/y3As
X-Gm-Gg: AZFdTZdpWPNtRdzxvkUgZJcvuGrd/R95wclvPlU2qTbPyudHCnOQZuR56fumdnSrb8U
	7EgVvRTpc9z2dJeiM8OxvHqJAuDRDyp53pOaTy+S0eKHY4hgc1QkPZHy4f6Ctq9DxohRhL8nKjd
	7sQceHI+5teS9FvoCHW+RCe+St4RV+20EWXogK5AbzljQIWgsL9kc90N6UBIvgaDJZqbkd+Rv9h
	6qhRck8GJo+bZ5eX3AQ2qmlw4I9BT+Dddp+s/GmL1hrr3vpNDbp+PgLPADpQK3GT+vkWNF//uxO
	MrARcSIOs5J0tpuR5rKjsIfxYP0qb7Lexj8E2sximgRKKjYGtQcI4ZwpxBB7VsTBKd53YHwUtcj
	EznLci6KopKpIAuSBkBaDaLhZED4QKwZfR6IFBv1gDQGlsXArYTR5ab3PT5m5lxPkYjQ9Q8rkHr
	gaBh39ru9IM8ovRKLWbULZNS1frQ6WTnP6wcJJwuKCT4Agrr96CtbpvsXwhterc2Mrb45nig==
X-Received: by 2002:a17:90b:3c0b:b0:3b0:a3eb:759d with SMTP id
 98e67ed59e1d1-3b8ea00f5c0mr6643501a91.10.1797335559187; Tue, 15 Dec 2026
 03:52:39 -0800 (PST)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214112640.532744-1-phucduc.bui@gmail.com>
 <20261214112640.532744-2-phucduc.bui@gmail.com> <sashiko-outbox-268456@kernel.org>
In-Reply-To: <sashiko-outbox-268456@kernel.org>
From: Bui Duc Phuc <phucduc.bui@gmail.com>
Date: Tue, 15 Dec 2026 18:52:28 +0700
X-Gm-Features: Aa3M54q5KPbydAWWa6GbORi4gFjtkbDuxZ7mgdSRSVuQJ48D0MExECpITWWbmbk
Message-ID: <CAABR9nHyDzVqFiSaxjDSvt_0OV-5mAWTGmY0f4ouYLRQnA8Kug@mail.gmail.com>
Subject: Re: [PATCH 1/3] ASoC: rockchip: rockchip_sai: Hold a runtime PM
 reference in IRQ handlers
To: sashiko-reviews@lists.linux.dev
Cc: linux-sound@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> [Severity: Low]
> This fixes a bug where the shared IRQ handler accesses registers while
> the device is runtime suspended.  Should this include:
>
>   Fixes: cc78d1eaabad ("ASoC: rockchip: add Serial Audio Interface (SAI) driver")
>

Agreed, I'll add it in v2.

>
> [Severity: Medium]
> Can this cause a level-triggered IRQ storm during runtime suspend in
> slave mode?
>

RK3576 is currently the only SoC supported by this driver, and its SAI
(version 2307) has no fsync lost/err detection, so it is not affected.

To be safe for newer IP versions, v2 will also disarm the detection in
shutdown().
