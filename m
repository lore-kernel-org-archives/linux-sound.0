Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797313468;
	b=Vjsxi0ifuy2CpNr9YX7NdrPUhOQSxX4p1Iv4v+b90/+ebGhEZeUcNNUoGEYMvmakG6MH
	 zATd3HZu45mrx3+7SBd9e1kAauCdBHuLN8VOYnj5iU3pGwG4GVgsuP+nmGhnwODlgF/1P
	 vScxQTku31s9thywdv357j1RKrNTWfJ7axUc6a2VH0TP1K/U7A/Sxeacd1u7kv0/YBkr3
	 DUe2k+Vx6qReckztoSCRsX52hqfl1M0jWl9dgedg4jns4DwVd+/2Y4bKo0JK6lYJouQyZ
	 GTZ9/A9QQrTwygnKYBubm+Cma9Wx0zKdYZejhSZ8AFAbSs+P8eYQdUGENEIIXa4YtVw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797313468;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=5xl3t8fG50QT1tyk8faFYQLpmK6mEFB9WYK/XRJGqJU=;
	b=vWPsBusQWdJ38dL5Yp9L6nLVRtTsY9QpUmDJPGY8A9CKpkTBYQUOMwvr4+K1sxUB/k9I
	 /F0cTOzZSDQ9VncUyt17c5ANVVXN5EJjD1jfG113ZIthmbqQ7g7krhoLtM9rq4dN6a7Kq
	 GAFwZUzeqjqxYT2TMk9vx2Mm03VoD/OWiha3XhMWqbxNyW6IkAEiHjM7mWMJZ8AHh4lrj
	 cFykrIeWCiX9s+O6qA7YeWfXZp4VkF4R5cOYSJ6TxVw5Kv7UovdbBHWulGCwSP9drzfpQ
	 oYo7ldCtxSE3iEKgdSn75p3h6m6GJy0961BBJ2dsNEi4TJHCjblEfViRPc8qs7sErRQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RQ8Empnl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4406606A31D
	for <linux-sound@vger.kernel.org>; Tue, 15 Dec 2026 05:44:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4406606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RQ8Empnl
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-ce1a838a5b6so150447a12.1
        for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 21:44:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797313467; cv=none;
        d=google.com; s=arc-20260327;
        b=MY+JiDkBFjh9bNcqgMHpwOxPqWa708zZn6XPLRDifNU01l4YuH32mhp8MSopakvBOS
         t0eszHL/VF4kh0xwWXGVAL85T9jfpBXlTLCsi2M2+9QK5UoQsmmBDYfnxb7rzsa57O1V
         IjI/YHD/9YlxP+WdjYIRaX6vvp/1CZ/TYrCKTFFS/DGib4jCJ8iUUkswNSQW82R69ZCj
         9fAiig7l63f3JOpmD0blM4xzhAVDZ+3rarKYzqmWf2eaIdjqurtPqV0CdCKjxuCQPJae
         fza+Gryt53P9GD0fMjIfG19toYGA0Q9u4Omr1lQ3dSzEP1/MVKhChoRHI5ncgxAaWKiO
         vEXw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=5xl3t8fG50QT1tyk8faFYQLpmK6mEFB9WYK/XRJGqJU=;
        fh=j7qE0RlvzNR5Qm6xA4ehUDBqPqcz09gsE3Wa6zaxdUU=;
        b=IaGuyLJ7Jb+0w9Azmdv3ydCQ2/ZsuWzXrUdr8zgc6HjNz+ZMnnj57iMG4U+63y/Gij
         3UOPOemdql3sppul7RKVJuTA4oLOexhUpnAxcTFB7A5CCJE1SVJ95AQqIuxhdy/euNJm
         PjcxJwmhSqJK6m6nATV5Oo2kgdhl4C8xNI+EwFFTXbriDGEvFVhHwT7lUoF658ATV3Jh
         XXyFqvDvt7mRohE4FgnppOdYs4oQ6FGJQn4Xm0V2mkgY5cDqQVKRrTFWLXDVIu0dwVXz
         Q+463/XVtYdaQPvjgv3BFLAklUJv8xKNop1mAN+6cAINTsYpOD116SUAUHelwjfdGoqP
         0jeg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797313467; x=1797918267; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5xl3t8fG50QT1tyk8faFYQLpmK6mEFB9WYK/XRJGqJU=;
        b=RQ8Empnl2QkUlmBAAYMWG2XOlyaZB5zYCoNHKDjqpUud+auH6ohytjtDB0mD/vCcBz
         ttIi464c1qsRL1uO10v/nfiSSHZ4npv6oA3i8HGWr8uk0iltny4ahEmeEI87Y7VLV0lL
         f3eZI89nh4FBMkmAOwrVEuVLFLQime5UYIdqIZrtWL0mqMH2WLwGrxkPa5n+sqN6uJRT
         ltkiW1Ohe/IFJpa1+HEIp1BLict8TehJI+JqVJ5qnowMgwO6U/2Vr0lPCRN15CVQz4Kn
         2OMEHyOOv0/P5dRMWeYULVXFs3sB0n1rgoTtkMz/nuWsRHWt7KC0+5NPTtSicHk9A+XB
         d5yQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797313467; x=1797918267;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5xl3t8fG50QT1tyk8faFYQLpmK6mEFB9WYK/XRJGqJU=;
        b=0u1fmAeBhmolO08YuS5ipYnMoQQy0q/qUHPg647FxqXX34aISZZJ2Lbqo/w1crCyHL
         YUkPccblEg6pHu57JWEnX03NH2DerYgJxMofwZJoKmOBoTRB6ZACcP9I8sJCU6ODcdU0
         nti9xBdYtX2X37UYKO9PdiPDwh+wSoP70Shtv1miwkFOfxWUEIjk9eoyUXngKHq4Z4Rw
         30q5oJqPx4P/q4zCPmLpg9jJxLJCfH1l7Iz83mn0ffh1gBwCDvaGM6o6Fp/Wv7mP+RI5
         9RtQdZAtveYQ1by/uxmpya3Hvp1RwgQI9IrdEsmlt57zAFBhtz/Anox8umq+zWymehtg
         O9Cg==
