Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796118287;
	b=APcDpvQRQ4gbLw9NjkkFMREZLxzGK4JiZG6h2yZx0YiSrpm5So75USD+n4hdJHmgxEfo
	 aVIEksPGhq0gS8rtMSYN45VcWuSyhflypWeVpm5bpS3scBMG2faPJCybiQZdPSiq7qsg9
	 c8wyVJGCekwYUKBanwK739ubcglxISiORfTg352CsjR/+NHDsxrRIN9PH+Ny+ZHhIhUbY
	 TaCCg9hh7jB0FoZ1UCseROew8r5riHUH8iIEN4rT5V6cSnsHGcnF9vB8MBKkV3PthvrNG
	 bXA/adBPtt1f8ACXs4N3wP46/QOGuBSxAludos5o3XtUPWvdfNF+NhcOJcQJzlJfYCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796118287;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Npj/TiHdhvzXZfVq3hj3LCEHtfqlSTy6EaSA1NfyM/k=;
	b=2GUH5yf+AByw1Y50MBRYTKRsj3S1oiSVf9LVKRjoWmUroP/oFJtdpyDjGTv6uLQCfpRY
	 okRsyqj7b9Tsotx8D65saPX2HMmdlbB97QSYx8Sz466ypYVMp0XpjgfhIQEmNBTQFA3xI
	 afP0i4rJO1/4IpTD519roYOxn+bZAuMZ7DtriODGCZjGKpbyYeBLXO0GtP1vqDDo/ViNx
	 UiPk5QMrBYZQCu6QAlDmik0U/BB5x8ClYuNFVsFFEkHGkw1gHMLf67Eq7VE46FKLy9NBt
	 dXiE/3mnEt9cL+WHqppZxlu5NT1BMNPftWcpkrzx3h7kiiVccnUSQPASDG5Uy12+lSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BWfN5gSm;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93F87606A325
	for <linux-sound@vger.kernel.org>; Tue,  1 Dec 2026 09:44:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93F87606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BWfN5gSm
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-cd62c570b5dso7676983a12.2
        for <linux-sound@vger.kernel.org>; Tue, 01 Dec 2026 01:44:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796118287; x=1796723087; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Npj/TiHdhvzXZfVq3hj3LCEHtfqlSTy6EaSA1NfyM/k=;
        b=BWfN5gSmZ55/dPveRYBon9cMs6ObB0T82qT2kFHN6y1trluTb8E7UgTF1wE0vET7JC
         1iF++ttY28ldeSqnnSNKz8E71h+Hzr4YP8MmInO1a6WUGpDcfq3Zc+hp/1moU7xRrcje
         pL2M4MwlEozpCcdW883G1kqMRopR94I3jRzNusUy/CCjOeeLJMQwlN1dOpNNrWhPAzFd
         UeBr3fMD+QiZx51mt1UANsPW3PWMs614KOXShxDp7jy6uh7uw+7elPks0CeCey974F2N
         ndSAHt39NUv+TKZQBgOpXPGezHiX98+mO2mYg9rw7fa2e2aogvjboI6ANHPEFUD0Oco5
         Xfrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796118287; x=1796723087;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Npj/TiHdhvzXZfVq3hj3LCEHtfqlSTy6EaSA1NfyM/k=;
        b=CsQrhFVEBKQeJSycaNP80O8fQebg9mDJ0L3W4yYTYlHxcMF694l4RRagy3Gi7rN7pa
         2JONvrY2u2zWip0UHvKAJalRKyD+IWiFkkzjNbd33+J6NZ3NaSuMSfE4RdLlXMTUZIgb
         lVsdX/rJkU3qD1x4752XywjTPHrXvDO5t/tNLMCQcTIwUqxR24MRvkBzHtkwGGrQ4co7
         Omd3WdL4E8fPj/zXO6Wb7GyecNSpf4Q7lFM57pP2FoO2JZceWjJI/hjc1EOz4jzDkfyf
         jWyqrMFd/u2GUxs5xXkIaLP/TP04zQi0a8mMUXRrjlUA2j03QVLad6ZjCyEJDvszyWjY
         qHpw==
