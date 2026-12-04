Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796405634;
	b=4wQEqWpdU0x+j72cQGrdqOVmVoCRRt3fDNFSLJECQIz+cw30ytcH9z61QEegHvHUA3vo
	 Dl7rUn2+rl0ktazK5O8bkYwbNUpDZFGgp5KLSISOabtp0pjoizTyBsYxjbpi7yfySeWVe
	 qwgkmZTyxdrOPY9LoZjVd/m6eExdpyCnHTXV/n7BQwcljM7QHpg2lR7fnW5KRGO8iRaBQ
	 GGp8ToE4CsVFcovq4GQ4LOcxcQ6Qd4H+ERWfKh+So5ZE4HsHhm/lonYlL3TQeygk9eFrF
	 rC1AQMrgo6AlVSf3iEEf2FHu7kBAgmXVjHBA72M/DVDHLJE7QxpFFnThC4lDYmJ4D6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796405634;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xwvLq9FdrblaTUZKbNeHbostU4SMfcBrHbtHMM1GzcI=;
	b=Zq4ndxrn9+NdNKzB9TyCh+tGJLv7k5gkrbDb0cnUsPAuFKL6H3mTVLYsFxAPG5HMvJtr
	 avIUacciGImnZwG8i0v+Pq6oP89DUUNEviw+z3OA3N4RVHzplLnL1oNeOmJE47FL9PN/N
	 cY53wEADjm4Q5Kk7/t7+fGDvzBvm6UI7I9CE0ztubtdtwDBK0Si3Z5nwlxm6FBbMHqeGO
	 +PnydKVX/EcwZiFca8uvbZuVm5f9cOBP5M77hrtRuTLI5xBjW4+jBw3qOsplaq1aW0P57
	 Wbm4kWYYXyfTL+Kch9NEQxxJYgkafvwwtxTlKSLHY+jgiZRpZb02nyMsbEe3+bSv5WQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pNqJH1LV;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AACE3606A32C
	for <linux-sound@vger.kernel.org>; Fri,  4 Dec 2026 17:33:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AACE3606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pNqJH1LV
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8ca6a12efd9so714998b3a.1
        for <linux-sound@vger.kernel.org>; Fri, 04 Dec 2026 09:33:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796405633; x=1797010433; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xwvLq9FdrblaTUZKbNeHbostU4SMfcBrHbtHMM1GzcI=;
        b=pNqJH1LVjktwfZW1HmYa0+wXiCzDP2IUZsugossTySQWsALxuPTzenu1qC0PxPHwX6
         Zyt5Dh3Ruru2w2CkPUZ7QGGI55HKMQgDFzc53iA88nSOZIXE/UQpqHBuq0eHoALvKYOq
         /JeJfFNzzRQP1Qr4p2ONYmr1T1amcE9fHxU8FrqoKxP9Xtdh9he2ULbPbp6QYlsnIX2A
         iFdtScQ8ezyE5vlB9MWQ8v+AcD5sXZt9MnWZ8qKE94m+ZxmcIYNUIIE6OaFTtnLCJXyW
         2jnuxFRGeSgT4YgaZ1IM4AfdKnKHopgVEywk/hNafwhhDaFJIl/iv5Bfeb2FrfCkT7+U
         YVVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796405633; x=1797010433;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xwvLq9FdrblaTUZKbNeHbostU4SMfcBrHbtHMM1GzcI=;
        b=kt0LF23CIDquyNyfEKmuOHtzK57kGr5ZgarKqq6+Rn/0oKLwYGTFksu5dQRinvCqsY
         uPqzoW1B7bD3m9pzUGKBN8yuUhJsaE7qF/Q6tE0kgjSd2UPUGCmxWBleJaoiNdiiHeQV
         YaE7S/kU5B2y4lP6d7lM9slrViTc5TLzHkyW7GQRx04oPoNhQMVT//oBijtucIERtBLz
         jaooJ+DABMqjl2cIuafihqC7s1xdKB57TJ1Wj/nWEpP97V3rWNlliaulmSP1zuKdrz6C
         zBIspCD/lN5V6RoyPhfleFn4HToUQeQbSzH8S/VZuesAS5Mn1HXz4yUrl4Wj8+t0vZSj
         G0qg==
X-Forwarded-Encrypted: i=1; AL+hErHSgx60+smBn/ibUtPs75DLXYRCbtLaD+6LADWZnAFeVB9bTrlK9HLjJNgkdzsy2FTaqaI3OamMIPePHQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z9k6gsMCDO/iBxjwnIhhl342TdjIDyl0dN9EiQyif7pbvbcm0gy
	0M+YW7BjcVq1D4q8yXmmxXO9ls2381E1czR0wOnFwKqCu26TpIIfhqUv
X-Gm-Gg: AZFdTZewIgT5gRxbDq0uMklPLcmkp/Dwr98Fzh4ari4Agmn03HKHQHYDqJ+JoQWplmP
	EbBZsBsb15aAHgQC7Nm0UUus/bF5V4GsoMTMqJ8ETxJ14DNLBphH9jkBzEQn0O7gpal8kwbKIkb
	YXh5Lzai1q1iBJ1AMbnjQDLPtV3rchdmhX6gA9pqqI3UmC5plegT7SU49mIhFWzkyI7BG29uwfz
	gf1fcxITOQByBaaUd7+OB3YNkXjgfgh6qqvD68xO1U0CeSn1P9bctW6cewB/G6/kvpPSquuehBT
	hqt+DBT+Wa/RPpL2tAPkXa3f3fJ/wvOXw5CijMI6pvNm+mxTozF+V78dRC8rOnlMz1tLdsBk88Z
	jSRFhHI0w6jpiichClIHx5Lp6SlpnIHeI7FO0JG/fjs30K7fUcQdn3BJHFQvDXXG08a+N92Fbwb
	BTXyZeIIz7fHAxfTj49niKB8KD+zURJigUxx0o732JN+moeUvbHzSGBMr0lPaCOh8T+qIGTsLtn
	Qm/1xwGVb/+F4GJ0ojGtQETdn9FOb0KzF+/7SzNDqB8iocQyBmL58psgPE5Kk7kKRZbSMBeqohv
	OKfu2WtRMYk/7L8WarSkuhGdkHTNuwb+hAkDfluxcGW5z6KiWcH3
X-Received: by 2002:a05:6a00:94c8:b0:88d:3f61:20e9 with SMTP id d2e1a72fcca58-8de2e9c1504mr2112467b3a.48.1796405632825;
        Fri, 04 Dec 2026 09:33:52 -0800 (PST)
Received: from localhost.localdomain ([103.149.158.169])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de130a15e5sm2022049b3a.40.2026.12.04.09.33.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 09:33:52 -0800 (PST)
From: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
To: tiwai@suse.de
Cc: linux-kernel@vger.kernel.org,
	linux-sound@vger.kernel.org,
	perex@perex.cz,
	sreekuttan2156239@gmail.com
Subject: Re: [PATCH] sound: Add a generic result header
Date: Fri,  4 Dec 2026 17:33:11 +0000
Message-ID: <20261204173311.2983-1-sreekuttan2156239@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <87y0a5ro3p.wl-tiwai@suse.de>
References: <87y0a5ro3p.wl-tiwai@suse.de>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Takashi,

Yes, that's correct. The issue is specific to HD-audio.

Sorry for the noise, and thank you for taking the time to review the patch.

I understand all your points, and I agree with your reasoning. I'll drop this patch.

Thanks again for the feedback.

Best regards,
Sreeraj