X-Gm-Message-State: AB4q+uFcKE0tgupx4xEpowiB8k5CvTVSK50fJltt8bS7rPFknkmG5ALu
	vTAU9jfH+mQWE+/aqsWulkuM/zcTBQxNZIO4C6QCZyAER3ms7zVCx++BIZdxAm/AUSPRhCaaAYw
	yJP5uaHECZA/M41Z1ofEmW7dGx6WEkYE=
X-Gm-Gg: AZFdTZcbKdlBJTT5iAkxfblT7JgsvB8JY6LWHELzP7QZisWRSxm2AaJiylSO2ybwwWO
	17p/HiNQ6xadsaZDMsCySfEVQvp9jzwDSbmkxT05BUyqA7omqOQ14w4rvoqJ82d2xfRZBdvniVr
	iv7leeDFlEKzGoBEn/VEtbWynyo1WJEL+pwibxLnc1H4UpnmKgWZGxR8HDD375uwYrqX5xHPGJv
	afilMSe2v0JKKhvxptrjIi6moXPpjY9w74+7Ru2gUv82WQjsaVtDNgJP8i10ng9qAK3dsR7ZY4o
	SjxHAqoZoKSd9pCFFm0MX45sxjSW3qTfS7ql3QIqC2KtTqS0klfPml8NCy5eJdhxNW6bQfxGiGH
	0owAQe2lkgmKmFH165u2ogL0uChUvi4q4qG4aJdPFwalvwCOq/iAMwsQX3wMiWwdmKSphrGdsMh
	2qcvx/FXZK4to5JIwaEV2n23N4EYwTOLASIuq2/i3JyOS/93PmZ4iK7WMBbmS6D/4VA/yRqw==
X-Received: by 2002:a17:90b:53c6:b0:3a5:c08:4c41 with SMTP id
 98e67ed59e1d1-3b931c359a0mr1004722a91.50.1797313466903; Mon, 14 Dec 2026
 21:44:26 -0800 (PST)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214112640.532744-1-phucduc.bui@gmail.com>
 <20261214112640.532744-4-phucduc.bui@gmail.com> <sashiko-outbox-268444@kernel.org>
In-Reply-To: <sashiko-outbox-268444@kernel.org>
From: Bui Duc Phuc <phucduc.bui@gmail.com>
Date: Tue, 15 Dec 2026 12:44:14 +0700
X-Gm-Features: Aa3M54r7_zocwOTHToPCkpBACTlEzdtT5FRI_jaDFdas7ojkkgiDgFqWZMWPOhs
Message-ID: <CAABR9nE8r=LTewKiRVWfLJBeAOK+qyWxQxWWAbYB2T9kqdGHSw@mail.gmail.com>
Subject: Re: [PATCH 3/3] ASoC: rockchip: rockchip_sai: Propagate optional IRQ
 lookup errors
To: sashiko-reviews@lists.linux.dev
Cc: linux-sound@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> Should this include:
>
>   Fixes: cc78d1eaabad ("ASoC: rockchip: add Serial Audio Interface (SAI) driver")
>

Agreed, I'll add the Fixes tag in v2.
