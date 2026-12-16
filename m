Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797397466;
	b=B+DbcLLIf5EeqQdgWNcxk89DK00zIKLzIayOc8S1xamAq0HqeDFYzDQ/y1+JLw4AngwA
	 H9WRRJ2fiFlN8qA8HEU4zz0VkPi7YJ6pW43IxLeUqjwEzhcfPMaxixyRx+A7kCsJyDCCA
	 4X4ZQfaBMlQocexCKxKePMDBdtBhxVwnElqTsmEhBbpu8ZIivWb4iR5GKqxyd8aPCK2rE
	 0jazuMixKe+lQasZ0PTrRcnQCCl95HUfYjk43lf+9I4F3oU+na2E8bp1breTeK7tBtI8H
	 2QHQRjQHUJHWe/vJgxV60HtkpRI1V//U/RpFmno8f1HECtoLAeCUvVqZ03VM2PaM2wA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797397466;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=PZFSAhGq3KI4UkZ+XiziruuAjLx+s6RogShc/t52/t8=;
	b=LansHVdNv6F4sd2lWGK/8rMvNcl3inIX2+987/0SnspN/81rR5p/zu4lYNp+N+jLKOK+
	 C/G1JVTc+IIBm85NUmriDJs5uZuUAQ/qLwnesCaCrdQBRmDkJuOMdyAtbFDBEmCktv66C
	 x5THiqCQIiEIedXPCeSD8Mu8QMbOOVshcKdJ94VIEX27zfCFA+xWq+SbOgOVTvrZSmPms
	 Qk9xnyc8+8dXq/zimYrjLgi1CQkmCajH8MZznvPGxx/arHLLdRVz1rwc4T/YvAV1So+Yp
	 uEPiu+QIPcVGYt4HHiUxY4Sivt68Mv5CWSHGQ57ieAseTiUJZlANJ2cZ/ehTkcz+bPw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bO0eOCDQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8A8B606A31F
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 05:04:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8A8B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bO0eOCDQ
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f045b921caso9600785ad.3
        for <linux-sound@vger.kernel.org>; Tue, 15 Dec 2026 21:04:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797397465; cv=none;
        d=google.com; s=arc-20260327;
        b=pcy68FMVMW3f/Z7W9myBHrw/IxcS9oXY+899xNTAgBxw757K9spoxeFBx0g1fGPW0c
         tQ4w6oUfoezFTFJAo905h08CZIL78FS+3GNATThRpNlJhGgyNTaX7devVo8lPGVr1z06
         iXfwfe1ViTQAwN8jEoWOy7TKPnjI707yZkGtNk/gWX6GTe5xopE+bj2ZLBmaphBE2Det
         1PzayGV9YQ+fYXxoWHWKGDgxa8/pTlWRNRj8w09clonShpPN3cf+R0Z5bQl+MzFkj4AU
         ndq33q8ux5KbkaCz6AcESa6POoIAziM7Eqpqy/d8Pqn+G4oy9e415MsCyGStE53UG+WR
         oLqw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=PZFSAhGq3KI4UkZ+XiziruuAjLx+s6RogShc/t52/t8=;
        fh=j7qE0RlvzNR5Qm6xA4ehUDBqPqcz09gsE3Wa6zaxdUU=;
        b=T+8kZqUfBsZicLo3VDVFK9dYLGxYHBA2WDUm9FPlAlBLkYjBvsCPjf3t2vwBNR+1an
         cLcPWzNpkOXQCiQfl2lKHBbPLJmKqnq5DK9YFO3XQ9vqgjOv64NmjGAFeSfR3U74fZ5H
         165jMDhVFHc2oLQE7wiEneS3qdelEqtSgclNhG9Axt0ssiv6CDrypqqf6fZexVzcQWcG
         YiDhK8KvQIyODN29oXPAbfcDFSkl6q4BdH2hVPYp5j64Qo+Xs0Trll37PXGZzkxg9kIZ
         pIqAJMSPE2nOLSoagBYnu4MaK4ebQX5h4YbEBzIMS7Xd1AiXyvWuxdlXA14PgoItdqSq
         fa7A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797397465; x=1798002265; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PZFSAhGq3KI4UkZ+XiziruuAjLx+s6RogShc/t52/t8=;
        b=bO0eOCDQFJJysKQSqNs0XTns0jdbL6zOJn5AITlHxWxigcx+cI2VjsPeAH6deSCVB6
         9gW89gZMKqJKBLSwgtXewVvIS5SqwA3s+L+JAdHJjiUfyAH5WmuYlHKpml2BAdHgvPq3
         FjJfQYSLzh9gf52SR5vEWVRlDwSf/bnSbGJ5NbEEoNPQcfgWsRvZXskl+L+oDPwAmf/f
         8nZyI+VGLkDJFIwAhtQYWV5GfydELJeSlKlCr43FQaG1MdTI19FBQYxZTg6p5BdEYgLm
         XgKVHQ+oRrS21hF3BOIhw4MQompR6KekzAMZdhGjRFEPUALJzHIARTwjyv93oK6C6J+5
         T30g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797397465; x=1798002265;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=PZFSAhGq3KI4UkZ+XiziruuAjLx+s6RogShc/t52/t8=;
        b=BJjmkmT9gT1nyJD363DeAjs5ioX5rQJuivb+gQMDL8j12j0t0kX/8SpALVHQlakSgC
         nv+hLgld2Iit0UtF4/Ls+k3bI9z0Kb4iGxRupCSqfDqg+tRnREbDB/Xu2DU6K2ybgOsZ
         R7LX7BldsoIA+z/WrA69+zr2NrjBjF9ThXnd227PUNfDX5cnKy+TeTs713ozBgwSuBz1
         bBEF7dE7SFL02mpLtdyOdeFOeJNrrHoP1tYnf85mFcOB948duIjCsN/+BCa3W79WSJ78
         NKFzUvaNaqpqADdyakTQmqBacGLkxIma08nC3goUA4zAWEecVicaa7vReVeFubfywS6D
         Q+5w==
