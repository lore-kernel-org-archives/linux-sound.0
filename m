Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797856986;
	b=Q4rpEiF3E3sAyr8EaoRqUiqNBBFZCoyLrYtIp9On2FuL9qoWfgkQo5zw9ReEUhj44A3T
	 9uJYjkgb35ylM18Rf60Jqqg9+8Hs7pyl46h/dBh8qu92spW2Wc01OjD4BzQmvHSzYbXZb
	 38uHiosBukqY97GAXH5YMdODWqW1fjsGpS/aKHpqZcLk88miENmH8QacQgRQff8R+zNwQ
	 f2F2Z/j2EL8p6BgnA/CShscNPc9Ib74P2Lje4lySVyKrOyu+w71z0EtBq5g5pULlCxKGS
	 Gy6fb2Hl8w9xw122c5oxIjqPt0cJDNzWcPuXkxIKqJSOuUAD9uA0kqRcUP/p2mwwfrA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797856986;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=l2F9Vxj19ynitaAGh4qWI923Y3ixpoBnJ6pxIFe6iUA=;
	b=VpDB1cGWS5B1GlAWHe/3Flqfj3ajhfJhcGWnWGsdZgCTJ8ICeooo7NzWoClcwGmIVlqR
	 fOfFdi2xJWRQ4gnjEfuOIyQWo+xF5K/y3ibYFzR/OprZXSAt4sfPg8vgN34XVizygFN4n
	 Oo4eGKInDeuN6gn5UgNDgsegASQaA15IzzAX9lzLhBfW05qtV84ODhzWQaIfMgSSYFYSA
	 0IvMVQgbZDtopDxI5AWcPbiFgb9OeUC+Q77Cd3EDAawwCG67UBbH+Im3m5o6MfosiIDbr
	 tn0Oo2ZwVHY3P+5G7kZ+cKwMTXiqERV26KaLSCRTUL7PQWvjCH42rHnkpaIk90AyFKA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XOkauxEm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB1C5606A31A
	for <linux-sound@vger.kernel.org>; Mon, 21 Dec 2026 12:43:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB1C5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XOkauxEm
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-55e717f7c9fso45879501cf.1
        for <linux-sound@vger.kernel.org>; Mon, 21 Dec 2026 04:43:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797856985; cv=none;
        d=google.com; s=arc-20260327;
        b=n8fjp2awGWyVt6yTogHe/QJ4emdcvL/O4OpAFxoZCv4z/ydowKvX5DvlKppGALzLxx
         jyaITJ8f2TJkl+nEZkY3gGrB8zzEZA146LLiGZ+B2cffS7pzrFkysOqRp+CYAUuN7E2k
         FAfy0hYAbNaAmkmqj8jxiVT0mC4ETeaph1DVrRV0Ox3riAYKN5fobEK07OdWROEL1fuA
         KdPNvq6zzilabhk4nEp7ihslrlhJj/r3rbQM5gWBGcCswxpuJKjWwmUw+zjt/LN+9ky4
         Dau+AMDyGT4JiY5XyCYuHT/t5Gz1We7Y4rODmVcdKE9LgFgXmGjU3z1VD/t8BSc/aIXu
         CXXA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=l2F9Vxj19ynitaAGh4qWI923Y3ixpoBnJ6pxIFe6iUA=;
        fh=sC9pvmPAI82t3QAgQZlGlWchMZ6hO57WlvWLsEv16rw=;
        b=TzxIZM0UNG9X6NB/Zmvuq6U7pK4NKeql2jtPm1JpePFhmx0JsefmXp1UzjIOAkDWpH
         2gr3X+si5Aaj1nA+OGexCRhKq6lGcIKfHnBJgubBjmUpc9UVywa2ZRRvpBIFZAxraCT4
         zsrSgPtTut/TZzbyGxzYG6ryHsh9mgBUdxSHFnBDO1HB6t9PN2StwJBC9RXgafT2g//M
         1tBHBzu4E28ZoKSLk7h7amhN0OUWJH2wj6AgqiFa7T0jb1sqHQqGXuNDDrOb/RY+b5Zr
         rBkXTwTGiVEEgDUDVWM+EBcSBuiIMUyo3QG0qnQW2sigIR2yIS1qcjz4IVX3cmmrAlCN
         46MA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797856985; x=1798461785; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=l2F9Vxj19ynitaAGh4qWI923Y3ixpoBnJ6pxIFe6iUA=;
        b=XOkauxEm/wqDHafDceQKY0PSpNsWXcl3GJ3rH9iQ11s9GhM1hDbAwjgAXjWkcXwLBm
         jUt4sQsciNl5dBxeJ1WawEIoKK/0vd3xkTtR3CMGtJu+cjPyY+m8nPSmfUy9mNsXZph8
         Ypf5wouV9eCjHZtTKliZ3c4Emn+r3eC0H769kdKgAGSD/lW7Y/CbOievYPifPzgqjCph
         zCN+Fw8SKPhZZWCutw06DAjLiAcS+pn2lm5/fj5UGAQIsChrwJVX+GdV8Qdiqw9EPWW0
         N8b2Ynl3VNQbzLdjZfZf4l1poIO21XD94azEFNWe/Sis5WApmad3OY1ENYmNAmezd01x
         WzUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797856985; x=1798461785;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=l2F9Vxj19ynitaAGh4qWI923Y3ixpoBnJ6pxIFe6iUA=;
        b=PoLdupiSKcAP03liHckuKMIKJX6YTqVWd/zFf82fGeBskpjBJY9b49wsKba51O5o/5
         /huUOXGCJawn3zk4xi2nvsyB/CHBrqxu4Oa1ugzL88bmC/ly7c8DFx77u+3qnCiXV3oR
         7cBlX/z4AZdhT+cx+ozFO/JKNP3pbRlqY3huQrya7nKFn77EoXQ/GmQeBky+6Y+Fl5Gt
         nuj1aCvo3LhY30L1HEVmHMAB1FAFYdjNCWD8yKDVgRQo/WctoX5jXRpIf5IopBheQKXW
         6KxINoCrrNscvuEQUOqYVCQNzabVV67OydS7pLdPjDWezWWGhHUNuKv18N3JMsEBRE/Y
         /P3A==
