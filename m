Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796792787;
	b=nmGTXav03ECmUUzbC+cMgKC44nQQv8zFhZtP+VGncf9ZpqjUWmejSMeaE2EdNQB5eD8Z
	 YrSWJd4fPCw391d/a0JDo5zSsqTFqVhzV0U5nzbtbBBU0zg55gbPRiAh7o2bsgZxbq4qQ
	 S9Z3sdxVHJS25qZryYOtDoukOfeRb68VhuHzkhwdwomgrG3sKxYwfZUnZ4BPdJkiobS36
	 QRoMTJl1NNd11bRTphAMeT/cVZ23zJCL0HuoonuG24gysN9wZ0E2810F/PY2LUVNdqRUx
	 /4PlC1SNapspNV4z+l8rhzEQpPbHAf+s9uy07+z56L94IJNeYJ7GhS5doAnJ/PFmwqQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796792787;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=aQwnliTfv9qUkQlITGSSrTmXOzNbJeyeKW8SBumZinw=;
	b=p9p6FlDh4tEP4Uld1cjjQ5F0TOz+shU4vAOAWv8DesSecbvMUt4Q9fKO6vX+AUxsq9fA
	 tjGOT/fzk2YH+zp/kEs0xQ/YXBfM3DCe825XHcK1meJGc9kbtLlhxU6jYxSS0/lU0zZ5I
	 rQl+6XS4J5GZZ3Au5ZYdPqYAGSLLF+62eJz3tsj7xEPtUmvMRV/gX4cKZQvhcBc1GVN5O
	 BwbFJh0UeXril4CXXcYh+BT5akzgyO3Mmiw26SPhClC2CoGHIORxhwbimCDLi5MNf/Net
	 ep4P3PyG/M9AtAI98PIpyTOriJ3K9MiulGGii0Fz2ViZNxKtDSR0kLb5UvaMC7gE9RQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TwxJZXn6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79C9C606A31D
	for <linux-sound@vger.kernel.org>; Wed,  9 Dec 2026 05:06:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79C9C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TwxJZXn6
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f1d18fbb98so3012975ad.3
        for <linux-sound@vger.kernel.org>; Tue, 08 Dec 2026 21:06:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796792787; cv=none;
        d=google.com; s=arc-20260327;
        b=QRJUYHV/KOUn43PgltxNbOgrlbq6g55c2MMrZOAtLje/BSBUWYI513tvr+dnCpmxtB
         5grRkJh0BMUP5L4F68NT36uBSZ9D+tEf4Bw1MsMVDBsl+1DztnabHvibMOHPPonpow6K
         zCm4QxgCOr5DyUjVW6t9gqGM0uswKrfgf3NdzZcTc636DVb6gYPC4Me/b4VFGKXddOmW
         pUCVbv3YfuH6IFeIJR2yKYPOalogtwQ2iSc8bkDWrGu7x9mBjQ1k0aqfz6CvB6EwE3B1
         g1SupW9LfVbyOCUuwHDv2GbTJH4uQLj1RYF1ZfSl85C6GwqiX7/h6XUBq09VJvwJxgIP
         Mk2Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=aQwnliTfv9qUkQlITGSSrTmXOzNbJeyeKW8SBumZinw=;
        fh=P4QNk+Rhl7jcTRiRNcuj6icasi7UsBHu6zU2UeObhx4=;
        b=AE0LAbwZ1Hv+Xia4G4290xein/PrGTfWwJXYbULX8I238xNENNf5Jyu2Y810ftB2ZC
         4qUjsfpqQiVWmmCp7ZEZg4GRl8INLwqWJA6GD4UjEtQNy3EefYb1GwdyA7Aa1MwDihha
         anWSHz3JPKA4qyOSuHJmHrIIh1hIpSZMywVmGVypJ28wWFBjIL7tNUdmP1wIM/sZFaJL
         45Q5mGOM76iKpwuVEpJLnqwePtWmBO0IMI0DxXreJCA9/sk/xBOPh/cszmTfUrg5uOQS
         RWlJgx461/oGg+d2oy9KkqTc7qHHjsSGYgzRGn07hCEBU5g1nc2s+SMk56MltYwodP05
         D5uQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796792787; x=1797397587; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aQwnliTfv9qUkQlITGSSrTmXOzNbJeyeKW8SBumZinw=;
        b=TwxJZXn6Rzx0/YblDMnvmXYVDmxD/i5BKp0VMZKyRnCUZoBv/+KEUYfEvi+8fTNe1V
         JDIsyowzmE7d4BmYAXC7WR43icMUPic+Y2oLUqj5DHJM6UlckrNf6RJQSg2cAwY8Ycfd
         B/lzY9/ZP7czCCNFgWM8T13s+J9CJKiSOB9ysN5D5cYDRkDSNa3quzmExYehum3JCig2
         yZDnnw1FvXWoOuHAsqDhiQSzLRNzU8EDaZsve21Cbq1Wd4NJ1ZDAqIqNZ96XF4L8vPdp
         BA9aninHoa0fYBriiMWsTv6h0JAwrnezRiGJYr+wddH5BKtBkZ3NLoFcD/Vk+oEeliCM
         OYuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796792787; x=1797397587;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=aQwnliTfv9qUkQlITGSSrTmXOzNbJeyeKW8SBumZinw=;
        b=jW8U7NJeUIe6RVNSeiUKRWbk8B8IGoOCrygv8X/TTDtRBSbHAQUvVsHno+c1o8zYDn
         qbqHqj5vqdigXRAdSAT2LRtM1zktuFi4DH4wmewPzRbYz8cHJczpX/AESxAlTZxiQIAi
         UvRVjS8SOmcHmowGmP/l2i14NQSn27FrmZ+EVUtjM9KLVESxbwYEBLlke+u2sy1mctRb
         iapybR4JyVW+DLPNJILEh0/3JC9AtPi69UuCQCOj9+pyKNJ0ZQKXY7xQE+M1IuS+Jvwi
         C1xxqtMC/C+jtyFBTI/p2HAbaAf8wvDv8hpYgeTY7DSaMREXowfddXYvL0muuvEAnr5j
         XWVw==
