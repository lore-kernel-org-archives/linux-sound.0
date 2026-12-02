Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796199568;
	b=hbuxlbgzXFqfxSiLI7Rw/rJNX9dkZu4jKor9+N43kkFPn41Llz7knaIqAEWxz9fXT2NM
	 tVWyEyJ3CHtL+FqMm+JKLI7OqJsJPlOFwlYb/EdSTWeedw/GGODImokrHOdvha489Nard
	 wN15vJqXgWBHWSS2K7pdoHYG87IVX08UfCnd/IYiMgHklbLvGlTZpnom855HQNgRaFB1B
	 Mo2n3s2PU5XCoPHye1/kDWsEsoZ4FpJpq2Ehoe6IwPpCLSOmjACTkeUwOaPOTL5pYH1hL
	 UhLl7jAzZOFflSOemhCMksPyzAC4lj/EAmyoUqT9zH4JYpploK8wdxQ5RogJnhVr0rQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796199568;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=fuZq2AyrsDK3UvExB1RwCJOUxYXJUzoSfoBzBEDeSBM=;
	b=XzTWWGy++tFuoLKTo9xWRMTqHWEGPShqTOp/u+3/+2uz73mczfuEW+LKk4LQ8Bz885hX
	 CAz+yimle+h6PntGuW3Ij+77J9zjBFLZX/3q1ZDcNzvlfuXUlAzedIZXrRXUoaq9RYHeS
	 CcUconPY5wC41YWCNASZ0Sovk8FpDwBRlkqeXOsRDQXbHugaZW/JQICdOMQEsV2WruhJA
	 7w0ro0Bm+GrOEYjHrOWaGBiW7od2sgsrtLRx2Qph8QfrX4JZoWkXFuvVt0v8KXbPsfiVb
	 imj1FVPXPNnzFljer6GdQo/zzcUD4l3vrLhSFpcjA/sAfM7MZ2Z60lvcgguOxLde5SQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QPBA4B4P;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 089E8606A32D
	for <linux-sound@vger.kernel.org>; Wed,  2 Dec 2026 08:19:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 089E8606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QPBA4B4P
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f0414c1062so76528285ad.2
        for <linux-sound@vger.kernel.org>; Wed, 02 Dec 2026 00:19:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796199567; cv=none;
        d=google.com; s=arc-20260327;
        b=A6iErSdWQyJDUyTQt4DLAIxR0Q8UrsfoTBm263YVZuz8pxT2loRa9cU4JTje5tWaIb
         eJZxdUJDfDkY+2fof+9Z1I3VXJK6igINNtoFXkoAW8HxzPMfd6dizYewx4Q2VALMPgJO
         x0bb49PUukH8e1qsMNW2djtwhj2v+Iu5NQHEeqAk05pLXMwL3EeygyvxMqBEy0dIiYIh
         Qg1oPiHlRAmO5/bQUa3OVbrSMqIToyQtjhBbqwciyoIrYP2aB+OHjjsXIhXWjuNFTVWh
         CW8QH5TJo0PdIEp3Q5mP6Lb8X9p61P4RLAcLgDjqSHMCdDbQenZhM9eTazT8wNDLfIwd
         xrEw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=fuZq2AyrsDK3UvExB1RwCJOUxYXJUzoSfoBzBEDeSBM=;
        fh=muB5O58rMyo6UwWPwvtrRY9b/Ro0345GhObUtgFeg74=;
        b=LP58N5Vr9mir5mFZn1y1LZCZKosh/Mj2LILniT1kBbLtuU4me7TnQOiRLF+SHXdJva
         sUSLQc5mATXFNtI8o/nv6JIXOcLuH5qCzkNPA0Esynw5vgV7HJBfHCj5GazSRj3/z8nM
         Y7Xezj7LNo6k0yfFBZ+a3PXEYhZOEEPu3z3Shc2eA7YzvxqkrcqZOKIzmKMJ/q6wXbZx
         W9H/Qx5rYkrM6GO5Eky0Cq0gPc/tU+WBvR2D5oFkGsXhMSHHVQB15S0jJF3ipXABRRmg
         P0t55pD06pgjDAaj8wMxD1JOTIdoSaAfrjpTZE/IBwk1+vdmVF7l3M37MUC32W1Yu3VV
         kC7A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796199567; x=1796804367; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fuZq2AyrsDK3UvExB1RwCJOUxYXJUzoSfoBzBEDeSBM=;
        b=QPBA4B4Pnw/uVaY8sXc3F3Hk3juev3NfVmiWBSNyp6UtMJTlsrpzpvZ8gpW6Xu3A6i
         DSaFuLBQa/e8p4aalSHADm5PEWysZ6hZCjc5jvRKHu23cST0gubUBL1T0vij6gu08UFt
         JBuwvFSTAIjnyw6q6HxnLjFiCI1gJD8o6zlzS2m05D3cZzN2gyO/wGn/A7fArhmOsdZu
         7jyekwlVMfLdCzq8rkb8fKYCaoZmjghn5sG51mZx0az1fruely1VQBMiRoV5OR1CbRjk
         pZ08H8M9a1kbrH+DA51KsPVswjkmCi10LhkzW+pE9PtC7NUatjEzApHS5LvOCKVB5SlP
         Ve1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796199567; x=1796804367;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=fuZq2AyrsDK3UvExB1RwCJOUxYXJUzoSfoBzBEDeSBM=;
        b=QWq/hWKcWjvcNSNksN2F27Es7JuQNBRpXZ+Fei2QiatMsklKV3wGNMXR6TeirF94aM
         2Q1s9VKfPoxbkeIrpqZ1xfILOcDs5eA1mLjbID6FownkQWiPrMQ6zzsw+qQDorcm9y1D
         G/Q1Nd47mpjKoVJH4jMHMIWY9YcAD1uW4u+kUi0FGaX7HDGIKBX9XdHlPOvNhtn70gEw
         E1xbt9S+LCGjTPY8wZsTVxMxqRJ57H3zwjA/JBmfmqS9fgN5QlpbaUvklTXVtwJrphuD
         R/9PuduzO2S9OGaH58r3vwk9dujHFkO1pQ90Gndykpi48oXXc6+jPrzwJCVeWpcBJbdo
         96CQ==
