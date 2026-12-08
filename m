Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796688438;
	b=HSrI9EIdLFDodu3KWZNnGHNVHoTEg8fNkX76ib6OmPu9VjOgHhyk1EvivyS5e3es6KZF
	 WKYLl4JKmnjp9ZwqppV3Il6+9MHE+QfjMgBg6uAIvY9eoNQvdkSPlmJQQLXAfv67ISpj/
	 OhMRdb2tNLIsUqcXO3soArQWds2bdReXquvA7p/pKsKiHWYWGSCv156+pXNQ19BHIo+a6
	 XAzz9w45gFB8ONMHOxi5XFQtLTgLJqoR9VBEOpwxvPkIQyVwrOQMUrh3bT52mCA1DMSUK
	 Y4S6xSHwajAPUh0vHzeJz531i51TSCvwgHHOLSPdU+c/mw2KKKiNP99vm7tBBCxBASg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796688438;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Qv4zByHJbsidsx4Mln8NHQ7PXtrmwVilS3ujKhBFw+o=;
	b=mX9LS27cQkYs3jz/IJFKITAccrcLKCKgRYzeAg8rsqslFx+T4Ms6P/C3fNtnYAWS97KZ
	 iT4ZCwnlVWNUO9M60cfugQMOLswnuHYNdx8QqMN8hKQLWqrzIXUIlGuHlrxZznl4l/xq3
	 KCE0Y3Teu/gjPtgV4rE6lYqSJ43ffmu16ZZZHFc7fjZxXAbfZqrhrUWpINwtlhejEaeCS
	 8DP1BoValp6C7NMQ8/pN6dJIku67DPnp6DhQfWJ8JUpt4M9ym0usauDiWcv9jhupfoUFq
	 0lH6Tlpi7nbeXx+E8tEsutu8iKlM8Qu5ScuC9MSPmIB1OSJEv3F57jvqk2AX8PS5vrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UvWVKWcX;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B375E606A32D
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 00:07:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B375E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UvWVKWcX
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38692f62b22so8139467eec.0
        for <linux-sound@vger.kernel.org>; Mon, 07 Dec 2026 16:07:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796688437; x=1797293237; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Qv4zByHJbsidsx4Mln8NHQ7PXtrmwVilS3ujKhBFw+o=;
        b=UvWVKWcXBySabow43lwYBqKTlQNqGFf0AKlBBxjECg78AlFeVPXWPQNh2rvXGkTN7t
         Jj4WY1YABhZd6kWI1sNdTLuz933jwy2OAdqO1bB/RIyTmQBhEojdzvCCKR2ZSbbcubG5
         Ngs9YbW7pGLRChX+HaI1N287RUYQfdnjFCK/JfmtnXKv1iH//m66IONNGFE1mMAc47Rz
         Qyk1LwwrdtKwI8KkEMoIRFceqB8az866feK+PTMoxanHDYkxZJ3XQC8pBnVKI/Gq6f7q
         bhAlwLezlzxQgKvSHsz2i7ymUIQlzezg8DDE+u05fQuBqclh3DRUo62tkrWjYexUnCjL
         omvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796688437; x=1797293237;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Qv4zByHJbsidsx4Mln8NHQ7PXtrmwVilS3ujKhBFw+o=;
        b=B3vOlzwXWFaWvK6HawNdeTAcBdV/QS4bhAESk5ZalLRf1+9T1uDg1Qt66dHCko6BfT
         73QkpHOAMqrSrBsOEZuz4OhF5A9PzN14Eb5riRINAaJkcrbUZHN/nGsraHn3XKHrPpNi
         0IcNmB2HxK7uDp/y/dCNWavytmdXQaF/Aqs1cNLcrHtFcUlxM+Y7vwBYcOpV+I5UWF7H
         g3pZDXyVxcbCV2KrK2lvT5GoTXySShD/JRm15/l2+7HseEGs5E7MlfqGjAgsb7+5Jczh
         93tKGwtqEdeBxfyvHRlHfMW0gjX1NSTavQZWZwLu+pX3BrLLi16p0r5YN8TS6l8E7Xx5
         c4dA==
