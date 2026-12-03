Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796315137;
	b=kM09IYSNI+Syudmf9avqCIeNObeqkoY4z63PnUEqYX+nWmsK6Etr0jJdNvYV4al5jNal
	 FPy6yeLVVVGFCHkzJjo3FkfFVSkwQpmBdfXELQacMO/WcS8k7nakEETHKggLbfWThjRR+
	 zKlvI4/5pWow+Dn6qkMw5m3jiCgRA9g3yIzl8RRKbcJiPFJsbiJbDW9vlUbnUC7x2O92H
	 /LEGNeYuKRgI7uMLkMbJQpUytvxHofJAudk3fWiRaVk79WjSIMfXLbYO4n1BmrEsLDFfi
	 Y8BixaUJBT4/6AdEg7BfauwZkeVqEExyqyUZdhnggOtVJ2tG2n6eTuhUJxNmJSiPG2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796315137;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=l54rhdyhxlMNX2GFn2CVOvnyOIlnvJdYYt5/lKi1Uv0=;
	b=hJF+VhNbkFNWalCVm6Y+l1uXrYhOVi+P3POq1Bl3i/0iZW2VnZA7oOFBmyJ73g69PCXf
	 W0K0PE49JXmTyuSLrSnN46wFdJAwKRwquEIQIAmWNf9Eu+7jc8nvTMf5wbCQKFmbNwdoM
	 YDJsCu2YehkTdJt8TdCVoBFbOUrHkhbzkH3VUyhXpJSssWKDc0V45jpoEK+yI8GqFk+py
	 zPN/bL0NcpYUkG6Yp53Bg3ApBqUeX8Vs7+OVapHlwD9IlxbWmPllzqJuYear8d4AITleC
	 hhmaW+7LOFw5tDyHzdxaQZlIQZ2Js2LuIFSZ02aKkOh7qj+yTV3PGKqb3oddgbeQaJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="za/x03Zl";
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4517606A32C
	for <linux-sound@vger.kernel.org>; Thu,  3 Dec 2026 16:25:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4517606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=za/x03Zl
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4b79502c27aso147600635e9.1
        for <linux-sound@vger.kernel.org>; Thu, 03 Dec 2026 08:25:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796315135; x=1796919935; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l54rhdyhxlMNX2GFn2CVOvnyOIlnvJdYYt5/lKi1Uv0=;
        b=za/x03Zl/rWg/zeaaltVFw4CVoR+P+pbItdMTq1Fgv9aZIPYkh0WunEmadvwnt5FZ8
         2CJ+aKfr3VzAHNn+M4BqJSYeESKLRgfy7ZvkQIPhjuXEHn2r+YrEcP4dvwpfk20wfmdR
         +iFG3W1M15/jq9gwwQwCDD0qweVlCPeaMD/anIVX+SrkREgys5+R7BgvZVIH5z539RdI
         x1n08OnyVKSF+/Pz1vgVfKZqRVe6uzhkT50lkqIDPQOXfD1O9bkOJP3nQuvlDWsCHFQC
         slbKv4ZssEA2bZ3Bky0N4vT/y/AAdKocWgWIGW294HoodH5Osio3Bm5FKqvGxyiUZktg
         bRoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796315135; x=1796919935;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=l54rhdyhxlMNX2GFn2CVOvnyOIlnvJdYYt5/lKi1Uv0=;
        b=Y+qmFR08fFU5njTusHjdEPSY16K6cXbDfVog3W3VC5JUfC7jE0CgDAZWpQrkuIcmoy
         RXgP8PP5jPXlo4rP/qFunUAyTd9ufmIevgW37InFH4OiuzLRCh70oIXGNOq3LNHCxapy
         BUjiHPdHWUt7bs4lpkSaOeSo36EJkJZc/mzHGhsdh+NCOoKr7BgxDAoLuRJOnNiwcdkb
         O3mWbHaNb3Y2sNmPCWmD61UKNT5G9dj8vYFJGUoOxpOhP0MI8aRGv17MPzydoxd94oBW
         CnpTdvZ7abv59d/bGQsT93heTJ4vSDdJnOFoFKBVFD0IESQW3BS7f5H3axhUG+lVpep5
         mRdg==
