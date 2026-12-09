Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796823714;
	b=tHBBdcb/veEjavxjXajE6/BcfF5aWZjTztUyxr/cMJRj9v+JMdXROjBNpH+/8ZXQv2NF
	 zJCDPlMYsglzLqHkdZJD+9VNFN8BqHMYyscV09NSM7Hb9m+8rlAyv4RC+srQun8n7WjGS
	 mmw8og9nHkNh8+Y8LgE5T9f3S2vusddta/T2RrdUI7w/6dfrYVLNo8J2dNga/L0FuWIUS
	 6EXHavUsZQhjinCh3sfCcS9DeDNkwWCPrjc3Na1HRxyfphoobTJquGyLiXvBf1PpmMJ6f
	 Amk5kuI2P80GLv87RgS9SwXSxGdklEdxbmCIJDJaMYObI2C5+sxy6oXGr8tL9ou4qng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796823714;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=iqGZa/eZEXxWPykbQMdb2H+0mFkin37CARHBy3QInFU=;
	b=mxd638E/m1uw+UH+oYXsRZaijOUzsSsNFFG4ZRhk+ApH5DCosrsH9xXMPcML0wwE6enr
	 yegL/Nu9FpTuAKDFRwrcKmeWE7SDMHWG9XCzU9d3U5atmfn70b0jroT1w9rSLebEm1C8m
	 p9GEKfZnqNqsqNEtztyqiefy+7spg7pvnsDFkG8F10xTM5RbSwKbu2KBMbFA8ZrPu7l3K
	 WbDp54J9NAqyw50LxIJn2s3opnH5e/15k/V93ikI2+60zj9R+SaGfDVzCw+8CIVd0vH03
	 KGXK398G/fC/zd0XLQLEyl694Rma/hrTPwWe7OYAToBGRFTYP6DrjF2zTQ0adNKg1qA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UTPKM2sz;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2ABE606A336
	for <linux-sound@vger.kernel.org>; Wed,  9 Dec 2026 13:41:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2ABE606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UTPKM2sz
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1a2af4c8d00so1737337c88.0
        for <linux-sound@vger.kernel.org>; Wed, 09 Dec 2026 05:41:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796823713; x=1797428513; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=iqGZa/eZEXxWPykbQMdb2H+0mFkin37CARHBy3QInFU=;
        b=UTPKM2szLoO9DJ3zm0KYKXY23H5LWBeWP7EhzC7h9KmR639z8Wh5ma5ECN7UGVh52F
         IlCYhgKLCxcxo3/ZC6a7EQfm0DF7AGE573o9eT1RnAblTBfjl0DY7Z4SSD7PLaMtdDiq
         2C2Py5tBrtM3JZXv0+KuGGDzp5/S+NP4M/ynMkxP7YfAl6hRa3mQYdTf9oNK0cliYBFI
         4EwJg8jT4i400g4iREGyC55T/T/wodcW71ZJDvwV0i3d180HvbmwPEGUCrqQwXOeRU83
         bDuPqu3leYAS8lZJ/uTliMpoClJBHYGe/b6gfAu6h6BTO1nOqTz7kG8LcCb7XajLYWVB
         3n6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796823713; x=1797428513;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iqGZa/eZEXxWPykbQMdb2H+0mFkin37CARHBy3QInFU=;
        b=lGjzLA69DkgpeCl9I5sqA/ILeIzACPXJbJKnrR+Xgv1hgPPU4ZzH3FuYfmkRPDUUPm
         FMGCZv5zH7BhqVHCYCnLwg5qtl75v4/cRX23kTwepVYTgI3scRD5owPpC3vrfziOkWVu
         vwHfUrEVpL9RYs/Z8UShtNIWiA0Hn1x7TpHpG50WQFw8u9ImwN5RDKOQFsx0TFpwnQTS
         eN9eLmu2HmcmhWSgnk9SgmDljQb0AGAe5GDHAnw8PzbpsBlldv/qGrOkcwYt+u0dUdqK
         zM/De67vGn6l3Lze6YtThGRE2kqbbrZrOXlWs+XcFKGgVtf0qnEMn6JwB7YUZnK5Nd5X
         GYOg==
