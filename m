Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798394057;
	b=rdMMRpJfpx1Ii/jrBhPxhXg28xgqZOotbmv9YRV2esH1tYi71MqJEyBzGwSKp/s1DC7y
	 yl5e8O6WxdisG8vDU6XmF+salPAgV4smB3/um1u/ukt7WC+coc2sV5qAlfWvAn2LbjvG1
	 T2xr+D3hBnymfPAmbqwQPnqnxSvH8HIsm86xHmRjIofXz3jS1/T2GWx6Dmt9S7uBfrpnZ
	 bpCG+3mmq13e/1knk12pKtG9qlcv346jHW5goyjhWr9ILOp8LwMpOD6D5m92xDJqH2EnO
	 RY07tlW0oXr4nstFafNcLMBEHCgH2r0JO22RcCqCANZSwVxHRKLIbMra+3t3WZFbQVw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798394057;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:
	 In-Reply-To:References:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding;
	bh=dRp38V/rWCuDNRTNp0RUPkEBlNyntN5myDypIn0JED8=;
	b=JrWeNe0kQVP3brPSaExJdKRLIkqtxYSHdRfSstEJAUYE1zGmPSd07Vd5oMmbx/HfR1p8
	 mfiJyHrIAO2UohVl7Z/84cXrVNY2yzvfDyLDmPBJn3d7parcGgiq6QquiMgnfsCW/f1hL
	 TKnB900rD3SwiYOagPirBMKJ09ff+v2c3hvEWcXwBqE1t5xMmHWMkF6FmH+SYVNiNQUnG
	 a4GAVjueQYneiZHFnsboRvwRSfHMhSD264R4I9Zpa4JZABfnktVLdhnsEMVanLXLbomFI
	 wflm72+IWKXnllnV4AtbAlI/lDY70f8VNWRh5jjy3Po0QPtgxs7Oy0Kt3H9aI70YmnQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oL10HRd2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.42
