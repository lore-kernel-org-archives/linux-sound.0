Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798629542;
	b=0NfyRHjP2h/eIc0751YhmGvvkkq83xMJj7us9TvTLzr60ywhqPGJ5K8tXZ4Cw3TWrkKP
	 TStiRJkFKrzfsOATkCGL6oUUAKW+dCG49QS9SBuA9tQmFfX9OFzy4ee3cbKbyvENcm0pE
	 fA7oU5jDnjqfqYvMHUmJBEYdR1r1m/Pj75pAaJ81OeRQUdZyD1MroZw6VU4pxcJWV6UJr
	 0pOVrSAbJ6PP6dgVQzElO6svnQE1dvdQ73bRwRUUcZlHVfu+0QFjErqHxQihQusGusg8N
	 36aYz1hpvkOV73K7DWCuP8MErHsHVvT2DCeOc2ZAx+UhdrPd8DVcuRam/VDFZHJXLJQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798629542;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=HBxwiKKQWrbLie5gz/5YpPMkBwdt1HJZOI2vWX/rW08=;
	b=XDTZzHt7JA1wDwsS2BGqT8GDKsyrI5Uqa8nqF91QgKmkbqpvrCg76c+PhFzZu6SxjT6c
	 GOEeiHtQhIpL7sLQaSDqeJ0OxUMqa0tHTmgJCPBccNoEr8hY2PaguC6r/oPgKaqnhU8CO
	 S1AzH1/i1203bxCSMuhAT3bGRWOJsvYmF+Lmcx7D1EbsJqWzxCR72u82Z+V/GiicQqIA6
	 5JXr8Uw2AMZvH+Be3KoR3pJIVwO0izTAe9lHVBk2KMnhsrfqS0SROLMv+/srAmO3V0ghH
	 sMqRPptHtMyMpzqLbvkTh/0upEVw5Occ3xzWwEXSNaosaa42DkPpJ4eTuPGgxcD3Ivg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OtjFgvbW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B7E5606A682
	for <linux-sound@vger.kernel.org>; Wed, 30 Dec 2026 11:19:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B7E5606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OtjFgvbW
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f79ad9e321so44801555ad.1
        for <linux-sound@vger.kernel.org>; Wed, 30 Dec 2026 03:19:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798629541; cv=none;
        d=google.com; s=arc-20260327;
        b=FFtY2kvPB0ftzTKLs23WIHs89zo50rMT0NpifUb1N31Qa6iQmaHKzo0H/wod15PFvs
         e44gp0yAIwfQM9j0+CWBQewCcqxzqywd0d3GmQsXZYaG9pDeIkq3JBvFFP9mHdVk6yIV
         dWvKuogNZcx2zPSyYvSfh+VG2phlXmk3dQ2qYDcOBcKGGJE22mJsJcmnMeWPdA4i+qkw
         NSmM8Jafa+KeHhVP731OL3lzffaHAGKCth+/fiAjxTIPc1iXkXFH2Phbk9CA7EbuJjCs
         xKXGMvIB0NgK5DZwDgLiOE5BNa3nl+k7tkJdpADDPBJWWQlS052Lz93rjx0j2lkdqfLF
         cJ0Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=HBxwiKKQWrbLie5gz/5YpPMkBwdt1HJZOI2vWX/rW08=;
        fh=R98wOGXEVHTsickKLk28aqKl540kHOxgK1Qz8Y2jmJY=;
        b=nZWGBfkzxT5VTmOpAdKoXyQPHLC6YptquHRNLS102w8fN8rDN3BucAzfUtka/EInos
         fgX6g2qftbMuorlSV/n6BajhtjELFPqEKHWRZ2ZBPh/H2xnC8ThITxi0yS9hBoB9hAHN
         Cns4i6Kle+HBtrJijDciUMeh4aHH5K2r8pTRTiobg6lvaFe1948AXekyR1c2n0VTEW5d
         BoPQFwqqvlfm1QFwCm/FncVTur1trfOrT4cn46bdZMeq/uJYJziMQuwNz3d9BAgtYuB4
         ZYocus1f50ysjiO64bXrJ9u6J6HoAJ+/meEztLygUweo7+OXu8LONroOKWle342Jqg8T
         ffMw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798629541; x=1799234341; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HBxwiKKQWrbLie5gz/5YpPMkBwdt1HJZOI2vWX/rW08=;
        b=OtjFgvbWavdCEE+R1nlqjqY40krBQNfTHIwbF3F9UdYeqFSFpsMF6IoE1ejeXly6jQ
         sGXb1pnhiGTPdauqO8fIoCqwe+zs2f/dIwQv+PVszTsTtp0Nqp9yroN+IUPWyJoW4p5O
         wKfLNdLk6K29Ec2W87k/xJC4SkbR0ziRDoa+W5jHbFkTrV7Z9EzZzp0ZaBmUdORuvWJh
         xmkfL5ZtNu99aa3Zq62hD4VGLRTDWM327mD95Q1CeIfeKd217OFenILIXYx1uFeZCz5A
         as3oOhOP6DOk9f0SYyegChc+dHpPS2mSedcFNysw2nMgD9FR4KRT0RR1mxIObFTZ1up+
         JXfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798629541; x=1799234341;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=HBxwiKKQWrbLie5gz/5YpPMkBwdt1HJZOI2vWX/rW08=;
        b=b00K01g3sanwXHk/5i7gDn/K8M7tf5EmpTW61Cdr1g77Cikahbbp93US70znT7QU2k
         1FR0he29gW2RwlK9yr7Vi8TR152xx3wOWYXiC0nGjxbuSzitcu6kHGgW8OYy7CFPIjH8
         VQsGiUjSWtv+4TcJnl4lJwUmQdNzmDgaCeLlYJaIXvD0tfH/6HK1qOCJ42lKUnQvPbEC
         Cgt3LaT+NS77RPCtnaF3oVO75iSCCq5uha9GTBkE3G/mV3SCQC5brSZLEdZhczodWKb5
         swAcsJgV4uc5eqjwanpWuQxUOLKzzLn4gSzp9oM1YJCig5LB12yiiPLeaWPXVilZTqsV
         EpXQ==