X-Forwarded-Encrypted: i=1; AL+hErHkr4HKTTa9oiAvljmMfHowUvXeoSH/v7Jt+oMJ84o/PtKa5utzWY7vq6nA7eUed4wcoVnB2KboFK5BBg==@vger.kernel.org
X-Gm-Message-State: APuU4Z/1x5Bb6h0dJznODmdRURhC/pdbRUFY+8gN2cCt6myOlRhrgsWG
	EHW9HWAIN6MCDnU5vQNb7gqL70MyTmJsHHQ6EXxNSNaJc6riaLP6f/de
X-Gm-Gg: AZFdTZe3uX/nn5AWvdq9j3LwEwbZ2Q6LQAhKL12OocjpBZD5gDlB7bCC/xZMH0Teqq+
	Dlr0AAvJ5cE0af3DS+yPL6eHEqv6sgLNW6Adii/VjXR0ZHWDRT+p5kPFRY5ZX36GhIhMhV+0upL
	HQPb9smhNDTc9lakx8f2pNRIQTNkDAMXdGDjIzQ7mKes1J0SOXkZR9LwO3Rr05bNPplXNBNPgv0
	when8uGUnVSHxMff5EGuIE7dZ8vLicNF/WuJHuySJrwkYVNbMzs3UsaStVoOmA5NYlQunqgvGn4
	F/0zl5oJXWbZv9W1VgOZhDrm9brocRlFf9okBrn9FeqFjG3ZuFh+O3UWysUT6mErV68OUwAVqkQ
	TyhXsrprKHeVgradXg5y2Ch6s/O5ye/DTgZYAEzhazozRtl0cRHzfbFGNc3gcokvEZi+cNtTcU/
	scaXj0ewLbmycD46ycZXyzJONG5JUk8rBc4esrf5ozlTfTGlvkXvoHkYOYzpyZBR53ps8uSuMv6
	SJjRMVjcUu6em3bRfb14/K/zdUTvlDFH/1Zzi1ewE/iYyhOmKrn2n9M2lo30my98C0UDf+5jZDL
	qNYeuplYRQa+etpHibLL45EnUOU4FPa6vxGmUou0rcK5yoS9Lcv+/OAGwQ/x/lPWps0TujCImfa
	py+biXcPNKnIuQPWeuPybf7i2c4kDhahjRA25i4+pmeqhqYDjs2o5n4X3vOGqSzSy1kcUIxZY/T
	pIxaQl2C0nXCzdMP3yRAMD3w==
X-Received: by 2002:a05:701a:c9cd:10b0:1b5:c3a5:3f5 with SMTP id a92af1059eb24-1b5fe809d5emr2115106c88.10.1796823712763;
        Wed, 09 Dec 2026 05:41:52 -0800 (PST)
Received: from localhost.localdomain ([2001:ee0:8204:a678:ac50:3303:1047:e03c])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe5a16ccsm9305775c88.2.2026.12.09.05.41.49
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 05:41:52 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Srinivas Kandagatla <srini@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Kees Cook <kees+treewide@kernel.org>,
	Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
	linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH v2 0/2] ASoC: codecs: Use devm_clk_get_enabled()
Date: Wed,  9 Dec 2026 20:41:41 +0700
Message-Id: <20261209134143.1296-1-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.37.1 (Apple Git-137.1)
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

Use devm_clk_get_enabled() to simplify clock management and
remove manual clock cleanup in these codec drivers.

Link v1:
https://lore.kernel.org/all/20261208111514.59108-1-phucduc.bui@gmail.com/

Changes since v1: 
 - Remove unused fields from the private data structure and 
   use local variables where appropriate.

Compile-tested only.

Best regards,
Phuc

bui duc phuc (2):
  ASoC: codecs: inno_rk3036: Use devm_clk_get_enabled()
  ASoC: codecs: msm8916-wcd-digital: Use devm_clk_get_enabled()

 sound/soc/codecs/inno_rk3036.c         | 61 +++++----------------
 sound/soc/codecs/msm8916-wcd-digital.c | 76 +++++---------------------
 2 files changed, 29 insertions(+), 108 deletions(-)

-- 
2.43.0

