Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798521563;
	b=YcZcVZvhl7jZZ0Rntb4CZ9lFNwQqKt1R0azJnw3pLoLkT/cRN9HBmlNlAwqHv05sf+8z
	 cFCFRxj9z+J/3aTS+JnRSl27pJld2tnxPhz2qoplrJTClAf69lfglGXUoFYYD6/Aieo+J
	 uMn/Qrcrd20mfBgDmY6mU9wrTPIkOEa4nC02+eWMGNTBC3/cQchSVXD/3RRCIr+wBG2do
	 fgkGDuDqcom/m4xOjIcZszbWv8+290+YcH/dqrgrB9MmkrAZTNNiUdyhAlsii7yq7g+l5
	 w5KLC+ZIx+GH8uh7cnAbVa84B0tvO0OQGk5F5yqIvLB6/H8nHPdPfT0AwPDL3yCS4Fg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798521563;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=l1akY/GRqyQ8KDSQfILYl934QzvhMS4fuXkx/XdZMnw=;
	b=gxLKHkG7ThiWH5KEunS0Ay31IE6a7LmV8gsDE8kMtvsnYlB6L7X0fLhzQo8P1AVL50QU
	 bQ4fERxvrpl474R9a4W4dY4h/tY7RYQGJC4KHTTvSnxYLtQ4Ns+9OsAax8IO80k7KUgCg
	 VEXSTFvymzjX9taELxcSCEyQ4vunJ2oQzc984EROexKAK202OUA7dfkuKYpOo2Bu1fb8T
	 49hi3Q0rKyNPHs6Vi7aTHRn9CNmFq8f8d53nqHTuDTuTq8k2IwUE/2F1SglRQb+1TF3iv
	 KC0iNrWzrJXG/YGlc5SKWtbQagb6L+fK1SKGnfUgiNsUNChgeQD3U+Y+tvTp/p5+1aQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eBo3ai9n;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A808C606A31F
	for <linux-sound@vger.kernel.org>; Tue, 29 Dec 2026 05:19:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A808C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eBo3ai9n
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f554371927so33192375ad.1
        for <linux-sound@vger.kernel.org>; Mon, 28 Dec 2026 21:19:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798521562; cv=none;
        d=google.com; s=arc-20260327;
        b=NSmospkKql9+R67S4Jger/F3TP5B2nwk55hagKvc2w3SIhSEgXmky1FGH3lRQXwzV7
         Nvz8C034G472Ve8bJJ9ygz9dV40hHJlM8l7+cq3R8hn2Vhi8ra0lHixQ8be0DdCJnBEs
         zDB7VhtvZKcNvodvqy7w7PAe5TTFkVeA6QlObQ72fS5LVMKKL68EM7SB9/dWCJeD7Gl9
         SwL8COd9h6e8qpEzfrh5kgChrFjZr55YJNBpdJCKnAW2wv4uuQON0YqqsBXbXA+XD4IP
         rClJ5l3f1mHIDMHOTn1k1fkM3qlqWdPUaEXlQ76XyqIn34rWRzo1ynqNQKLOAUacn7ii
         s1bA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=l1akY/GRqyQ8KDSQfILYl934QzvhMS4fuXkx/XdZMnw=;
        fh=j7qE0RlvzNR5Qm6xA4ehUDBqPqcz09gsE3Wa6zaxdUU=;
        b=dpZog9qveJ2vBZPr4jF1/xwsumKMTV6P6dYfUpl+IVuJvOQHHtb2fW38bSGE5lxoyg
         uSdClSuTiba1Zx4cz5/oiMi07Go9eb27qIfCZUpfOG5DKmht6fAJRIdHrcdmn44yPghi
         2lqgzamJCxaqDObIVWZXHCZ5hms74M4tLvoodoeQCgburFmQ/lPJ7/KzT3mVeQQoC/cb
         m2qovqoN3B6rZ0zP8hdiDt4f+Tn9gACSvoME2VIfvFQoGfXrpDVTo1OVtRK0BMBA8Hea
         FweAU0jtubcliJJArwebLITeoDVo644i+K2Ip/ldW4tW/odeaxGWn9RiUCjfYDjvFtXd
         Olww==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798521562; x=1799126362; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=l1akY/GRqyQ8KDSQfILYl934QzvhMS4fuXkx/XdZMnw=;
        b=eBo3ai9nfyj3h7T1O8dI9fpjMX0SMZXmPWjRHfJw18TOPuushWT/pK/9QjcWw7N/+O
         NSzVt6GYhGUmPK/9ScdbmHeaz7l9IsDQ7vr6PnAOcKfAwpiY4vbAf5gCV/zznj2WKM+9
         XnwZK/uSHhqDs5PUtEQLvd6eSmuiZ+r5Aji0rnfuq01SvU9j+DrLBSHuV1CpE88RpBjU
         4Uh5GSKLXOW9UR7DjW1pppm4Shecl/utM0cCY7Yp6m28uVIMYLUdjj/nriotX1rSdIHh
         bX9gFXGUa9n29HHz89+oxe0NuvmNJdqV9dJrdU1tSraRJ8I1fuPj+aemopAn1RHUcHnd
         A12A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798521562; x=1799126362;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=l1akY/GRqyQ8KDSQfILYl934QzvhMS4fuXkx/XdZMnw=;
        b=jZJkyYi0J7Lrw8H8uk6DS+sndet8vWhw1puLPjc02g4Si7fgEs0/ITvf4hMYaOfsrN
         17pM2uEpjUqh3tsCakP6BhyJueL0lOzFgp3lZ3U92Rm3hYo73ppbxG9C3Zd3Uh1NL0Bv
         aO6orK2KSjkt6hrZg9En81PrxN1lvmFHzHmgQ35Ewf078DOlzxsHHOZM+cV7f4AijrH3
         HxkC2MNAlkE+yXKcMJYeL72Io8hPRhZo70nB9zlxRIs345ESZ+r8LEjKNGm8C84c14pD
         WNUZm0r4VEjWn0A2bs2oL5UyM7+63ixlOaWGIcy1+Ff7eRDCnbX6YDlWTKddTDgn8a+B
         Q5dg==
