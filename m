Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798692548;
	b=pxpDUs4Ap2NSIZoaYr8Hf0JPH7z7EWUQVmDPc72RVb4K4BFsFeqz1brw553kMazJqJWS
	 Fhs3O9j90ES+2efmIgD/DS20j7T82O/5gTTGiTqByegXFPdgKcS7OE14wGB+lHxn4AwYF
	 xJdRTdumoIz+ckVcQA6vKLEWKKmhT3SffCf30cH/2f6074BnGUgQzlxQvaCesvz2dRkIR
	 s35NZSpPMpIB8bHkbsXLjMGqXCl+vBIOeZtuxwoG8YxIpdgTZH4bjCReNsP3nKBcby4v1
	 6x59OCKTXlsD46ZrYuEJ5qwgDvBzhKLpLENaO4smLuWkXCTpvIMXHeHawMhJ++/PnbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798692548;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PQUX2PKab5TDqNDKuTtl94Ia82/zfNqeJk7Pub8HoVw=;
	b=NVVerFqeTQaCOIDl2aBDmAFtODHu+faooM+qTX5PcfC0erBTVd5O2B6TRjNB1V/8qgDb
	 yeucvPOAaQdeMnsndPDkczZL4s3PT7K2OdLIArWzH+2aRuBxaSjkDnEFs0JQZ95UeAZGW
	 bzzmPZM6G9pazQTFy9oYjn9veeMhQPomjXwcNmGdVx3Qa5AkQw9dDMyNihT5kCC08643e
	 MBlxZ/m6fP/LQjuOCLJC0jaDfT+sLO10k2BshYeGm3fT6dVqAeGX4LhXe6OYKFDGfh1mZ
	 K7zN87d4w12rgYsH1a9Bdewzz0xbDTiAP/4c4n/fsHBBMWNUw0GsKmEiKkcguz7D3+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qey4aDHv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33A8F606A31F
	for <linux-sound@vger.kernel.org>; Thu, 31 Dec 2026 04:49:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qey4aDHv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AFFF91F000DA;
	Thu, 31 Dec 2026 04:49:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798692547;
	bh=PQUX2PKab5TDqNDKuTtl94Ia82/zfNqeJk7Pub8HoVw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Qey4aDHvrmHbjVJH0R8YSgvpTeDxskb1MYY2GOqOMgl1rLZTpqSp9Putkc4jppDhI
	 w4BiaBScPCEzLI2O+zf+DA4hCFyYSfjxmqST7bJX3WJpbSLXb/w6tz5wnxf4r2Nj8L
	 al1uXy04GnI7x28wJX5xITVG30AlDzhDdKyaxIMD5XMqBYoFZ9wFGHBrKNfG5u/loh
	 ew1tl8iyurpgQ822rLAsC1nfa46DGgKtMFQ/a62PW763rv4bvTSLUGEXfKmLmUvnsb
	 s9UJb/k/MfCckEz6hfW5ZjWUXEd+awOPniWLmAArT6sR8IuwR/eYxlxfBFPZn4qjDt
	 sa1y+3gaSETAQ==
Message-ID: <sashiko-outbox-293589@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ASoC: codecs: ES8326: Check es8325->jack again in
 detect handler
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ginger Li" <ginger.jzllee@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261231043713.741430-1-ginger.jzllee@gmail.com>
References: <20261231043713.741430-1-ginger.jzllee@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 31 Dec 2026 04:49:07 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ASoC: es8326: commit message has es8325 typo and misnames
  handler function
--

commit 0b9129960835f4806f4c424cfe152497cfadcec5
Author: Ginger Li <ginger.jzllee@gmail.com>

ASoC: codecs: ES8326: Check es8325->jack again in detect handler

This commit adds a NULL check for es8326->jack after acquiring es8326->lock
in es8326_jack_detect_handler() to avoid a NULL pointer dereference when
racing with es8326_disable_jack_detect().

> ASoC: codecs: ES8326: Check es8325->jack again in detect handler
>
> es8326_disable_jack_detect() cancels the jack detection work and then
> clears es8326->jack under the lock. The interrupt handler may queue the
> work again in between, but when es8326_disable_jack_detect() runs, it
> does not check the jack pointer again after it has taken the lock.

[Severity: Low]
The subject has a typo in the codec name ("es8325->jack" instead of
"es8326->jack"), and the first paragraph names es8326_disable_jack_detect()
where it means es8326_jack_detect_handler(), which is the work handler that
runs after taking the lock and is modified by this patch.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231043713.7414=
30-1-ginger.jzllee@gmail.com?part=3D1
