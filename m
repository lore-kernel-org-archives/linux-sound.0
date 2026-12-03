Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796302062;
	b=4OiFSuhYe2LZmVKvA0qIWy7/+uP4GjaUPf1Jgxme+u6qq22sCpApM3Dg92YyUR5PA/T7
	 dwHw+Thl5Wk9VCByjSrOqa0G7dTiwuHeAyEMJgf6IzbXacy7yLpQYJiXiifmRRw6Ii0FJ
	 qZq7woXMbR5NLSsSeD3m2cWSqNNHhHs/aUwgijK7s9Vj+IfYz5GZ5pKwlJJ0W7pt2sAbr
	 pHHiYjD4g+njHorDGMUARpNxmr5AU3GT+cTJ2HUXdBWUNB3ccK+syNKMW2NRiQQ9iYLYk
	 7sCl1WVaxFqe+I2f+RWxinzeJTq+W60OChCTgcDu5MpRdFnKfycWW1nYWYQbKhXxmjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796302062;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=55eFSkncGFA1NcuGD6JtVCubCE1q4ALGAUlQDT4wuck=;
	b=Eh+HvHuCFttfQKXDKeXpKBQUxK5gheEof+M1LTt8HV3azDFECa528MYUa8P86PRzF3I5
	 GZVHJDNqKttYax0c4QjcMHdzh3f/2AetBa5ahrD3RJep92x4TBISpX3BPaWM4jPZfVBFD
	 bbGpZ4xQxhuABwjYJxnJwUHjAeOCPJcPBqd8B0DybWT5cUuuepEmou2naDbzO8C3D0sSi
	 hkjbsuuaZfCOtxMLhqhuxMyuvH8/LxaoTJpIBr9m3GS+wwVsaM+GttU57i+afmyogFac2
	 l0uNb9wz7q7MEEfYEjPt8/1ZbVNUdx0jZMxILlOc3w6w3WbHg8SsE2GEUvhcD92ITnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZzJ5q+5N;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A021606A33D
	for <linux-sound@vger.kernel.org>; Thu,  3 Dec 2026 12:47:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A021606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZzJ5q+5N
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4c84abcb549so3139198f8f.1
        for <linux-sound@vger.kernel.org>; Thu, 03 Dec 2026 04:47:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796302060; x=1796906860; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=55eFSkncGFA1NcuGD6JtVCubCE1q4ALGAUlQDT4wuck=;
        b=ZzJ5q+5NXABwH/xRFmVKfpY0uT3jarRZIabjanWLvvzM0M2+plLyQ2E1UXybYqdeNt
         airMyqLWynaSN6pUp8ilXbCQL+guHjuSX5uZFpWuaqUGBVDjs6qKl1hzKwqmLiqB9BAa
         YUIMTISifZ9g7DAO/B+yXlayCyzwpMBo/lYNBsIIf1I0Jqe8PZgsfgFQ+MucZe5gW9Lk
         gmksdDD4vuzEnH+GCOnSn9X8vJtzchNstW+PZaAuFQjrAZvjV1Zep0ZsNm9I8SwyYRS8
         J3erv04BA918iZGi3dg5HpfCsgqfOongdNOYHovLtAnlgh0kZq7XgeEJmHcIwZ8axXt4
         DK6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796302060; x=1796906860;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=55eFSkncGFA1NcuGD6JtVCubCE1q4ALGAUlQDT4wuck=;
        b=lzL74AgySPEbfmGrmPIfvLsxB4k2Q5H9+dNDPHdTQ4UmBLh2PQTop7000SrgZcMzxW
         CYJ5VIOryUokoe1C9n9CPzMq5rm1T6riOGBTAPyWXg9qWEqXgZBIpmmP50YlDeACto7z
         w6xxA7D7IzT9gOFuSgr9rMxvVIr2uWhCJOetcWYV7zNEoVr3yqceeUNZtYV1KuEYdwKC
         LFfnnaGhm570NHY2qiZ+inRu1ykgeQmVMtH+bnxyGyLFWIitm4U1fV6xmsZX9Q/Ngl98
         ZMDDoxQuiUZz+YxT4wu14l4lnmFfO/LyAYy4duP/iF6aXmn/uewthYWAONxmCidhZX5Y
         0BuQ==