X-Forwarded-Encrypted: i=1; AL+hErF7PpOLYEq52V4RVayIoaZE1knxKewmAQI4Juo19DfeNTNWFJW3q6CUTae6ul3Ls1vhkF01fKkzTinS2w==@vger.kernel.org
X-Gm-Message-State: AB4q+uEiEpFGfAxa/mvJ8pXYsiYX+1ll4uBMjmHHUvXFGe1/nGt5frUs
	I8hx3XOW8r/QxKiaSBg7dqOga2RNkP0kXfJpynuw29NzKCf5K9W/X3WnvyDhQcAfc6+H6REBCPE
	/jpWlT+7CVasOwONePrI9zcRLg+Be3oQ=
X-Gm-Gg: AZFdTZdBIE8GIvUBrycaCLLSGaPNjlH+eFQEgzGMIA4+8/I6GFzYJfcRckrxOY0KmTS
	cBkxIrecOzOEVg1ptQ4wrcoYwyGevmtdOSU+mxapNemLipiKm9hWWZX65FT1awsuTowqNuQKQyL
	Og9u0OZmBWUh+GuX3agsZRsIjnKyuiOoO2f4alNJrnnpzSSkDI2dcrMGGMHXQ7olveY/TAP0wB/
	mDT+3oMFpiy+LlClM5tyIdm8J6KTcu3suK4WBrRUHeeQ4y+mEKrQcfnQ+xUzCvDxGODgUzLyiG0
	WqRT6EogbsS3J8daUUKwEqYkOBDr1meTTkQmHiqGlnVSpPdHnC7El9ZLnkJdKmSliKffY5lEt6+
	gRCpYJDUxWV0IiqjmzwCmtlY/Y/09p7PaS5qXaOOQJe13X1IVjI1Sl5p3zlq/htNnhau9RefKb3
	MWk1exFppHEB8mpdr1VhUjC4YIZnFLPmBvJU2AzYCvd5yqY9Mj
X-Received: by 2002:a17:903:38c4:b0:2ed:cab:e973 with SMTP id
 d9443c01a7336-2f42c3ebac3mr16427455ad.13.1796792786845; Tue, 08 Dec 2026
 21:06:26 -0800 (PST)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208111315.58981-1-phucduc.bui@gmail.com> <20261208111315.58981-4-phucduc.bui@gmail.com>
 <179673440060.6344.15255639697635349480.b4-review@b4>
In-Reply-To: <179673440060.6344.15255639697635349480.b4-review@b4>
From: Bui Duc Phuc <phucduc.bui@gmail.com>
Date: Wed, 9 Dec 2026 12:06:15 +0700
X-Gm-Features: Aa3M54rMx6x3y1-9juRPO72XREggPLHzB0lostDk-ToeQZCzZPR6ixLk0dE3q78
Message-ID: <CAABR9nFgx8_pAj=wfsuDh7ZuSUn8_6Kzw2wuZ+g3LfHJfCS0=A@mail.gmail.com>
Subject: Re: [PATCH v2 3/4] ASoC: codecs: da7213: Use devm_pm_runtime_enable()
To: Mark Brown <broonie@kernel.org>
Cc: Oder Chiou <oder_chiou@realtek.com>, Shengjiu Wang <shengjiu.wang@nxp.com>, 
	Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
	Support Opensource <support.opensource@diasemi.com>, Linus Walleij <linusw@kernel.org>, 
	Cezary Rojewski <cezary.rojewski@intel.com>, Peter Ujfalusi <peter.ujfalusi@linux.intel.com>, 
	u.kleine-koenig@baylibre.com, Arnd Bergmann <arnd@arndb.de>, 
	Charles Keepax <ckeepax@opensource.cirrus.com>, 
	Sebastian Krzyszkowiak <sebastian.krzyszkowiak@puri.sm>, amade@asmblr.net, 
	Hemanth Selam <hemanth.selam@gmail.com>, Chancel Liu <chancel.liu@nxp.com>, 
	Kees Cook <kees+treewide@kernel.org>, 
	Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>, Myeonghun Pak <mhun512@gmail.com>, 
	Marek Szyprowski <m.szyprowski@samsung.com>, Sylwester Nawrocki <s.nawrocki@samsung.com>, 
	Wentao Liang <vulab@iscas.ac.cn>, Tristan Madani <tristan@talencesecurity.com>, 
	patches@opensource.cirrus.com, linux-sound@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Mark,

Thank you for your review.

> > -     ret = devm_add_action_or_reset(&i2c->dev, da7213_power_off, da7213);
> > +     pm_runtime_set_active(&i2c->dev);
>
> It looks like this has issues with leaving regulators enabled like the
> wm8962 did.
>

Unlike wm8962, there's no IRQ path here, so checking the return value
of pm_runtime_set_active() and disabling the supplies on failure looks
sufficient to avoid leaking the regulators.

Does that sound reasonable to you for v3?

Best regards,
Phuc