X-Forwarded-Encrypted: i=1; AL+hErGLlKDMzxePetuylQ3ePmBxFGczbCO0QnkewrTcpKK/tbIaUnhPTHILd5eCz32QoKaihIPV2ZX+KPoS6g==@vger.kernel.org
X-Gm-Message-State: APuU4Z8HJ8Ur43yjFAy0qUoqyrbVAlmF4xVthC7wr4HO5ATfRLTP1ZLs
	yXysI9knt4+zPdR6pgpLeCqKEu67I004XkYm9XNnydzdrgcfoXgtPcnn3WWfEHDM/C9vBXTyD6X
	CjVT+eujUBuneJcuyQp1hlePRtXZbiRQ=
X-Gm-Gg: AZFdTZfC1vZMePwJ1bVuSFx501DyhIV6t2cs87XxiOl0cIi13wvB6sSjquxYyYC+/qz
	NK3a81Dk/2j1uKXUqoOl4Fl3Wc+7FbxPpJ6fcz858r6O4we6DYVQMRnV4ANsfQEbgmdLSErN8yX
	5YKDiM0KINuwccnZr6f1ncNIZ2bNrgNnKZUM8jAHcLcJfs9jN1ZfRREQ639nIJej50b0z1CB06W
	YCX7mlNR0WuyQLmddNo+0lmMq3k7i91yXav003Vn4fQD1rTdATpthn5oAuARpqEyWTclCr6YTdn
	qt3mrv6FhGeRZyMZOBHMcb1JKpGXbjXqzQZVPnTWt5hmOiPJlNYyvCq86gU1aJ4NbeJJbWUwlq/
	SnTmahNt4nRpYnqYud84ifZ+CToM0mlR3OctkJIwz+eaCi4ortI3IAGMgIBgYXVfN5IxJDf4q1K
	0EiB8d9tqbGN9BMEJljBIqYMfsLPd5HIDSzxvUIcgWh/hVrAoG
X-Received: by 2002:a17:902:f70f:b0:2dd:ad73:5b68 with SMTP id
 d9443c01a7336-2f03f11823emr374354575ad.24.1796199567114; Wed, 02 Dec 2026
 00:19:27 -0800 (PST)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201-s2p-d08-v1-1-e6905d3dc4e7@mbzuai.ac.ae> <wvxnbkdpSfydRP5z9FGUhg@collabora.com>
In-Reply-To: <wvxnbkdpSfydRP5z9FGUhg@collabora.com>
From: Bui Duc Phuc <phucduc.bui@gmail.com>
Date: Wed, 2 Dec 2026 15:19:15 +0700
X-Gm-Features: Aa3M54oJYowR96tpiJq3QEwg4kFTVS6uepdpDQi3Svi8kDJel_pDOmReel91MMc
Message-ID: <CAABR9nE+YSjdWG4nLiGmZz-wtHhpE-cO4_4VrR3CL17v+hTKgg@mail.gmail.com>
Subject: Re: [PATCH] ASoC: rockchip: rockchip_sai: Fix hclk and runtime PM
 handling in probe
