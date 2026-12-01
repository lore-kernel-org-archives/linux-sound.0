Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796164439;
	b=LS5WpHcErFY1d+Ux68ItCmV6lnU5UDpyrIDJzCY/Lqpimp35WBxCVEVk2Hx1fJur3tM+
	 p2P67IazgDXmiOZ1+yfrTn+ce75yqHU3yTo/2+s+u1LlLYGp0Ve3bdULeH5VFD3oUDNwC
	 cCevzcJAKpNVBKYV7kHd4t6iefkkKopC0vCPt0pSF9JbKpUwSokiQJvIQN4HrWu7ZwZJl
	 PbnUOYvxBJBjgwI4UsSPPEod0pwhpG4SVRP0JelY9bZCOG4XxHE08/0XZwgj4HAeWpiou
	 9vgoMsd84OTFNNhz8klC0qN3JPcCHFCeIsSd/F07s8d3mM/PxmOqjlrLQy1IzMr6pWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796164439;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=FqmEN0VZlMMf4QrdGrgfGYnIomg6lfH9KR9BopXN9sE=;
	b=WvZ3Jxh/vCqsG75g0Ka20rLxfeGT8/KxKjluMFwm8FaYbVl7NneC5apvbmj0P0IakpKH
	 Turgz7kqMUo9iqRcVYdyfkRTNcfot6/kzGHx4XaPyWuJT1CtkIToCfTylZ+DNW1FeqG/k
	 4r3rdn2EeN1tTIJsTDmx8YPvjf5ltEGY+elm+UzW/BiHvWRa4lIQEaHB2Kn/SzXjJ+9LO
	 e+35yFHXvo250vUoX3AKuS+fvKCobQs/OEkx1KBdQ9IN2AKXZVoY436+cQpjUBZtpkPVi
	 Huf5vcTQZYycIm6BOqjPS+sjI576/7bU9qNtCYoOatIAmYOKeg+PKQ43ZMhsn8xXEwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=telaak.dev;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CC3D606A322
	for <linux-sound@vger.kernel.org>; Tue,  1 Dec 2026 22:33:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CC3D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=telaak.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8b58d6f67a5so6177029b3a.2
        for <linux-sound@vger.kernel.org>; Tue, 01 Dec 2026 14:33:58 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796164438; x=1796769238;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=FqmEN0VZlMMf4QrdGrgfGYnIomg6lfH9KR9BopXN9sE=;
        b=zB7wuOIzjustBXKzI36Z2j6IBpdvKCqRRwIaSpw9eKTGi02xKTZFz8qLldgrB85RQm
         tdGgk2N+RPefWy8Ji+nuuzG4sAxHiFwfHQT03mYJqX9WeKGWX6Z/khSP9B4x9/RqHT1T
         sIyrSfeK1QRJIW7yPycoD87X6Wye3j+TxVHrzbGddjtDjCdbhIz/OKlU/Y/Xhoaq5hOK
         uInGCnTyK2yALzuzHKV8GCHgLMpeGtau0BANYubUH50HV9rBVNXczwb4siTFMV71w2Ix
         YrhPjLYu7HEzgAS6FG7eerK7936v9k0bfwBo+wbLTxhdDxEKqrONNB3VEOY7Aek0aGrk
         KEXA==
X-Forwarded-Encrypted: i=1; AL+hErEZSILUMujIs2ybXEDbddyiCF7B9UNYb7qMU4Nv7/2tvxWg/t/1lCi3SfHrZHeOWwsMgGf1ZHMi6XfnMw==@vger.kernel.org
X-Gm-Message-State: APuU4Z9pYKu+sSMFuCKcEWioe0WMEIc4njhZIC+UKmC3MxUu/AOHg59e
	5GMkUzlZ0ngUbyEQ2JS9TcagkS2b/qAeKnywzKXRc4lpTmcF5O/NlQsdqgrFDG9h
