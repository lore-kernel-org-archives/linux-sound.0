Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796909001;
	b=iRBoU18JQc4iEhWvOK7nRjuxieF7H5U8c3B5Q0QeASbIKVg5ksFDvFsWTb2Tbr87qTIP
	 o4Nv5wLDFjlyk4lEpKLiR188ccisXg1hQfMuM/YmKUzoJBR4wn+1N9xxrZGjRDpZsv+XH
	 mdMaksivIzttdgYK+nQYX+znWq55cqMEsIGi8NYo2wwzetSIghyaJ5FJCNaCEUjhAMjWS
	 eZ5LY69jwYWgDZs1AWd7wsYFMK2d5suj0s+MnNp+ITSiQsMYszyALQX2NJ5hGTgi2K/vu
	 ODTxO/ciRw7HvGNz0s2I/jv5sd04dekSUDePg9JvW6VFYsV6nfvLI6fwo+yqlUBUamA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796909001;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dTbaVC3a1tOkX6gF4LLpfoWRh2M2lhiybwBJuAE8zO0=;
	b=LYGIKz1UknvcS1rVHAEYNi1QIPZ1r5N61u0hJ/lPLq2V7F9cJabGpphNFGujWGJ+XYpr
	 hpgYWnGERg2RJTF8Av/E+HqxAKtk+6Lz5FhU12dY56Pn/Q16+VbqGD3wMsbwlEilUoquG
	 rOGn6AGxLF+VdSm9gcjnes4CuLn2u7Yb1DqE/leP8Rj6jESNuyNXT7MxAOEnrgF8wnbHJ
	 inD6syqeDGA33IPnT267wwGVLcHjzSAgU6THI96+0b2Dnxh2vs0hjBmyyy5M3TV0jtNQM
	 Kl3a8KI6nZ9+3a5KQdCTALhqtXJPnTYypG5gaD3rtPuT26b12rw3tU+GFuYFBp7LKmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xniq8Jh+;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5EBC606A329
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 13:23:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5EBC606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xniq8Jh+
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bc20334795so5755835e9.3
        for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 05:23:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796908999; x=1797513799; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dTbaVC3a1tOkX6gF4LLpfoWRh2M2lhiybwBJuAE8zO0=;
        b=xniq8Jh+kn3iAjcM+afGBrdILMPk/4lEHiJJklJX6IVRE6ZKgZIVvRP/lmej8CY9BK
         4eSicKnvy5xrlsjSxCHjUX09zP/BbhbLZiLMx956PDLLW8gXqN0uaxs6keJaIwWlxuVm
         AIobcc73uEte7DbqlJz4IcpZTHeFwHE5tg8QWxJOehQ8rEkoQZzYP2n9rFWykubHlWbR
         +vv4EqWYiXubOHdDfR2L3L+IKDOK/5ZGbztpojDvZswsYJ1oTPUuhypGrqeRb+9GWDRk
         vkZxFRzYXKRIkC36X4qJLfz45Bl9CXe0d/p/tq0INmLZhcOeGR6e5i6lZ/iV9DQMwVG3
         woLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796908999; x=1797513799;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dTbaVC3a1tOkX6gF4LLpfoWRh2M2lhiybwBJuAE8zO0=;
        b=FMFOXjzxUDhcy1Z+EdgtZwYAw5f8Xi+ehcE7y3L45YJENotgXpUe/aWdGpYdCSw/py
         /JZF+RWmPOIs6U/cMyNnG2bM/JrakZdSmvkk2cLg2Cf5/SoClwXTOdPt580cIByImLLG
         wbIbIJQUBbpdmWrdfH574PNow5nWbgHeM6pLzzYqDacYC/LMSasweSc35wGxuSMNw6L8
         bu/hX8rrvC9wMDGhZU9FaRDqDJoKbQYbfu3UhWBw14PoVvmcaJSmLX4ANm5aMzF6/2jl
         zl6ZYHnlYzrzRvYe1qqIWSzTtOEcq6YzASqY+lj7s0i22SVGEFGdYSoOEoURJTm1enFo
         Kjwg==