X-Forwarded-Encrypted: i=1; AL+hErF8Npc2LBQyU07EHxeu0Eh+JZtksx4a9VLWSWrWZyXtWP1k7UipAGPIpoRMlk2yXrov/mbZ/MdSUiJvcA==@vger.kernel.org
X-Gm-Message-State: APuU4Z8hKvuEZknx2//y0YDAslQV6IEgemMeGiqycjfrsUWBp1Kj9q/L
	4oYVIgbQ+tS0sUSR5bbZLAxIA70fZNrrlEDaXGvahWLZA/6lCWALmaNXIoI44A==
X-Gm-Gg: AZFdTZerCETAw8GSX6Rzh59ADRa9XomJWx9iE0FYp+SU1zKEGeztUIXMhbQ1lIH4w0K
	ENFIuK97jFUJAVXjhO1rg/sTRPj78ficBIHZnv39L7MIdgVyEwBaa8twH3hXJwebdYkq2Ql/y+j
	v5++hZSSglldjscTrKm2BMw4MpB1MrlMraahhaacN5R/r0i4mzcCaC2MYrTPjadKCm5rNdwMz0f
	0u8iTzErnbC19YY+PHFiu1VmZbpGQCEghaj9c7gjy06HCFJHo56BLhHWGTRc/fcCBpVmHzM2F/e
	RHqAPnuiCDfmJ/OsejEpfTtz7wtDYkHwC+/egKFik/MeaCXILexK/Lsc7yHLZNi8lirg/rGQMZ9
	DbSFpLjo7wjzS1/jEVFEbcIkC0K+Bn1QExucsubjW+CDrslbP9dHURlxs2D6sCre20VCyk7J61N
	5M1ep6Ng8Fd/zq2YeEVfi/jd5LeOzhpVmXIud1yIFnkTEK6VVTrIL1IB5FBmFpV0Sy/HRe4YYPa
	H0uIWeVh/Y7w9bohYBiJj1GWjwq0ZxxCR7g+FET6u98LMhDTBk3FJVEBneT/pH/YjSJW2dTNv6D
	snCZ1GxpLpxCUzcqOBlTWuVS2+OfVfeRJCCR72N4mmnAB5EQ1/VSKvY4ukIXb+6o2HmYdYfi7lt
	wNo9djoYH1k/ch5DKJ59p9lx+q+Onmd5DKiTB004CC6ra
X-Received: by 2002:a17:90b:248e:b0:3b5:29e:11a8 with SMTP id 98e67ed59e1d1-3b5029e13e8mr15770222a91.8.1796118286619;
        Tue, 01 Dec 2026 01:44:46 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b4afeaaa84sm41309113a91.10.2026.12.01.01.44.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:44:46 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Olivier Moysan <olivier.moysan@foss.st.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	linux-sound@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH v2 0/2] ASoC: stm32: spdifrx: Fix resource handling and startup
Date: Tue,  1 Dec 2026 16:43:41 +0700
Message-ID: <20261201094343.26675-1-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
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

From: bui duc phuc <phucduc.bui@gmail.com>

Hi all, 

This series improves resource management and error handling in the
STM32 SPDIFRX driver.
It also ensures the clock is enabled before setting the substream
pointer.

Compile-tested only.

Link v1 : 
https://lore.kernel.org/all/20261127092345.12383-1-phucduc.bui@gmail.com/
Changes in v2: 
 - Drop "ASoC: stm32: spdifrx: Fix refcount on sync failure" from 
   the series.
 - Add Olivier's Reviewed-by tag.

Best regards,
Phuc

bui duc phuc (2):
  ASoC: stm32: spdifrx: Use devm helpers and drop remove callback
  ASoC: stm32: spdifrx: Enable clock before setting substream

 sound/soc/stm/stm32_spdifrx.c | 79 ++++++++++-------------------------
 1 file changed, 23 insertions(+), 56 deletions(-)

-- 
2.43.0