X-Forwarded-Encrypted: i=1; AL+hErF1z+y01m+VCEJJ2CgeM1hnzY3yZZ2CwibfdgVzUO0QtlCiYCfqrJhRfWSEu5Q5oanTDWx2Fn3HHSst+g==@vger.kernel.org
X-Gm-Message-State: AB4q+uHbAH8qegLi/D3q84m9OfJu6QrhRIGSkkjAhdU+bfcihS4t3OPF
	3dPpi1CRp7Wd8PWprNL/UC0YeRxmlcdhN1OLTqvLnVccmtFh7czPt7mutqafueWb8oz4+bCXHla
	/dUb6gNBv08vniEgOaXUUgg++h6BGWTo=
X-Gm-Gg: AZFdTZdHyJDx8Sus84FyC8SIKtR5ItoKKrWpo8FESD9FVadMuFO/y93YKVAvYWeDZju
	nuU57rMf0pC8HClFjhKA08op8M3ZvGSmPSXRKeKjaZPdXCTou7GRchDOAZgBHliIgTibKgUlS7c
	Uwtr7yj8YIL865H8cp47V/AdiRW1uFwYplp8xgYiI/hZJleWwy5dyplX7YP1zdo9lZS3LhIcyI2
	+skT+HLMTxLIZmCOAVto1SSM/+/4x5DHvMTPOqiBiESXlVnRewXI6GzwRKmbnf34PCvQ/jm/7JE
	RelGAipq1ZDJlv7f3s7tpgzpiCiGOjWIMtsfKfq7vXdCx9VA1hTS9NJJZ4mrwIhIfrjU32BA7ML
	/XAVTuh2c/IZryuUWx6eq+1IKjIipHvJKVZ1K2AVcxysA/4Wi2y9XzZJ/BQc2JhdKamt35by/PU
	WuTT2eFL1UFL/Ibls35PuxSqKT2jIDQ5zw3LRhW8zHeLu0qXgyLqUJOZGGJySMnfp6ATs9iAdYU
	Zug+4OF1CFlfF12L5U=