X-Forwarded-Encrypted: i=1; AL+hErH02keejiXr+g/tdSza+C2hedK0VLNioVuPfsweSbGg1cE/TXr6h07bgvg29KCB0juuYLNIiDxTWDlhIQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z8/r7WxkfItkB8ri12EP5ShSq/6s8jbXLkwvxoKbMkIOGvsH+1X
	XXBaMLkjlNNISIUJDbWLSYepRG0CVNMaXfa1awlejb9dRMXS/WXBvFCb
X-Gm-Gg: AZFdTZfYMRy8qbdm5oyjCdEn/Gxl6+ArUwpyjqHUgWcbLV2hlPT7pzGCGu5WnqRumVE
	FXKtBrfK+TaalHlBdv/5cKbzgEPn7i9A7R9dN8SP+XVqsVpgzz0o3BjQl0TDLX85L8kYl4YH22p
	dihyk3djyKNiTVtM66NbIAONRQiUg7Xq3FnHVXwvtxvKNZiWpRUCwwbbR+X91abM0kDwFUqa+1/
	TO+enaRPHBTgls7ip6eQWtbkw0egrZK01i52JzVQt0J/2Ht/LvOaLvO8GVpnumhOXWyd5LQ3gcg
	N8H8SZdTr/XNMmof6CrFIbqkkipa7sw3Duo7+sHL6lA4vYDiOFLNEhEDpfGWD1etkpoZXe1IKye
	E3fKhQTosYIRn9kegDViH0XaC0bYTUWAr9SoUWnZFdmIQX30g+G63kVg7anxX4EmbzJ0JYmGMhp
	CmDf6VVmJGH5r4N/6/Ms2FvzGK/BmkMsGQHTqmwJujY3q9xS1husB/XHz00oEXlgvBm6IgG94p7
	DFSYw1lJKt49b2z34DhuQg3jLcVOFtRtNJ6WqNsgaLf19L3//T8OX1jOh/ODy0QyMHGYsfU3v1a
	YEsjqEBlxtX2g1Oj5iV0jCi8qC/rVwYiNrPL
X-Received: by 2002:a05:600c:8285:b0:4a1:e672:5721 with SMTP id 5b1f17b1804b1-4bc0ed2277cmr116843505e9.13.1796908998992;
        Thu, 10 Dec 2026 05:23:18 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4551bbsm58157695e9.2.2026.12.10.05.23.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:23:18 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: [PATCH 0/3] ASoC: nau8810: PLL fixes on top of the MCLK series
Date: Thu, 10 Dec 2026 14:23:14 +0100
Message-ID: <20261210132317.3605139-1-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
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

From: Mehmet Fide <mehmet.fide@screeningeagle.com>

I did not send v2 of the MCLK series in time, so v1 is now in for-7.5
[1]. These patches bring the v2 changes on top of it. The PLL is now
turned on when it is programmed and off when the system clock goes to
zero, as in nau8822. This fixes the MCLK-to-PLL switch that Sashiko
found in 7/7 [2]. The binding example gets the usual property order.

Tested on an AM62 board with the same code on 6.12: MCLK to PLL and PLL
to MCLK within pmdown_time, same-rate streams, playback and capture.

[1] https://lore.kernel.org/linux-sound/179685795975.65207.16241233831612629975.b4-ty@b4/
[2] https://lore.kernel.org/linux-sound/sashiko-outbox-247848@kernel.org/

Mehmet Fide (3):
  ASoC: nau8810: Turn the PLL on when it is programmed
  ASoC: nau8810: Turn the PLL off when freq_out is zero
  ASoC: dt-bindings: nau8810: List compatible and reg first in the
    example

 .../devicetree/bindings/sound/nuvoton,nau8810.yaml          | 2 +-
 sound/soc/codecs/nau8810.c                                  | 6 ++++++
 sound/soc/codecs/nau8810.h                                  | 1 +
 3 files changed, 8 insertions(+), 1 deletion(-)


base-commit: d0bf481efb6c67452f89f0cf9db9f2c011aa269d
-- 
2.56.0