X-Forwarded-Encrypted: i=1; AL+hErHa6JyHPCLWP3cfIwzk2TYYj6ja5MNRmYlWs6YS5a2LitXYZi8HlBGdZJF9vSRksohcqMOtiSBYE4jF7A==@vger.kernel.org
X-Gm-Message-State: APuU4Z9llqE0ypFhL8cK2n3S5EuubTW5fOMTIoQQImRQ+/4Q2Foyhnqm
	v79hkCZzp7umCqqi6+yuOp3cVPzgmPpX+5BJTfd+aW87smw5naDpmg3u
X-Gm-Gg: AZFdTZe6nTvaNNiFzT0AFJmetukwX3MzFPTYeyrBcV8JhFHELn9OILhfJOAot0owYVb
	KcUgunfaer/kePRjx7WxIfbImCCDZTRDrJtNdjXHX0ctzHTKt8DmvstlQsTf0/GOBo8VDvyKJrm
	apFvvy5nCf98Hukv8XPOtof1rthe+U8KO8c8VARdwJ4tQOXYY8TmMNu5fyn45jPe2nAH5DC2rZC
	kLHCJ9PZ5jWckz3UawJSnt/MOpTv1jmkVL5la4H3C0rOWph6BHvtUKJkdBvObIh3MdKY7xC79r8
	fQvCViG1HL/19POjiX3rtJ8/0B8ldUmbZh2pWL+VRwbsNjFERJMF1Y4KkUy4nZX8VtPJm8mssZI
	T4bm3WpCeRvyiAfrv3gDrRib/JDjRYFPMIzHBwYmvK0sr3kWkDJuuei9VvUsLGy610ikYEsKAlG
	ndD5XG/rxJpSClyayx25HLe7KpfbSqtYAtB6djwZ1UDui5rgpqw+oBhpv4AVaUUoa2OcBuFNQ5T
	bvHH4/Kwt/8IZ0/mHrpPeAzAKHwtTsd667AtqjddQj/oeATLRY+CFBLWl5WVGuQyvDc+OPg3FEH
	zuq+5VaF0Upu+ipqF11u3YpcgW07BkISW3U=
X-Received: by 2002:a5d:5d85:0:b0:4aa:e105:381a with SMTP id ffacd0b85a97d-4abb58ec01dmr85959254f8f.51.1796302059812;
        Thu, 03 Dec 2026 04:47:39 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab658e2c8csm85126256f8f.2.2026.12.03.04.47.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 04:47:39 -0800 (PST)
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
Subject: [PATCH 4/7] ASoC: nau8810: Lower debug print priority
Date: Thu,  3 Dec 2026 13:47:30 +0100
Message-ID: <20261203124733.2101884-5-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261203124733.2101884-1-mehmet.fide@gmail.com>
References: <20261203124733.2101884-1-mehmet.fide@gmail.com>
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

The PLL parameters are of no interest to the general user. The message
is for debugging, print it with dev_dbg().

Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---
 sound/soc/codecs/nau8810.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/sound/soc/codecs/nau8810.c b/sound/soc/codecs/nau8810.c
index de268eb68e53..b5b18994ebaa 100644
--- a/sound/soc/codecs/nau8810.c
+++ b/sound/soc/codecs/nau8810.c
@@ -567,7 +567,7 @@ static int nau8810_set_pll(struct snd_soc_dai *codec_dai, int pll_id,
 		dev_err(nau8810->dev, "Unsupported input clock %d\n", freq_in);
 		return ret;
 	}
-	dev_info(nau8810->dev, "pll_int=%x pll_frac=%x mclk_scaler=%x pre_factor=%x\n",
+	dev_dbg(nau8810->dev, "pll_int=%x pll_frac=%x mclk_scaler=%x pre_factor=%x\n",
 		pll_param->pll_int, pll_param->pll_frac, pll_param->mclk_scaler,
 		pll_param->pre_factor);
 
-- 
2.56.0