Received: from mail-qv1-f42.google.com (mail-qv1-f42.google.com [209.85.219.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBD3A606A31F
	for <linux-sound@vger.kernel.org>; Sun, 27 Dec 2026 17:54:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBD3A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oL10HRd2
Received: by mail-qv1-f42.google.com with SMTP id 6a1803df08f44-92483006dbdso50580396d6.3
        for <linux-sound@vger.kernel.org>; Sun, 27 Dec 2026 09:54:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798394056; cv=none;
        d=google.com; s=arc-20260327;
        b=Oqe00TSHNu61sKjxocta62uWXZlKLkCa1QYb0lVLX8JWjlpunC8AE4KL8lGVLziSua
         98J8e3T8xY+i0ze6/FhV+WkE27RS5XrgyUlOVGdV96fudRvE4EwWRZaU82BqU8/OO3Nt
         ihhM2C9WMzqPp3Wt0ZBgeBVBLJoFX1lgapXe2nl7X1bFkME+gomzujkmXJi2jzLAflKI
         6yClkjY55FLZEPo8XXGCL78FOkMwcNzgOzelB6onEei9m4ri2X7okkfywh9Apvvvxllm
         qWSsC5hSxdfVQYxDrEYOBUPpZK//08Fq029sFdBizSDCJhOuSlePEPmZFYqx7A81rcbd
         RSKg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :references:in-reply-to:mime-version:dkim-signature;
        bh=dRp38V/rWCuDNRTNp0RUPkEBlNyntN5myDypIn0JED8=;
        fh=MoEyDYoSm6Soq++dNN4LaKrgLkAwUzn3HaEzx+Myfc4=;
        b=qCiAaRWFj3X4+tnVVKiK5AgmblLcmg4SMaNoCaPKSUYGQmGo2/LtWVkmjepzNmRThW
         qba0wn75WTN2ybKgfZ7uL6q8CzsdL99UJPwaGTUlWyLysf6Yul6ME5kSfQMHCKe7X/9d
         rJLUbXhRc1X3FE/h4Ik6s2QS+8c2G1GarrTGeMREsfRdBOGyqP5IZUCMwPS/b0YvuWWo
         lZRVlyL4qf2vqPql3ylqWedvorT75ZW0c5uCTDxHwFUH2Lc+APsuAi3GDIUPjNVhBq/G
         665VzvKPvrOaFm7UfFNXOJ0QxQ1oR0X2kurB8hJMNwMChzqbOhY5WLba7BTG2/Cd4jXM
         oBrg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798394056; x=1798998856; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:references:in-reply-to:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dRp38V/rWCuDNRTNp0RUPkEBlNyntN5myDypIn0JED8=;
        b=oL10HRd2YXKXCv21vSz/Ah7fjJRnKH+TOE9mTB7JHkioowm0szkTPaxji8SiBf/n62
         mafEDE6vmF4kj/3o6IpWz2Avau/Ptwz5MG1bfiOee5Cns3jibEx+b743u61VTimkfPEZ
         0vNIxslSUcA6qcbpUOpVuzL0PKSVYzNdXh68hgLh67RK2UqyyH/8J2Pk6kjc+fMoMJNi
         qa9JmcTUEhcu5x7IfTqj33UujcMMgaF5jrdnqX47+ufbf1BbxFNte0u7F+RchTiawjfu
         t+gScB30kWd6ltwthiiRaxRpTqP+YTuvDAW11+wmXgF6jFpbyhsOYctRp/Y9fkuqpRgF
         ITVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798394056; x=1798998856;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:references:in-reply-to:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dRp38V/rWCuDNRTNp0RUPkEBlNyntN5myDypIn0JED8=;
        b=Q1mSFUE0PGWHzrls0g/Ocfh1KXsBEn2dgYz7mHVYRnFTNb8sahpgMsxVDKxiwzuhyL
         JQROIU37KpFI6FHN87DpGUgcYtGm6FUeoukwQASINo2OlPRNaGuZlr1IU03iWNap0W1x
         H7trBA91BCaEAyTvsPJolawRQE7HPtn7VWHP75LyWsERvaLuelOWfd9e9EJ8+gLnnequ
         EUX6d8QfPc7PNH2Q1siciWlHhGXj+9QOfJ/HLA818x/ZcVh4k++a99XzZMbVGbY0sYX5
         5tFHooTF/9l5L1O0yOiEnA7u2OA16bsdvweg+haDS9XFeHNbMN3wmR4pr36Ndp4YkxmL
         3DQg==
X-Gm-Message-State: AB4q+uG1LIGmcGSBvo3eBD4KeVjx3vyvRIZUagGI/c/lYxKupRYBSjsS
	rGNuNDXiSTvC4LsOaXoxXbayWISABzKjYn+oarqILexKc+wRITkuBa53A9uMhy8gr0F6SQvMvVK
	7WEYCpJ4UVY7u5K0CfbOtpz/PWVKMfCo=
X-Gm-Gg: AZFdTZdow5EgqxZUtzRqNk2ats69OGNUteuXZQEzINg8vqRuVQKH8AmFc8QycjlXAsj
	WWctcfm/wqGi/nvuvDolKbGq18II4PPankgtEJkYXpdPiXndTuAL4vHEv2LWplWPrTJpR040uih
	y3tnInUcfQhNzf1ExPYpS7ffeSOE9JBJ2I3nZ17BaVboak3aIFW+J8hZumA2VUVV78faOpuCgiV
	LpkbGqfShM92OYgtjy8r5sbUFovsbSo8mn/D3V+gr67Hut8FRzBJ5vpuTB7K49HZG11LEXuPO+B
	Frpynjc998L9JCy+dxvQWA7nsDhGCdttUXgXyqfCq8n4h8ptAT1nRdkAtchpNIhIZlvASuEMYAB
	XI9Lo3vIVhOEO7EbzwljHpl66Z8B5qMaIXP0DjWimXW5jtBdZD5amBNSJP+4=
X-Received: by 2002:ad4:5d48:0:b0:921:d99b:d94a with SMTP id
 6a1803df08f44-9249fe5dc59mr311801016d6.44.1798394055896; Sun, 27 Dec 2026
 09:54:15 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sun, 27 Dec 2026 09:54:12 -0800
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <sashiko-outbox-289684@kernel.org>
References: <20261227165941.197050-1-raunak1234singh827@gmail.com> <sashiko-outbox-289684@kernel.org>
From: Raunak Singh <raunak1234singh827@gmail.com>
Date: Sun, 27 Dec 2026 09:54:12 -0800
X-Gm-Features: Aa3M54ozVL6anzRpGHcRRGYcSSE1jNCSCCbxBxDja0SzshJhKrbgjdpbBUHsYMA
Message-ID: <CAM7m0msmQogR8A45QVPQSiYOW8xsbx5nkMrXDtaYoB5inCfDGg@mail.gmail.com>
Subject: Re: [PATCH v2] ASoC: amd: yc: Add DMI quirk for HP Laptop 15-fc1xxx
To: sashiko-reviews@lists.linux.dev
Cc: linux-sound@vger.kernel.org, broonie@kernel.org, lgirdwood@gmail.com, 
	Vijendar.Mukunda@amd.com, venkataprasad.potturu@amd.com, perex@perex.cz, 
	tiwai@suse.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

Thanks for the review. I checked my system and its DMI board name is
indeed 8CFA, which is already covered by commit c3b376ca7fea
("ASoC: amd: yc: Add DMI quirk for HP Laptop 15-fc1xxx") in the newer
tree (my local shallow clone didn't have it yet).

Please disregard both v1 and v2 of my patch.

Thanks,
Raunak

On Sun, 27 Dec 2026 17:04:24 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] ASoC: amd: yc: redundant HP 15-fc1xxx DMI quirk shadows existing
>   8CFA entry
> --
>
> commit fa490d137b69e58468db319f0b31f4bfbab6491e
> Author: Raunak Singh <raunak1234singh827@gmail.com>
>
> ASoC: amd: yc: Add DMI quirk for HP Laptop 15-fc1xxx
>
> This commit adds a DMI quirk entry to yc_acp_quirk_table matching HP
> Laptop 15-fc1xxx by product name to enable the internal microphone.
>
> > diff --git a/sound/soc/amd/yc/acp6x-mach.c b/sound/soc/amd/yc/acp6x-mac=
h.c
> > index 26a1e481121f7..2c9cbba185d65 100644
> > --- a/sound/soc/amd/yc/acp6x-mach.c
> > +++ b/sound/soc/amd/yc/acp6x-mach.c
> > @@ -80,6 +80,13 @@ static const struct dmi_system_id yc_acp_quirk_table=
[] =3D {
> >  			DMI_MATCH(DMI_PRODUCT_NAME, "HP Laptop 15-fc0xxx"),
> >  		}
> >  	},
> > +	{
> > +		.driver_data =3D &acp6x_card,
> > +		.matches =3D {
> > +			DMI_MATCH(DMI_BOARD_VENDOR, "HP"),
> > +			DMI_MATCH(DMI_PRODUCT_NAME, "HP Laptop 15-fc1xxx"),
> > +		}
> > +	},
> >  	{
> >  		.driver_data =3D &acp6x_card,
> >  		.matches =3D {
>
> [Severity: Low]
> Does this entry shadow the existing HP Laptop 15-fc1xxx quirk in
> yc_acp_quirk_table?
>
> Commit c3b376ca7fea ("ASoC: amd: yc: Add DMI quirk for HP Laptop
> 15-fc1xxx") already added a board-specific entry for DMI_BOARD_NAME "8CFA=
"
> later in yc_acp_quirk_table.  Because acp6x_probe() uses
> dmi_first_match(), this entry matches first and shadows the 8CFA entry.
>
> Matching DMI_PRODUCT_NAME also forces ACP6x DMIC registration across all
> 15-fc1xxx board variants regardless of ACPI _WOV and AcpDmicConnected.  I=
f
> this is for a different board than 8CFA, matching its DMI_BOARD_NAME
> avoids shadowing; otherwise the shadowed 8CFA entry should be removed.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227165941.19=
7050-1-raunak1234singh827@gmail.com?part=3D1
