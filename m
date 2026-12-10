Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796905169;
	b=p1/HDmGWSN479Cs8hEQbc2ed4wGaJpCt1sjlffb7glISoy34egn/NinQKdboQWXdBmqM
	 be9vRAq65kiGLK3lFbctrdGZjCDzWO+G6lzH50gWB1hCn468lmVvM0newcQjC47lNDJqK
	 ITTbg2n6YIQMv4VCKJdaqfDYXfWfbW73A6waPYVB0gWeLtrMn4oNF/S4FSloWXV7F1hdU
	 3BV/63blquVsKTfDWPp6AWE56N8hBzm4eUeTrhbz3CmJGbZGvAPTCFc+Z8txYbuXtqFz6
	 j+gsftG4LN//T0MIOGDleU7KyjSbTteL+tfFGitxu9VwP80m/iCaLnfBuPFR+U9A89g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796905169;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=Bp77UOQqtGxB3qoRV3OxMXclpCa9pd4ks7FB1FouRkU=;
	b=RquFKlVFT/nFxEnYnHmzRtYHeZFXtopakS0XYChHRTweHU2VR8xkvB1cygeHBNscQSQf
	 9aVXqImbNCvQcNIA3sN4jNaz4AGfHAZfrCowyPtKWHsnpWapn2ll3TDGQ7dgE5ECP/Qge
	 z7hjoE0nKUgbmE/t9kxqD6KdLDBjbWL42QYTVimnECTx50bMCVHXXlv5qhMfNxGGDfHwe
	 JOwMAjQeagQr5RxSNnp7Le1wuhzG8dXdd5+mjPfWJw5645ZEn5D2tQgQK0Z1fLzaocAgE
	 iknjEqdL9rafUgdJnKXiiqL2ElO+4kjj3S6IoYi8b+sRd9KywH5KvbatuChTAe4O0WQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fjHoP9oV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBF3C606A334
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 12:19:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBF3C606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fjHoP9oV
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f045b921caso3725105ad.3
        for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 04:19:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796905168; cv=none;
        d=google.com; s=arc-20260327;
        b=oOfkkv+UnIDm34TaQS35JDt8KDoNOqbkAA4DdK3BuUmffLu90aIRjp4cSTs+WCCexL
         hTCes36rgXRceOHjELaeCAXxSdGTHfV7qK3v1wBuDEk+lNFgXLO1qtrwMrTkFMUTfWRW
         YGA7fk4DQGd0aWwTxCKHNTSzrYZVdEl7mqGxtUUbtlGzMsl6zYtoqroUx0FqWJQJ3ZqX
         Tiqq1fdUBiAzcwxJToi3JXVIPHDkkzUIHRBF3PP6BkC+IclZfYclnhmMe22o3tYnw2Rg
         P3UES/+uFONAmNE+duevQfuNJgplYn9hUMmFBM2gA9od2ta7PPNT70hUzfGjuVQvIO9U
         5HVA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Bp77UOQqtGxB3qoRV3OxMXclpCa9pd4ks7FB1FouRkU=;
        fh=j7qE0RlvzNR5Qm6xA4ehUDBqPqcz09gsE3Wa6zaxdUU=;
        b=T1Uml+0tQlaI97I9JSarqhKYidp9C4SqWGqszrTi5GaynhWMPdSGgtB1j5KOzetfS+
         nvkFBFl0KyMUacSZUnT7mgYgxE4eT7nVJofzsW6jKiBIeJS8bG1bw1iYWcFaTfnrL2Sp
         PQPrHxvGc+zj3gzm6R4pgB8HTbndY+aPMNtj3x9CbC8CKbtN3LeHfCIHQVEP+J8COn87
         e/Gc22YEW/VInSDuCgl4Dd7zdj9953LTDQO4kVcFmNBLhXUin5VgfLr3iL7Xx0SjGmVL
         ahqCruw0Y8zDvMd4RGzOXOaF9yFygzcspcnod1BRrNGBPMGhiMVodJ/51nwDKNnqLKv1
         0uHg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796905168; x=1797509968; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Bp77UOQqtGxB3qoRV3OxMXclpCa9pd4ks7FB1FouRkU=;
        b=fjHoP9oV4bHAKxOmQ/lqHiYIr+4FhBKidL5TnYYp82oMu67LlwGt3y385wLvsEP35Z
         kfVMdd9bkVX28tzHo13BZ11RmhP8tGSfd+EuWGaC6y41Z4UkCcd0Fg7HTRALt8Raejed
         EAHsJEOMzegLBieBtgq4wgudcacV1SQ21RMzKfn9OGJwgNjl2Ep2X1uMOeX/DnMXLq+c
         1tAEPoTxrvj8hVnkAQv1c+1bqfXRQWthqY3DAvZdBy0ipOaNWJKOaLqcxyA6np/LXaVC
         ara69TqKU1Z6fDC62BEHmN49kAysAZ43q60ZcPRbJpyVZncVW0netl67wYXS9dTi9QfB
         V3sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796905168; x=1797509968;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Bp77UOQqtGxB3qoRV3OxMXclpCa9pd4ks7FB1FouRkU=;
        b=1lGK3sAfYD3OhxBV8HVF4ZXRPfsN3ug218WxpRfeyBXGKUhE8WDbmiNkoWB1YKhSVH
         +aH9xQenh4vB6i+2W7z/fyycMD5OSZXiGuFSoQ0qOLl/U+H2uArY7vv4aPjwJLa+vFrz
         1Lt5eAKNm6lRF60kfuK3fxSc/m1ufYvEs4kG4Y0w22pcNjIBPngNHFJUmUW3Wpi7VP24
         l5boSGeBn910zx/LUwO1mF/jkKLqAKsCP2islkh5y2i0frddTc99OlXSf6gV46buzaID
         dFEmiavQIGabOKixPnduRo6x9/YvoOPPxYOKjRPgxkoyF5JqE5PbzjmjfPrpSCCYKlkJ
         K5cA==
