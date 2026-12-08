Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796736053;
	b=pRMt369XAcqAp5tQP1CcqXfQ1/qlgA5zGu7Dnu5lvtMZjLn5tjkBKqqbKfD70zYPQkY7
	 86KZxmJMY706Y9CYMXNDbZZBP8D5/oFbqVBO02YFEvG9uVouSVxvJIHsEVfFl5tSPOJrm
	 RZZUpZTaNgOzy40kjzT09DKBmx/8ofc1CkSISn5edZwJAGupxto2QTNzVGXWQLTbDfyx+
	 Vzpa15dF1NHzRG81qsMlsauHe/9ZbaSpQK+UY222iaWE90yL1WT0vpT04ies7nfODcLkf
	 SAtAV1yi7NHXgsGjAo6nXRAlDlic/ZPtqdub0W1k+cZUcT056x+rUncB+VQg8Pk0+Pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796736053;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yKYud9p8+aP8cT7V12zkUbmCop1ErkdHEczU+hWaU/k=;
	b=Mi528VsXhq2H7F/2By2nHyO7fMTt5tD3TUZ4E+7ipswKUGJfxoIsBGSol8QsbSR7+KLw
	 OFzsuGw424oYq1khjSE+VyL8ukpImjh+ab66e+jCKxzJ27yZcGxlK/J40C2WlLGB8qg5K
	 E5y6apl+oA259xan+DZTuohUjuj3pYZOS3oqtCiQbfoEdo/y0eX17rJ3AD1DDbbIPQwc4
	 Eu9uYtlN/c2os7QjCudwE0wDVKuqKT2nDrCePMOmjVnZjghSvUSjjoJy4EAJ6UzNy6vX/
	 8x/uLvK9/qbxHAuHyrlp5n0LOaB9XIPdvc0PbQJpJ5ix4/0G/BRXIlx7R4qRyHV2NEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZnekJegb;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B28F5606A32D
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 13:20:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B28F5606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZnekJegb
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b520f1604fso410451a91.2
        for <linux-sound@vger.kernel.org>; Tue, 08 Dec 2026 05:20:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796736052; x=1797340852; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yKYud9p8+aP8cT7V12zkUbmCop1ErkdHEczU+hWaU/k=;
        b=ZnekJegbg4gM2eBq7cmdOenSeXEt4gc5ciuouDU4YpesK+KdUoVcm2W80VspXDmrry
         +aR9D8ivYGdlS34Bt9EcGPRFt4mO20sGJnUzon0c2MFAuIxMeVkSOAc6EgY5ARE6yG8P
         oN2RNuvwo6SH3hg3bh93zzVyRLptO6T4ep21N+u3k6MKH09YWpPId4bi7ZfoxDmU0RdJ
         +e5zjivZz7YzLqxv7ewxxr09Y5/fmfKxAPx8WNrzlgrgaO1oRkmRU+w/h8nb3ss9LRm1
         LXhI7YXZ33PIbwdXiZtvH1vqVYC8yqEQTSyh7tkvz/6pdc4tIadkP8bF3/6z3Mj8SY5l
         S83Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796736052; x=1797340852;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yKYud9p8+aP8cT7V12zkUbmCop1ErkdHEczU+hWaU/k=;
        b=zFWURmymgRL6UQIb2z9k8Xp5n/ki5qft/Oxl8NUkOorpz2M4t9NML8Gm0cqAU+zmJo
         hWuebtBX5XlrbMhv0nztGMJnujNzk116wZbvI9wD01SRLstPI+FBHCfb/VQaTUdblDQ7
         0jIwin5jWb9Eta50DIYxEZllnM6tOvxSY+Zffki04avtVuN738pMSvjp3CJ1mrqTq6I1
         YxygQTQa0UZa+Fal4wVS6S9Lmb6OuINmPw3JMbGQTMp2ddGbcL6ogyK8/eCbm8NUC2ae
         8R2uEvrvD7ulr9y0w8/6cLcdsCY1dX/L+jSg2oNP18jzDed5HG7BtCefvJ+aQtPXm7sq
         HKOA==
X-Forwarded-Encrypted: i=1; AL+hErGp/9Ij1pFraeLDPdXNQQoLmb6eGMGf2OwdL2HhCXJB1O51b2j+dBzvUlLjEpOl23GLr3lds3h/WfPeLw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFM8tZots25wzl3e/vQFg9gA/w7ktVrDvH1SfjGSEXNSj8WlfGB
	Prwbafsm3ifVdhZIlWD9+U26CNe7X58i5y0lugDi8YxiOWpXdMk6W5X9
X-Gm-Gg: AZFdTZe4vuMkHijJoQtFtWN4A55TZC6qDgpRqLxKjFP1ULUhULcVq5Ub9OmH30EjXRk
	ljC9ZcG65uZqCniKDQrX3Gxlma55lmr18emK3ME3txjraODz62bNZrOVNTlEgq+bBDtE3McQHUC
	2ibaKaZDRMDtJ50v6wiTXzF0zLLE/ko+SG8GzWGa428/auk7mJ2rAk3IspUTRbNm3kw1dTDGhVC
	s5xwUnSf4RI/JP/Ac3ueL4MA0N3kaDb2H1CTB5H5BH3/56QflPW973n0+EzcZyoVIrV4N4yWYx5
	VCaHhAH8gwiyQGwqQnZ09cGBbFEzEeaPoN+DGAQB3nhej5Xb6TRxqznZ6STRHDbcataOGu+nXVb
	H7tAzU0HXUku1I3kKFrUr/4QouNK/J9SMY/W4kkqGbM8E2VvxIv4tVOYr0awc3Yjaap+9m1pyc/
	PhxGIV8ZQQ63x1nVU5YsxClsMJb3Q1tZjfMJkW1j0epM0Y+QMSd0XZ1OiBn0Lh38g83t8UHrrDc
	DFLmCx1XycgCDnsGuoYJbq95gC5/Y0F7jm5q3wkhxtveoXg8MQGB5uXrP9VzYV3yUFnX4btAkgg
	BvNL97jDEECPnncPhNskGTM4HTLct9apoejWQJBYeimwYII3gaMLfNYC+HEcUKPi24Fo2HeiAQ=
	=
X-Received: by 2002:a17:90a:d2cf:b0:3b1:2237:3c93 with SMTP id 98e67ed59e1d1-3b5e0692d36mr12809191a91.18.1796736051979;
        Tue, 08 Dec 2026 05:20:51 -0800 (PST)
Received: from localhost.localdomain ([103.178.205.185])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bbcef1esm4484581a91.0.2026.12.08.05.20.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:20:51 -0800 (PST)
From: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
To: tiwai@suse.de
Cc: linux-kernel@vger.kernel.org,
	linux-sound@vger.kernel.org,
	perex@perex.cz,
	sreekuttan2156239@gmail.com
Subject: Re: [PATCH] ALSA: hda: Validate codec address in get_response
Date: Tue,  8 Dec 2026 13:20:23 +0000
Message-ID: <20261208132023.4012-1-sreekuttan2156239@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <87se07oqw5.wl-tiwai@suse.de>
References: <87se07oqw5.wl-tiwai@suse.de>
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

Hi,

Thanks for applying the patch!

Best regards,
Sreeraj