X-Gm-Message-State: AB4q+uHb1CxY0PWgn5Umh/zLOrt/UigjT+X+GDLjDhL7ZGfNWUSkYfkQ
	gLVgJYAWsvmKH6orvbpQb+GbWAlb9+MB23rCFTCQGzPDOYOXheJ77siUXo4dCBKfwExvtL4Pa10
	XaBFEBgZ8oRLD0qYBG6xx1YJqBBBzAZw=
X-Gm-Gg: AZFdTZeD/VtMp1c5GOz7tVRuLPr3oajHwtMiiezL/2XDqQUof2unZXoleKHU9kGV2jK
	w+VD7ggbvd+LjjA2obxq4Jn+wVjl3aGA5HZec9gCq2nMua0X6G+0xOh/oauCZs6kZJUFcjS+AyD
	J3cr81Qu14gXKmQ75czz94YUBTbypHOfOwEYWD3eSOsFBRXUJi7gZomscV62PLxG+LkeDO0lc2K
	uzRuFLkf8HgVR6a08Gh7ttesj55mMYFf6UN89U6QC3LnibLWNIR+aC13aQeTngI+2u0Q0xPoQ8I
	9kJT0dH46dTyOgaiMt6c9s0yzSTYGbROWXdMy3s2RqqmlZcRGzFa2O89Y2z9D5vqeQEosj92WMB
	GUnpgEwUhLoFNjS7rvqSERkmOYjRK6trSVCuvHCjw+utvaCoerKavK/oW7bCjb93z3IBjJjImHC
	HXEVtutTCDM+8VzvVGwiPXBrVs7x/zLeSmXwzwvfOkfZht0Tn8ujQLEs9WBzVkD9GYuZzXs/Nk2
	/Jo6W9HMxW3KfpTG8k=
X-Received: by 2002:a17:902:f711:b0:2f0:e841:2e62 with SMTP id
 d9443c01a7336-2f5212ff779mr11889865ad.56.1797397464817; Tue, 15 Dec 2026
 21:04:24 -0800 (PST)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215115945.207942-1-phucduc.bui@gmail.com>
 <20261215115945.207942-2-phucduc.bui@gmail.com> <sashiko-outbox-270562@kernel.org>
In-Reply-To: <sashiko-outbox-270562@kernel.org>
From: Bui Duc Phuc <phucduc.bui@gmail.com>
Date: Wed, 16 Dec 2026 12:04:13 +0700
X-Gm-Features: Aa3M54q8zXPd5UDDHJDw_Ms3xZeI0g4yqeTckbERgnY9aVa_Ck7Bnv_xQONV2LI
Message-ID: <CAABR9nHzttXqmpZ==-Fe1DqehQs350ms1=fgYRmzgC1hjWkZNg@mail.gmail.com>
Subject: Re: [PATCH v2 1/3] ASoC: rockchip: rockchip_sai: Hold a runtime PM
 reference in IRQ handlers
To: sashiko-reviews@lists.linux.dev
Cc: linux-sound@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> [Severity: Medium]
> Can pm_runtime_force_suspend() still race with rockchip_sai_isr() during
> system suspend?
>

Thanks. The driver currently only supports RK3576, and on RK3576 this
patch isn't needed, so I'll drop it and send v3 without it.

1. The SAI interrupt is not actually shared on RK3576. Each SAI has
   its own level-triggered GIC interrupt (RK3576 TRM, Table 1-3: SAI1
   is INTID 220, SAI6 is INTID 225), and /proc/interrupts on my board
   (ArmSoM Sige5) shows the SAI driver as the only handler on these
   lines. The handler therefore can't be invoked by another device
   while the SAI is suspended, which was the premise of this patch.

2. The fsync lost/err windows only apply to SAI >= 2311 in slave mode.
   RK3576 is SAI 2307 (SAI_VERSION = 0x23073576) and has no fsync
   detection: its TRM has no such bits in SAI_INTCR/SAI_INTSR, and
   INTCR reads 0x00000002 (TXUIE only) on my board. I'd rather handle
   this once a SoC with a newer SAI version is supported and can be
   tested on real hardware.
