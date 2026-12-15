Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797313477;
	b=d564qlJRHsY2dToD1HJbqgHkkKCbtadvLkJY3WphhK5Jl4UP+uc0sXgAiQ/oDrsjb2tX
	 gGIDSSLqxWYViyPKCTQ84mwrFTX2SUqnMNyOjcvLxVMDgCQCZQf3g2wAKK2pmTn2MlzV1
	 E3QxBSLXahpaf42oAaOq4uQRmQI+4vvLYNorGw5ShDtHPWgAEFTCLXFxvzaWFDsjCOanT
	 fstTMBJ5Ikd8k1HkUWQIUyhJ8Q1e2sDcQRWfFr0XlXZHwZXR6TIvcZhAW8TziypTnUPt/
	 zh1Sje92aQtOAZta4ZdgTM4yAcXmo6Kj1JiASIS2vLJyMZDCN7drWhQlAQ/N5ZaRtKg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797313477;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=VA5CE+8BnJP1RHNg859h/pcfpWnzLVWhLfX/LgoznWc=;
	b=GEB0yJDArLRKKr95dKuzcFAsIs9+tDnx+5roVTq1WGetF96TQwNAOcXMYzwgqWlKOCz4
	 qO/NXDSawvjlycyWwW6Qs+roqSY78aTcbrCA4TFabonGK449D5oj6uG5tlFLXiT/iaHTY
	 IPRbiLXlaXa5LluyrazekWg8OhO43BLRXoGS8xZTLV0tWsiswHw/1qpHs5ZNdd8Gf77zD
	 c8Pzo8CXtX7vX3DFGx7FDcwZvuuMmNVqQtQe3s7Dj/n5UcMyQ9UBzbM0e/lKvQSbZIRDN
	 A6ztnBAf4YfVTdoURZ9pRTyGn/4Ekci6PJLtk7xnF+m0uZVeD8VS5saNIfzqDp6fJmA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uCJDuFpo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C01F606A31F
	for <linux-sound@vger.kernel.org>; Tue, 15 Dec 2026 05:44:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C01F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uCJDuFpo
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b8b7bc139fso138940a91.0
        for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 21:44:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797313476; cv=none;
        d=google.com; s=arc-20260327;
        b=GmaKXMF5icZCpkC2+o1e9wrPd+S4PQJecy4Jr/MbFn3K/umVMhBzTd1jzaAJ8n3Njl
         sLfmIMceEqDTCuRQmruaQbnODVe7H1l/wAWEtrZJvbzuF5aEeBlWl6cO1a3ShSQ735uj
         pxy91EsMeKQSrznCwvsTVpI1i6TX2qNUKK8hvnB0XpyyRtkRTXpJfEP+wR7SK4NLS5mR
         k3Z40i+32srLs4QBxLdGd6+nOluSDp5Ows6sZ/EAzOb326lPX6l4fEM2TRa4t4ZJr9pN
         yAzM9qszvsHpSDHpmUWpx8Uemv52ny4IGVL1uUe6bz32S1v+xj0bmavi6rQF+y/SLk3Q
         KjBA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=VA5CE+8BnJP1RHNg859h/pcfpWnzLVWhLfX/LgoznWc=;
        fh=j7qE0RlvzNR5Qm6xA4ehUDBqPqcz09gsE3Wa6zaxdUU=;
        b=cTXPzpqCV4oKlHfHQ193oE/YfYZfdAVxGgNmPhw1qjAX4boDZrzR55AvBVDgeJW9Lq
         NbzHWd8HxLAXR00fNc6siCfN5ElZOm7ZVWcO5TjMSuZy7EWe2LG3hzrqWyWDic33pAfH
         26vHEBHpp+EqVn0E/lBIlGjVJLbQbin4QyOsgkr1VqCz6SYjoSnHOvwgeMcd/Wx22cRp
         fDBrE1oZapxyN1JNnmijCDpz6/N/+OWjdgN0FH6gF4zybGiQnM3BpdZaQQHUSog93yhS
         QYbXAisgd1AB6OVG/lBF92LUVOYtPwLZwXJWzWUf4aVwoBjLQSuxPmwj2mn9HQoDgY6w
         L8Ng==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797313476; x=1797918276; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VA5CE+8BnJP1RHNg859h/pcfpWnzLVWhLfX/LgoznWc=;
        b=uCJDuFpoLuctU9TwUf6cr0wwPTzIgUBpsMETOTN3p38FHLYgVyYsGXkId5elKGnNxI
         sbDk6HYjMhf7C5X3beVTfKviwsnXdS532rMKBeMBrn6ZR79TbeNfEos3Iwiy4sGpfqQ5
         J7eMop7VO0CW/ovtSAWwcZ1ZodgmiWo8kxMtNNMKFoDHF0J6GfzYnsOyALQXo6rCSaCu
         NdRA2Ii85Y866R6wPjylxh4r7aKEPIozD4ReyVFSUUaVSaOJzLbqkdpvfQoVySL4bU8W
         KBcQjItpvvnelErlPMzzw0bLxQ9fVULUZ0aHbf245AWXCsJyknx27EEkM0QBcQgoHsyI
         vfwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797313476; x=1797918276;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=VA5CE+8BnJP1RHNg859h/pcfpWnzLVWhLfX/LgoznWc=;
        b=Oja6si+c+VO45Ij6+EFDQ5XPXmcfksoDjZz5XXRrYdpYYuhwQZED+0Hm8wI/g/MFZX
         uIM0HP9F4fFD3mgXrc5vjm9Zha8lYStblKJ+J74IT1jJ6LH3wWTqQ7frX+gzbvMGE9Dy
         I5eqPRqHzrrgzq2ROhgsvJdiTfYFtWVNiJM/PxNiCC5LPV0QGXEA47uTl4/bxQvGNcMx
         rlhD7LK4Zudj58EEShdijjSeCGhRbyBz86abZpK8Z8BZlf0Spi05TxrcXt48oXKxo49h
         YrrcRNAHizL0HLC5HX1Rwl1KJ+p3j9JOBc2QDpVPOLOrPyz4jhJbfm+eHOvrzI72PrkC
         q4IQ==