X-Gm-Gg: AZFdTZcSNgY2ntOqFelB9oqgGGrZOqCUwnT8c4lkg5bkkYK0a+op+ubS5wH7+yOmi+B
	Xa1K/cXEdLnbLgpmtKe4GfJEnxXVQuoCHU3RhkEtBMyhcc+PGYEsD9OL21uZo4lbLTynIl0vC48
	A3TyAnibNtrAlPtBvBldW0kgRcvzizULHFXZoRDCMjed4RhmMAZF8ujorbjEUxjDo3/4Nuz8P7l
	nAJjOfhMiKgJROa4Sc9mrO5VvgRHGGuAXQOnOEDgWRStVqAbh1KV3jCWMpASZ/+tHPfxHDJoDr1
	4BtwjxpOKQnB0lzSd0henR5ptKedkqbQKtD75vWwdQIse5HDi6PxwbMufREZr8EeV23txAOS7+o
	pHRE2Uwse4nvUlMnjHvk25yDUwxVuj1aQLKw2ArRbGp9+4kle17XW9F1PmannTDSrhvlgPuK51K
	5XHdFx03HF+vcYvnh4Tz3ZY8J9Iu+Q3zRbbHqefhSxN/JNRs6xYhRdoxIGEq685sL4vwwTWEyWI
	YArohJx5+RW3BvGpN4HcI4pTieFYgC3TP+DhJ4ttLwDcqUoCSFYyhPlYkJvwYarpUUSxQibJIIZ
	zDw8XMC6GreZnOM0/++9X1ypcLuXyYKSf44qLEZRdDxbfwhOQHl+RM0/7pKmssVwKfTYRlmmIG/
	uDUdlT/oa4ceUW3yHtuT+GyMyceh3qhnM64ZJIuzIemA=
X-Received: by 2002:a05:6a21:918f:b0:3e1:bb25:126b with SMTP id adf61e73a8af0-4014db580b0mr50232667637.36.1796164438053;
        Tue, 01 Dec 2026 14:33:58 -0800 (PST)
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com. [74.125.82.169])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87353b333sm20417241b3a.40.2026.12.01.14.33.57
        for <linux-sound@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 14:33:57 -0800 (PST)
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-386ab9ab619so18613290eec.1
        for <linux-sound@vger.kernel.org>; Tue, 01 Dec 2026 14:33:57 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEV7vReAjp+Qk+WbuhXaR90Io4PVWLHtDUXid5XUe8l12JtNDw7Kxqen2rnKgVVv/U7QcRs37u7mAJyvA==@vger.kernel.org
X-Received: by 2002:a05:7300:ce11:b0:385:4608:5679 with SMTP id
 5a478bee46e88-3857141ad51mr39594745eec.40.1796164436883; Tue, 01 Dec 2026
 14:33:56 -0800 (PST)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130-omap-mcbsp-tdm-slot-v3-0-f2ab4752fb03@telaak.dev>
 <20261130-omap-mcbsp-tdm-slot-v3-2-f2ab4752fb03@telaak.dev> <abcd4b07-d108-4c9f-ac63-42a5d2b4a544@bitmer.com>
In-Reply-To: <abcd4b07-d108-4c9f-ac63-42a5d2b4a544@bitmer.com>
From: Joseph Telaak <joseph@telaak.dev>
Date: Tue, 1 Dec 2026 17:33:45 -0500
X-Gmail-Original-Message-ID: <CAPY4CJ5X9eMj-BwVW52VQRkCY8-KgfVk+mKF03YHC2AHUdUEaw@mail.gmail.com>
X-Gm-Features: Aa3M54o5M8Vg1TovGF5dR42R-VsSMgQ6IUFQQ6JYjxk5ffmqloACNR1sob8wMI4
Message-ID: <CAPY4CJ5X9eMj-BwVW52VQRkCY8-KgfVk+mKF03YHC2AHUdUEaw@mail.gmail.com>
Subject: Re: [PATCH v3 2/2] ASoC: ti: omap-mcbsp: Implement set_tdm_slot
To: Jarkko Nikula <jarkko.nikula@bitmer.com>
Cc: Sen Wang <sen@ti.com>, Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, linux-sound@vger.kernel.org, 
	linux-omap@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Jarkko,

On 12/1/26, Jarkko Nikula wrote:
> I think more cleaner would be to store clk_id in
> omap_mcbsp_dai_set_dai_sysclk() as omap1 is already validated there and
> no need to check these register bits here.

OK, in v4 I will store clk_id and check the fclk rate only for
OMAP_MCBSP_SYSCLK_CLKS_FCLK, which drops the OMAP1 test too.

> Is CLKXM | CLKRM test needed? Those should be set when the mcbsp->fmt
> has SND_SOC_DAIFMT_BP_FP?

set_dai_fmt() sets them, but set_dai_sysclk() with
OMAP_MCBSP_SYSCLK_CLKX_EXT or OMAP_MCBSP_SYSCLK_CLKR_EXT clears CLKXM or
CLKRM again to take the reference clock in on that pin. That direction's
bit clock is then the pin's clock rather than the divided SRG output, so
the slots can't size its frame. With clk_id stored, v4 will check for
those two IDs instead of the bits.

Thanks,
Joseph
