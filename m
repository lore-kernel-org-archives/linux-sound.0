Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795989542;
	b=C/ghbw4Pv9v9lDPRfEYGk29xz1IsoAG4Qq89WZORxYRnJy9IgeYBCjLLgW7sfhl2AOlT
	 n2/x3WGk8blPpKRxhhNxUVq7RHIsQ8Jct8DioIJ0MJDesBajGLXg50wHswcNwR8JPEkII
	 piUpoEaXbrZ8KNv80FZp6da11VrmpVf9Ct24XDSFrbwmtUTbXoCshBSwZuFEq2uMtame7
	 VRQAM9TRI3V2HkZij+Ut1852tNg1c0GFh9WB8fQrsIkZi9ujOFI8erW1wnMRqUVSwb0OC
	 K4njjk81L3WsPUI3nNie3cpJiCj1XyE3kxGBrx0SXhTzOPdVyDq9TBX7gFX7e1NAM7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795989542;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=f7Oi2VU29VEOxVu5vVtP0yO9atW8ypM08g5NucaU90g=;
	b=2ogBwtY/N/umbvpKFzjnOoz5b2DHRMw8gkMPVOBZLdSCsLdUquOl68Oxre0yQR1PqQFF
	 DD9gdctgPhLBih9AFmCsOoFw0zFJx5zgKxR44WIzm36wSL6hdkXH6shuIHVYD0SrfdzsV
	 CwNip9EuqwTr0o+JE960ZBbJciO0SiIjW567FMb9rb3xThM7Epxenko21JTQU24Aw8ei3
	 tTmAat87Bm0xJ20d+jxtS+7uzVHIyhFu93Fa4l5jIuRINqgwnFRogbyAq1nT6vk263LuL
	 RWMf0u0lST2mzRy41JaekCh61xNKdeMFV7ukn726o8PUFOdLt9bB/4Bi5u1CNkbqSig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=telaak.dev;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E137E606A329
	for <linux-sound@vger.kernel.org>; Sun, 29 Nov 2026 21:59:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E137E606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=telaak.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f041f88577so52190565ad.1
        for <linux-sound@vger.kernel.org>; Sun, 29 Nov 2026 13:59:01 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795989541; x=1796594341;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=f7Oi2VU29VEOxVu5vVtP0yO9atW8ypM08g5NucaU90g=;
        b=MFilI6o4Xy5ONA+OOe7RqPeDqvLkhU+qamYsMR/8n7/m15TTp9p5usGv6CozujcNXW
         LKI8f3nmdZv73RMTaDNRH7ynAqpNkBpJo1h7W3MTNoDOEooZd4sl3hqvPwUHtoUqVJzu
         7NjaFUnMdmiCGBcIzOk+E01QD1U0fNUgq8gRMNEMLCQyQyMrkcqD6WMdEJHPcrM2BXoI
         Eh25eNIzkOuDxh1EuzOgNFS+0M1pHumVvQlr2KSrF4xJMrNcxjf3V4G+qwKThf0rDFzk
         VMxQLjl+L4a0P0qrL/Ee8IZF0qMvID3WSHGoDTsILMtKVoiqeeb6BxGXyiw4oH0POvdJ
         W8Ww==
X-Forwarded-Encrypted: i=1; AL+hErErltFBqIHm4xmwAvLe/4d5xyjobQCvx8ZwNCo7gTMjnXI6H24zrhlYnQ3DkUxoNutS7dqjXnFVRLPyPg==@vger.kernel.org
X-Gm-Message-State: APuU4Z+wgP3SyISdJv8sGUB+Pr/A7UXDvUUh4lilWPsk3mpQ/M3Aylkw
	GHa7gjiBpOXko48zupF/jqFFVUX8b6dSS17d7UrSKG7+ETeXKMhdCKz0Lw11PE7+
X-Gm-Gg: AZFdTZc2Dz8u9G53RgH1GP67q71nRKq7zpMuledNJ+wYtcAhyAoKOlr8I9a9iwDphno
	cmRt2HI1GJ4DXQrELKVO1ZRw3n2/3C51ab1gvk/WqjqmLMsP+dHmvdoxmV1RnKq7Kt/YlVU4b/l
	IIf33T2NksiW5AZi9Hxz369hNrUNsX4QnCOTzxK1uaT8HR68plf/T//XTUQKsdTnF7+brRn+m6y
	RhmMLiTg1kfcAcfyT3lxb+BG7q1N6Rw7Atx12reaFRFqV5IVuFlK+MTQUS7P44G4h8baYzmUf/O
	S1UrfWUTnyOMFybEZGy8PTWhs62nMexZXi5BjR4vjVWNj8KkvA+Y691ltmZlfL2u4zeDgpKhEQx
	VL+++KbHoeVLTYkrP85gRflGbcRNFgwEMmaTciNBxYFAFK/QagPYNAaiDiZeePcKmBQ5Icl2LjL
	zGTxUwVkS2WbQv9D+fvCOyz/O3SKEizg2nMVAzh+rjfrrPgHPeY4bN8Wkx9ZC2MJVLDJnWUWRnH
	0XxsHX+sNgykje6EQ7BbUVHS9XUtjDsuh1eO5VF69FsuGYHmhrlzjwqwDypmvtRGBX8N4ZhyyMv
	LuZowDBThtZefmCZVPy26DkLfuSjzM2SHxOYxV8Te2O9CipdSoZdI1LNpi7HBXXWP06JYU9FRJ7
	2SBwRDS6HICicCaEm0VdPCYYfPsNwkBVPEjuMQOZmTnwGJdyfXUpKdrB8hURz4H4qbRzvPd5v