X-Forwarded-Encrypted: i=1; AL+hErH6fQdKWKD+APTD25WEQb9APFuPx4jVdqH3AdG6p3TR5ei//yLLMO84kfYnFnRcyiMUalgFSPC61yxTRA==@vger.kernel.org
X-Gm-Message-State: AB4q+uG5HEonsFmlvFQcRqRWjM4DoUOVpizhy3IzKJk+LoriNlu5BqzB
	85TC8rCKuF71hNbeIguVG/EBptMoOD01bnjfxgmVUPssGxSc94A+Pg80
X-Gm-Gg: AZFdTZdoVg+zbXQZhhHWZaiRHlBbLrM46tI3uYn8hPcw0ySm2DhJdjDxzCd7JtdpWC/
	TPTcysKbulzxdp33Ps/y6bmOq5ofpu1Z6mQ/hFKE2DcG8btkM/BrlBm+B0xoc3uJocfxIfe1HLA
	3A88ZqcImQQcQaEZerYSxjOixwYk5DMW0mTGtpxUbBZYngRy6SkD2Fm/ejVpBccSg0CYiYqpMzy
	U+OKJ07ZLzOgJN8gnhxmT7GCaev4XN0+vKOSnTzT3MI1egubIe6n7MIp0SvHtQCKHgLNq7kgqxS
	pH0Dv8Nti1KVczxmRrLVJnasmG6pvwcV//9cIIo6KCagAh8NNTluJ/8iqrA5470Hcvt0yCiF87Z
	UVjnv++sHFq1B8NApCE2bT+SsRtS2rQXsZbEjcrleWkzx8skUVCEARobHOYlkucn6YE1ORfT1rG
	QEoHhc0j24No7CtAHR52rQd5QQ0IzMQhqlYGnRXeu3FCtA01YVLA2nt7qRLKu0nJ0YLJqrYRpbO
	sHFNXntjtNZopNeorYmuqaDkvy8gT8aI6nERY66uC5uAlUCHrRGTvTpBKblQ5RyknQLXxjIlipZ
	GJz5EPe3qu2+u5QPkUijLKslBgOUnCfR4fzYZt6zqfZLTTEF5RFBlgFSZVYnaVhU54FBKyQlZE+
	4P0KJmCPojbmhv0LsA7zOZ8VYLvWzMxkxEIMK726+
X-Received: by 2002:a05:7301:4d0e:b0:387:1be3:2c1b with SMTP id 5a478bee46e88-387521958e9mr11748677eec.15.1796688436834;
        Mon, 07 Dec 2026 16:07:16 -0800 (PST)
Received: from nugod-NUC15CRHU5.tail9f095a.ts.net ([218.237.104.87])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5e7dsm50951376eec.19.2026.12.07.16.07.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 16:07:16 -0800 (PST)
From: HyeongJun An <sammiee5311@gmail.com>
To: tiwai@suse.com
Cc: broonie@kernel.org,
	perex@perex.cz,
	shuah@kernel.org,
	ivan.orlov0322@gmail.com,
	ben.copeland@linaro.org,
	linux-sound@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/2] selftests/alsa: Let the pcmtest test run on kselftest kernels
Date: Tue,  8 Dec 2026 09:07:12 +0900
Message-ID: <20261208000712.1300358-1-sammiee5311@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261128065228.3628550-1-sammiee5311@gmail.com>
References: <20261128065228.3628550-1-sammiee5311@gmail.com>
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

Gentle ping on this series. It has Mark's Reviewed-by. With it, CI
kernels also build CONFIG_SND_SEQ_UMP, so seq-ump-test stops skipping
there.

Best regards,
HyeongJun An