X-Forwarded-Encrypted: i=1; AL+hErErO0gcD66kU1dDDr6JjTKFn/qnENNGpJxjRT2sNy29rzbm84XmkyLzu8f5RktKmvK5eki77Dk8x+pCEA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHw4bqqepQnu4nOgwGvXvGAAlPJFXWln7NBW66tUj/nARJ5Sx1R
	oB+vV3KX2La8ilAyHwyzEPKBMZWKRE+u0tQUNmTjUMf3T6sii3iT/qN4N4SALzJAhaR48SmkGv5
	exT6Sy3MVELSxN/neBPitLufBLFfThbw=
X-Gm-Gg: AZFdTZejBFXdD02vT4bQevG+bSGfzrvhj3zI6NrUcSRawR8k+BLjNpUxIvxjJNdKgLO
	MxB/5qhLlrCgME6YJMbDbbfAbhk7fCNoclhefJbBaWiPMoq1FGHTS4Nw10O4+Pbj5u0vAgMWeo7
	P9vutlw/KUTtCX9KUeT4L500FRh92ebKSI29bYrgEvyImSTdbCFQhkRnVWJO/8ubuAx4g49JwzR
	H9unR6KnwMXdF+GDel4dGwxGsxKRJCX668sdOr0aeL74oecBYiZU7zLKT7Tty8dZKuATj/TFIQx
	8piHjhqe6yxnMOXE8bS9DzTc5t27cC9vSSuOdUerVKsQoUvEq9psziOpYV1pn8j4hxwrKgIHVuz
	QLBosUBAq2TijFY7Gn+TbxWtFjY4cNmhCQsB0n8VAeua8RbgGrbz57FtO4Q94mbsz4QGyWSxRDs
	0=
X-Received: by 2002:a05:622a:5cc:b0:560:70d0:9996 with SMTP id
 d75a77b69052e-56070d09fc9mr104269901cf.67.1797856984614; Mon, 21 Dec 2026
 04:43:04 -0800 (PST)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAKr_iV7VU=uwkZMZ5f9c=431DvgAd5yRMwSfpec3tqj44tEc4g@mail.gmail.com>
 <20261218002105.1141753-1-dcemin@nvidia.com>
In-Reply-To: <20261218002105.1141753-1-dcemin@nvidia.com>
From: Akari Tsuyukusa <akkun11.open@gmail.com>
Date: Mon, 21 Dec 2026 21:43:00 +0900
X-Gm-Features: Aa3M54rqFn6U488wwc6ahsK0eATZffk1Q2s0sAZBVX4vGogUniepVeJMX-wNtZ4
Message-ID: <CAKr_iV5Mand8P6S3XC8zOdG2CeFTbmwjCAnXyOXSGoxNpjrDoQ@mail.gmail.com>
Subject: Re: [PATCH 00/15] ASoC: mediatek: add MT8901 audio support
To: David Cemin <dcemin@nvidia.com>, Trevor Wu <trevor.wu@mediatek.com>
Cc: Mark Brown <broonie@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, 
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Weiyi Hsieh <weiyi.hsieh@mediatek.com>, linux-sound@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"

Hi David, Trevor,

Thanks for taking the time to investigate these issues and verify them
on actual hardware, and I appreciate the planned follow-ups.

I wish your platform continued growth and look forward to seeing its
upstream support mature cleanly.

Best regards,
Akari