X-Received: by 2002:a17:903:3d10:b0:2f3:fe85:1a0 with SMTP id
 d9443c01a7336-2f772127770mr234956035ad.27.1798629540841; Wed, 30 Dec 2026
 03:19:00 -0800 (PST)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261230095312.164558-1-phucduc.bui@gmail.com>
 <20261230095312.164558-3-phucduc.bui@gmail.com> <sashiko-outbox-292666@kernel.org>
In-Reply-To: <sashiko-outbox-292666@kernel.org>
From: Bui Duc Phuc <phucduc.bui@gmail.com>
Date: Wed, 30 Dec 2026 18:18:48 +0700
X-Gm-Features: Aa3M54riKWZYkvBnu8OQXfjm-nQQCYnJzlollvISkVzcncZvPpE-jPY7Y7ZioxA
Message-ID: <CAABR9nEgetFz3zSRcQriwisoR9TpG3O+7R=fX-N+d4tkFEL+Pg@mail.gmail.com>
Subject: Re: [PATCH 2/2] ASoC: codecs: es8328: Allow arbitrary SYSCLK in
 consumer mode
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, linux-sound@vger.kernel.org, robh@kernel.org, 
	conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"

> [Severity: Low]
> Should the Fixes tag cite ae884ae78a23 ("ASoC: es8328: Let device auto detect
> ratios in slave mode") instead of 45749c918129 ("ASoC: es8328: Support more
> sample rates")?


The Fixes tag is wrong, I will correct it to ae884ae78a23 in v2.


>
> [Severity: Medium]
> Can es8328_set_sysclk() check es8328->provider before es8328_set_dai_fmt()
> has set it?
>
> es8328->provider starts as false in es8328_probe().  During card init,
> snd_soc_card_init_pcm_runtime() runs snd_soc_link_init() before
> snd_soc_runtime_set_dai_fmt(), so simple_init_dai() calls
> es8328_set_sysclk() while es8328->provider is still false.
>
> An unsupported provider-mode sysclk then succeeds instead of returning
> -EINVAL, clears sysclk_constraints, and only fails later in
> es8328_hw_params() with "No MCLK configured".  Switching from provider to
> consumer mode also fails if set_sysclk() runs before set_dai_fmt().
>
> Storing the requested frequency and validating or updating the constraints in
> both es8328_set_sysclk() and es8328_set_dai_fmt() would avoid depending on
> callback order.

About the ordering, the sequence is:

1. Card bind: set_sysclk() may run before set_dai_fmt(), while
   provider is still false. For an unsupported rate, the new code only
   sets two pointers in the driver data to NULL, which they already
   are after probe. It writes no register. The only difference is the
   return value.

2. Still during bind, set_dai_fmt() sets provider to its final value.

3. On each playback or capture, when mclk-fs is set, set_sysclk() is
   called again with the rate for that stream. provider is valid at
   this point, so an unsupported rate returns -EINVAL in provider
   mode.

4. es8328_hw_params() then writes MCLKDIV2 and the ratio to the
   registers.

If mclk-fs is not set, step 3 does not happen. This is the case you
describe: hw_params() finds no constraints in provider mode, prints
"No MCLK configured" and returns -EINVAL before it writes any
register.

So for an unsupported rate in provider mode, the error is now reported
when the stream is configured instead of at card bind, but the codec
is never programmed with a wrong ratio.

At bind time the clock role is not known yet, so returning an error
there would also reject valid consumer mode setups. I would therefore
keep the code as it is.