X-Gm-Message-State: AB4q+uHPJAW9o+ZnxXk0spNWs3IdhqXze6t2wGCMjPf09hieUyD7xGwa
	oPEhaHz+2gZymkFHZMDM0RK43tI3gYE9Fd4jJFOCBDLtAMjrQMgsVBT0Cv28L4wMVAJsYa4SVlS
	FmktRjCzSmgsPZfJdphhZMek+sojMozh/rrMc
X-Gm-Gg: AZFdTZcXKUhtCQuFTRODj8WWOf8C78jvpUOxK2xAHqZRVd5JLtw5z28puwcA7KUIyet
	xYWKDQVaNHMhwakIpd6xHBYok1D80wLZ8a9847DYhDB77wQQkiX1q2txXSzv9KG0C6cXEkme3Nc
	qqdlA7y/fVDwr9B5ADFLOv5ox5b5jT8NJN0AFZSh6eVtPSGaQ38D10loihwgwOtS6hiHsI3gdEz
	j81vaCyaWc7fDxkEaGxe0XZvvM2+PuUhIOR1So+cd8XA1NKF+0cGvqKMvrmIGMnJKNQvn4ybN68
	pFXQihiMoDG40dkK9YnnxTH7ws2NkmHNjUCPQ6ZxdP9RNdB0XJsOzs4qVhouaG6gfqxrOO3Aq0H
	s7F+ggxDcwnX2UdAVz8Bf9gvDPz2r84C0KMin8zvyrDNuR40bScMk3yJov63a7uB2d8lnStNkzF
	DF9HwqFljG1CnIGijRsSivtzuqV+Q0HxR9PLxohtba32ifBnrE6Q==
X-Received: by 2002:a17:902:d54b:b0:2f0:7e65:bf0b with SMTP id
 d9443c01a7336-2f42c57175amr65159305ad.24.1796905168153; Thu, 10 Dec 2026
 04:19:28 -0800 (PST)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210114805.355101-1-phucduc.bui@gmail.com>
 <20261210114805.355101-4-phucduc.bui@gmail.com> <sashiko-outbox-260966@kernel.org>
In-Reply-To: <sashiko-outbox-260966@kernel.org>
From: Bui Duc Phuc <phucduc.bui@gmail.com>
Date: Thu, 10 Dec 2026 19:19:17 +0700
X-Gm-Features: Aa3M54r_VEEQrTSijlaAHvZi4HYlSaAkqqvKxbGqD2UgTEpQOEPDGf8L0sYnh24
Message-ID: <CAABR9nHTJHAQJGsX_FffhkBasPXqFkQiLYaZuk-4bnTu6PVxeA@mail.gmail.com>
Subject: Re: [PATCH v5 03/10] ASoC: amd: raven: Use devm_pm_runtime_enable()
To: sashiko-reviews@lists.linux.dev
Cc: linux-sound@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> [Severity: Medium]
> Can devm_pm_runtime_enable() leave mmACP_EXTERNAL_INTR_ENB disabled across
> a re-probe?
>

Vijendar Mukunda pointed out that this register write is redundant and
can be dropped,
so I removed it following his review.