X-Received: by 2002:a17:90b:5287:b0:3ab:9c73:12e with SMTP id 98e67ed59e1d1-3b41c7c22c0mr31448618a91.6.1795989541286;
        Sun, 29 Nov 2026 13:59:01 -0800 (PST)
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com. [74.125.82.176])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405d97356sm51047428a91.13.2026.11.29.13.59.00
        for <linux-sound@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 13:59:00 -0800 (PST)
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-3866a784546so13854587eec.0
        for <linux-sound@vger.kernel.org>; Sun, 29 Nov 2026 13:58:59 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGMEKv9EcmXKJzoapq8lQ5xm+tpl1ceu8f9tWdhX/8NDDbqPEoiJYtXtyPakbUnM7Uci4ytDkIPYZyabw==@vger.kernel.org
X-Received: by 2002:a05:7301:391c:b0:384:df31:69fd with SMTP id
 5a478bee46e88-3856fb6a672mr35426187eec.14.1795989539346; Sun, 29 Nov 2026
 13:58:59 -0800 (PST)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261123-omap-mcbsp-tdm-slot-v2-0-3e3aae215952@telaak.dev>
 <20261123-omap-mcbsp-tdm-slot-v2-2-3e3aae215952@telaak.dev> <ca701bc3-7651-4cde-9694-5d48d540e27b@bitmer.com>
In-Reply-To: <ca701bc3-7651-4cde-9694-5d48d540e27b@bitmer.com>
From: Joseph Telaak <joseph@telaak.dev>
Date: Sun, 29 Nov 2026 16:58:48 -0500
X-Gmail-Original-Message-ID: <CAPY4CJ7X8nnLmQgBN91a05kd6aTZXAxC63pAf2DULemwfGjYrA@mail.gmail.com>
X-Gm-Features: Aa3M54oviliFwPbzX0s9q7PkushjzBH1u-DJ63XdA-LUkFx6BIsdbKQtMtoDgRQ
Message-ID: <CAPY4CJ7X8nnLmQgBN91a05kd6aTZXAxC63pAf2DULemwfGjYrA@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] ASoC: ti: omap-mcbsp: Implement set_tdm_slot
To: Jarkko Nikula <jarkko.nikula@bitmer.com>
Cc: Sen Wang <sen@ti.com>, Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, linux-sound@vger.kernel.org, 
	linux-omap@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Jarkko,

On 11/29/26 3:04 PM, Jarkko Nikula wrote:
>> + /* Rate and sysclk the slots were configured for */
>> + unsigned int slot_rate;
>> + unsigned int slot_sysclk;
> Is there need for slot_sysclk tracking if omap_mcbsp_dai_set_dai_sysclk()
> would reject changed frequency whenever mcbsp->configured? Now it checks
> the mcbsp->active case.

Good point. I added it because set_dai_sysclk() only refuses a change
while McBSP is running, so the sysclk could still change between the two
directions' hw_params(). Refusing it while configured covers that, so v3
will return -EBUSY there and drop slot_sysclk.

>> +static unsigned int omap_mcbsp_slot_sysclk(struct omap_mcbsp *mcbsp)
>> +{
>> + if (mcbsp->sysclk_fclk && mcbsp->in_freq != clk_get_rate(mcbsp->fclk))
>> + return 0;
>> +
>> + return mcbsp->in_freq;
>> +}
> What is the case when mcbsp->in_freq != clk_get_rate(mcbsp->fclk)? Does
> it mean below omap_mcbsp_dai_set_dai_sysclk() is called with incorrect
> FCLK frequency what SoC is not using? Maybe mcbsp->in_freq !=
> clk_get_rate(mcbsp->fclk) can be validated already there and return
> with -EINVAL?

Yes, that's the case: simple-card's mclk-fs calls set_sysclk(cpu, 0,
rate * mclk-fs) in hw_params, and clk_id 0 is
OMAP_MCBSP_SYSCLK_CLKS_FCLK. McBSP has no MCLK output, so that value is
wrong for it.

v3 will check it in set_dai_sysclk() and drop sysclk_fclk, along with
omap_mcbsp_slot_sysclk(). I'll refuse it only when slots are set: as
clock consumer McBSP ignores the sysclk, and a board using mclk-fs for
its codec would otherwise start failing hw_params.

Thanks for the review,
Joseph