X-Gm-Message-State: AB4q+uH+eSUqrnhbYpFv0O0MvMoL9wGdFiIAF3rk45F83cqaIvEInI05
	uYp5XSiXEvRy2fLF+4gMrztx8l/MkGOh+BIiK4bdDrH3sdqE3yMtZiVqL6QerSaBd4pt+SKEK5X
	/LNZBiqd4Nj+ml2Mcqn75LQRlM43Mza0=
X-Gm-Gg: AZFdTZdyb6LQg/x9dfjDYjdbqOv9SO8u5yDP4Dl8ovVfxWWvqG7KwCD+RDbC0QwgD2h
	aW+lqRsOxVhivj6Gx6ybF51ClUW7IgZxXfSgCS+Yb/S1XdcNhylKbl8hIMUvZxl5mzbZyKRA33N
	fCGdTc/WnV3Gy0sXmmqmKPg2oNm/VmuvPUHZ6z3rVNkCBLBou48F1wKy8t4k91Hc+Yyw9qFb/PD
	G4p67h5B5oqxCefgG0yyEud8wAegPAuukdSVY4hsdL2ikFIOYC+/aPzwXCGRKRet/4xTnW+cxlN
	r4he1wL9T/0VnU7WYjtnrKB0iyAHZRPF/TRJrN0fwpm15LsfuFIx8HzivWLrRYrpNDdlZWsQQim
	4amOX9U0VkMEYF061VDTaYxHyhIJsIrgpkirAcg9SzVm0ReKpc1fN+7CwK0JIiER7jZRVeFZ6g/
	EAlR3BK0Q0xdnO8cqpN3avP03SNUAOPpZjOleDCTM9QhGbXJxthCXaTecwsJulGtakxWsAJ7ped
	lrFU1qfdVbykTeeFfg=
X-Received: by 2002:a17:902:ec81:b0:2f7:5b57:b34e with SMTP id
 d9443c01a7336-2f77225aca7mr127878735ad.33.1798521562049; Mon, 28 Dec 2026
 21:19:22 -0800 (PST)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261228111426.153806-1-phucduc.bui@gmail.com>
 <20261228111426.153806-4-phucduc.bui@gmail.com> <sashiko-outbox-290305@kernel.org>
In-Reply-To: <sashiko-outbox-290305@kernel.org>
From: Bui Duc Phuc <phucduc.bui@gmail.com>
Date: Tue, 29 Dec 2026 12:19:09 +0700
X-Gm-Features: Aa3M54pHoma6oYK7v4GNggZPr6J1zSNw1v9BOLIu0RiGWtHM3IuKvEZPz8uSzqw
Message-ID: <CAABR9nG5Kr_Tv5VjWKuHBeyAjzYxQK5uJf4ys+HeWm1E15pQUA@mail.gmail.com>
Subject: Re: [PATCH v3 3/3] ASoC: rockchip: rockchip_i2s: Let runtime PM
 control hclk
To: sashiko-reviews@lists.linux.dev
Cc: linux-sound@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

>
> CPU0                                CPU1
> rockchip_i2s_probe()
>   devm_regmap_init_mmio()
>     regmap_attach_dev()
>       regmap_debugfs_init()
>                                     read /sys/kernel/debug/regmap/...
>                                       regmap_read_debugfs()
>                                         _regmap_read()
>                                           regmap_mmio_read() <-- hclk off
>   regcache_cache_only(..., true)
>

This race is theoretically possible, but very hard to hit in practice.
The window only exists between devm_regmap_init_mmio() and
the regcache_cache_only() call right after it, and only if root reads
 the regmap debugfs at that exact moment. After that, cache-only
mode already blocks register accesses while HCLK is off.

I would prefer to keep the current design.