X-Forwarded-Encrypted: i=1; AL+hErEehc3jH4yVzchQcvQ6sPmiTJVsFNwiHPj682QKNk5ZSUQa2AbQOoMxg1X8XRf9nCh1gI4zwkiLjXNrtw==@vger.kernel.org
X-Gm-Message-State: APuU4Z8Kuo6Wl00K4w1IUonlfUMVuUe5mRQ026VPXxcRfIhjj1ve0CUq
	18MMr0k9bZH0KeNXAzs0e9JH4Q8u+zpOgJ/8SNJdXV2L5z6/XywqqWRU
X-Gm-Gg: AZFdTZdPcB5zyPf9Yte64YjH+RQUuhZNIxHf0mS0PPdDsUpix2enicfQkQbFzu2ylQS
	65WFPndspnvVhET+BLbqo5a744WXAfwsfaGCSIkjLtRPNVnaBYeFVmovP0Rr1U9tIjWghNMzJy9
	GNhsv07DOwJP1eeuUghG3LYYkCS1kIz46j4uJ48YMqPmWWuePsaPrkqwg9NU/y0jE/yCurd6gpx
	7HjGCASA0Jp7GCQaqMcsGjjc93UD3aSTgf6bTgmcij2HX+O6KkL+4/jtbVPvslXxNtM68MmRWiR
	IsTLrcLc634IJ8iNJpL29/o6fvwjzB8fBx79zn/+J8ydLNuyb9hGDpFYpOrcTTRtf/+ekVY68Ru
	ir+MuZqyiG5OOEzp7lrcyMnYrkyD1pV7Yhnmt9vUlaOKQ96GZE9oCpOp3YA81Lf5+LdU6BZcNh6
	M0lwN0GccmrLzqrW9ac1vAJaRUOfdNokSbk+P6kcJCRlI//MeK9lumLw1INkb6y5WvGcghhGlFe
	COAO+BCnn7MIN/6CdtsRxdFAaKR89cZiM04FkQZfKg1itugDX0CXc8va4MMQr24zByubDgr4VaP
	5H7yR6ADkJRgrPIeDmc0dnHPOn1TnigmHuXkyhhShg2ZcWotPqR2/Xre
X-Received: by 2002:a05:600c:1389:b0:4bb:6519:477e with SMTP id 5b1f17b1804b1-4bb88813b35mr897381365e9.17.1796315134876;
        Thu, 03 Dec 2026 08:25:34 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe005f3e6sm87241495e9.7.2026.12.03.08.25.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 08:25:34 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	David Lin <CTLIN0@nuvoton.com>,
	Lars-Peter Clausen <lars@metafoo.de>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Peter Rosin <peda@lysator.liu.se>,
	=?UTF-8?q?Martin=20Povi=C5=A1er?= <povik+lin@cutebit.org>,
	linux-sound@vger.kernel.org,
	devicetree@vger.kernel.org,
	patches@opensource.cirrus.com,
	asahi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: Re: [PATCH 7/7] ASoC: nau8810: add MCLK support
Date: Thu,  3 Dec 2026 17:25:33 +0100
Message-ID: <20261203162533.2867249-1-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <sashiko-outbox-247848@kernel.org>
References: 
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

> Can switching from an MCLK-matched rate to a PLL-derived rate leave the
> PLL powered off during pmdown_time?

Yes. v2 handles PLL_EN as nau8822 does: the PLL is turned off and its
frequencies are cleared when the system clock is set to 0 at the end of
a stream, as in commit 390cdd61a947, and nau8810_set_pll() turns it on
after programming it.

> Should nau8810_set_pll() clear NAU8810_PLL_EN_SFT before updating the
> PLL registers and restore it afterward if it was enabled?

v2 turns the PLL off while the registers are written and on afterwards,
as nau8822 does since commit aeca8a329502.

Mehmet