X-Gm-Message-State: AB4q+uEX/C3SJafr8x3YvkQS5ZRWiBs+wTpJykgxUKm0mbr0dXAgBd1M
	IZzu/rlf7YoZC/6YzBXlRfTNdQuupofa7f7MLQf3enHS+9JEd2cx1s+XTzsB01NdicJMy2xOoUJ
	RiDkqXigLmz/FqPzME+FfSlhlX+ndJsQ=
X-Gm-Gg: AZFdTZdf1qXJ7VcQ91wUvupVWwefsai6fz+uDuSzPcZ6S8WFk57oXWTzKDghYbC0JRT
	N3YXB/rc62p5mE5FMUJDhSXKT9js1D+dKQFO3krgXnIZ0Y00XRHNuUsn5Uj3n2T5eKrgg+J7uuu
	KCsdjQ5/5RF2Y2BCErBlEFY1M/8D34PWjsuU99AEm8/vKnqbMy62SLjUMG4tLJlUaxjt0gVWYNh
	z/iF/FcogPRwESCn6a9TrWFuBgomh2A8/ETjGu+608cgBd+efGUE0tzn+TGkAWbZYcyrGa6tY0x
	EJ/RXnkZLDQf9lRQgR4jkJXjFgo4oB17+JJluiWyWbZ2dNZlDroklRuO1jhb+hMybcnnxSBK17+
	xyeZ25YmvMaz177agDY+WLk3+P7LQ1u7Bw5BjVzZ/FNWNYlt/ieakH0aDKt1xukt9mq7SY64YdN
	do+Yh5V28nhJfzObNucw87Y0yVzviaiGvgm61B4cmCOOSX0Jzh
X-Received: by 2002:a17:90b:384c:b0:3b8:a6a8:e89a with SMTP id
 98e67ed59e1d1-3b931b17cf7mr1062176a91.36.1797313476033; Mon, 14 Dec 2026
 21:44:36 -0800 (PST)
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
 <20261214112640.532744-3-phucduc.bui@gmail.com> <sashiko-outbox-268459@kernel.org>
In-Reply-To: <sashiko-outbox-268459@kernel.org>
From: Bui Duc Phuc <phucduc.bui@gmail.com>
Date: Tue, 15 Dec 2026 12:44:24 +0700
X-Gm-Features: Aa3M54pJUx_FD9xM3IfQvgfVAEnuGeXer-yIy1GNydBcmgNcVqsXiJD4-mSDK5U
Message-ID: <CAABR9nEXPA1SEagd+y+GrEV5PC6K+e-ZiyX=_4i5Y4zLvPZ62Q@mail.gmail.com>
Subject: Re: [PATCH 2/3] ASoC: rockchip: rockchip_sai: Enable runtime PM
 earlier in probe
To: sashiko-reviews@lists.linux.dev
Cc: linux-sound@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> [Severity: Medium]
> Was dropping pm_runtime_use_autosuspend(&pdev->dev) intentional?
>

The driver never sets a delay, so it stays at 0 and behaviour is
unchanged, but it does keep power/autosuspend_delay_ms usable from
sysfs. I'll restore it in v2, before devm_pm_runtime_enable().