To: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, Heiko Stuebner <heiko@sntech.de>, 
	Pei Xiao <xiaopei01@kylinos.cn>, Sugar Zhang <sugar.zhang@rock-chips.com>, 
	arina.kharlamova@mbzuai.ac.ae, linux-rockchip@lists.infradead.org, 
	linux-sound@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"

Hi Nicolas,

>
> I'll leave reviewing this one in-depth up to bui duc phuc, who has been
> sent hardware (by me) that uses this driver and has done work wrt runtime
> PM handling in this driver already.

Thank you for personally sending me the board. I really appreciate
your generosity. Having real hardware to test this driver on means
a lot to an independent developer like me. It's still in transit, so I don't
have it yet and can't test Arina's patch on it.

> > From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
> >
> > Probe powers the device up by calling rockchip_sai_runtime_resume()
> > directly, but runtime PM is not told about it and the status stays
> > suspended. The pm_runtime_put() at the end of probe then does nothing,
> > so the mclk and hclk enables taken by that call are never dropped: both
> > clocks stay on while the device is idle, and mclk stays on after unbind.
> >
> > hclk is also got with devm_clk_get_enabled(), although probe drops its
> > own enable with clk_disable_unprepare() once the device is registered,
> > so devres disables it a second time at unbind. With CONFIG_PM the two
> > bugs cancel out for hclk; without it hclk is disabled once too often.
> >
> > Get hclk with devm_clk_get() and enable it by hand, as before the
> > conversion, and disable it on the probe error paths. Resume the device
> > first, mark it active and only then enable runtime PM. Use
> > pm_runtime_put_sync() on the error path, so the device is suspended
> > before devres disables runtime PM.
> >
> > The two fixes go together: either one alone leaves hclk unbalanced.

As for the review: The analysis is correct, and I checked that the clock
enables counts balance on all paths, with and without CONFIG_PM.

FWIW, it addresses the same two issues as the patches I first posted in
June, which haven't been reviewed yet:

Fix unbalanced clock reference count:
https://lore.kernel.org/all/20260722115250.62588-1-phucduc.bui@gmail.com/ (v2)

Runtime PM status fix:
https://lore.kernel.org/all/20260722115250.62588-2-phucduc.bui@gmail.com/

Arina's version does both in a single bisectable change with Fixes:
tags, so I'm fine with taking it instead of mine.

> >
> > Fixes: cc78d1eaabad ("ASoC: rockchip: add Serial Audio Interface (SAI) driver")
> > Fixes: 03b778d19948 ("ASOC: rockchip: Use helper function devm_clk_get_enabled()")
> > Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

Reviewed-by: bui duc phuc <phucduc.bui@gmail.com>

> Entirely possible that instead of this
> mess there's a much simpler solution here, like setting up and enabling
> RPM earlier so this manual accounting during probe doesn't need to be done
> at all.

Agreed. Enabling runtime PM right after getting the clocks and using
pm_runtime_resume_and_get()/pm_runtime_put_sync() around the register
accesses removes the manual accounting and the manual hclk handling.
For !CONFIG_PM, the device is powered up by hand and a devm action
powers it down, which also replaces .remove. It also moves the IRQ
request after the device setup, since the IRQ is IRQF_SHARED and the
ISR reads registers.

Roughly:
-----------------------------------------------------------------------
static void rockchip_sai_runtime_suspend_action(void *data)
{
        if (!pm_runtime_status_suspended(dev))
                rockchip_sai_runtime_suspend(dev);
}

rockchip_sai_probe()
{
        /* resets, regmap, irq = platform_get_irq_optional() */
        /* mclk, hclk = devm_clk_get(): no manual enable */

        devm_add_action(dev, rockchip_sai_runtime_suspend_action, dev);

        devm_pm_runtime_enable(dev);
        if(!pm_runtime_enabled(dev)) /* !CONFIG_PM */
                rockchip_sai_runtime_resume(dev);

        pm_runtime_resume_and_get(dev);

        /* on error above: pm_runtime_put_noidle() and return */
        regmap_read(SAI_VERSION);
        rockchip_sai_init_dai();
        rockchip_sai_parse_paths();
        if (irq > 0)
                devm_request_irq(..., IRQF_SHARED, ...);

        pm_runtime_put_sync(dev);

        devm_snd_dmaengine_pcm_register();
        return devm_snd_soc_register_component();
}

/* .remove is dropped: the devm action powers the device down if it is
 * still on, which is always the case with !CONFIG_PM */
-----------------------------------------------------------------------------

As this is untested and changes more behaviour than Arina's patch,
I'd suggest taking hers as the fix for stable. Once the board arrives,
I'll test her patch first and then send this as a proper patch on top.

Best regards,
Phuc
