Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796302062;
	b=hP23GkomntFhSGoqQ+wflroJobtD/oT9f9zEAPipdLUBK7pIHvDf1EHc+6a9ue3wEgsu
	 G2MBUSEXUr+pQHwskV++5tP3oY3cSxDH8HGep4+Z+g7B1TfhvFjUcu2BLyzHxWY+tqTh/
	 YQIQmVr1MtNFOrFaQ53CjMV0C5+5Zi3MW4pu6xmKERKw+TXl0YxiqVELB04p+COTmgCwP
	 EtuJYE8z9tK7r3ekjtAuQ5lFx78odABZTzQH6fMRvhKZfFRRAAvb7RZIOAdJGFd31MFZY
	 8F/pXlI3+hCETjw10UFvu6vkJ3l7Lf/vWZ/Ylyiw3XAklMSV/P2d2CHH1wlkkD3MVAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796302062;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yFhMSDSowMyLpc51o8lQd299L/NvqPa/UPUKDP1ywHc=;
	b=UBCVqF7f5Ykc3sOdWmSB5561WnuywQvGUXtfGDDgpL4QmohrBkUhlwsHnkgAdqok1Xvc
	 TOi85TJ87hQ9x1iapUDU3bYVCFpSpAz0jxJxBHwZRCzeHR1jTBTiSRM75/jUUXQlk3GWs
	 UzDz3UQZRbuSEslfR5qlEuGJ+dG6LumObKNrTCEXImm0CC9FfPvPboG7UPAS+DEAVl/Gq
	 3LOpW9NwDqFg1iAEHdbGD0ma1q4qMUrFmCZj+Kyscw/zE1smWeHGkDJwN32UDOYbHAXCW
	 vvpQ3+vQU6Fb8kour/qWvm5GGBi8Q2IoELpkroMC90rByFpPo1EpnOmUVHS/vzJsU8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iKDg7lqI;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7325B606A6AE
	for <linux-sound@vger.kernel.org>; Thu,  3 Dec 2026 12:47:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7325B606A6AE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iKDg7lqI
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4a2153c8525so113272295e9.3
        for <linux-sound@vger.kernel.org>; Thu, 03 Dec 2026 04:47:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796302061; x=1796906861; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yFhMSDSowMyLpc51o8lQd299L/NvqPa/UPUKDP1ywHc=;
        b=iKDg7lqIDpNaIYLuQED0dk3VBUuXOmEv6TOVX+fjXqjhu29j4Ou1vH4650uhgPPtMv
         x53I4BT9dazD05XyDZUiwSX3x0iwPk4VDHstCiIxEuXFERS9uoOjbjlL102+UrBwN+Rh
         M0gnj9LI1UB2kBYXel3pTJ+LEDPL6lcyols2Xf4pdc8V5207uYOdNfZp3zOk9kiTvAes
         CLiJ6GCPHG+5aJjhYIC2a11vT50AZCId7eFAWwvf8JqNCo31VV4zLFMpy/o/v0Y2jrlY
         XIsmdVSH3Ev2mqXUmMNwFVfv4/NVNrWRJTCvV3HuWvTdh0OQhovUzAozb9vxq1aR37vf
         pnKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796302061; x=1796906861;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yFhMSDSowMyLpc51o8lQd299L/NvqPa/UPUKDP1ywHc=;
        b=mFavSZmCedkm4/L077vlK2XZQ42DMw+POwCi7S75EWKKA30KrVkeB85GBuNsTwNtAl
         l0Pvqia/Zvi91yJM2MxFE9GQMqe8BcMTETQy65wz6jKjHizaietGLiEjSYSWCkaxiQhG
         gjcwQUn/jR9jqSzoV5XBGnhsUipZ2nqAsr0Uo6M+kCkONdpl9tHw52AyhBbdcKWm4GFr
         HXp5lcnS7KMm0vNNIYB/oxfBVDIgkXpfF95IUZhFq+9e9cMjjrIHmA8Wg2zmmD281/hO
         d+N2cjVbtQ6dPPmpDa+Ll/G9+DapPsETbOpZXbcJoGq3iGadN7SD+K9sBjNjuSjdYR0g
         TWxw==
X-Forwarded-Encrypted: i=1; AL+hErGptdTNypQUF9ush9AVGz5HkcIfYKFerH9tG0Iaz/ZIoQSbY+tzUmomRcLiBJr1L/eCvaSKmv91le608g==@vger.kernel.org
X-Gm-Message-State: APuU4Z/DnPujDt6Xp/++52wX0DP5N+r+lQ2osYMsbr6/6sy3KHfGHwQb
	Q3v96pM8ai3s/0wybA3H/WvqeK+EKW6Pf7OKXMDatQoRMgzG4CJdsAIq
X-Gm-Gg: AZFdTZcvDJ3jMqg7uAz2r73V4Or+gCzs5Rr7cHkCAkhKT3/O8uvdzSAGanpqX7n8XJ+
	p+S0prp6gH7m6lrytu+GCNMAVhP7CDjoWyYi7tUP05fM4GnNfDnblhssSBWKh0pBfWWFZapK+bV
	fM2ls6ZDRH8+IAn/LwLvchYBcLmcV5RfZfbZDqyCOEIB6tEwX5SNIFSfwlEEXQgjbiwP32iTxK5
	avHGlNv7J6T0Hl643Zhjo5zvbkrwZH+Auemv+ipkQqlO98djv5p5AykEHTWlPd7vom5noRPgJaN
	Zy5RMpcNWHUBZeqvQHJZqThgIyhX7NeYhjbA3RwatiflsH5DGRY1od9DnUZY+Y8fuGYm0HBj3UM
	9FJfBCybFBR4G4BhhCbqcUTTeCXTpa0mNN1wNWuTZ//DEvS6bT+oaBWBYRb7ze09XGHcsVcAirs
	tQKX5FcBN/uH7/23Zgd4r+XHnNNi+ISsCgxDaTJndzV5+Mt7lv5Hjy29BOfrYqduXotNrbGNgp3
	ZGldii9eAEIMILk9b9AWzNQGkKHmGClRDRC94GEDlB2tTaE+IGgzvJ1465U9UfL1CKNmYaKMuH3
	gLK7YSDzkXejxVGaK0P5YCwWmrbCJarku1w=
X-Received: by 2002:a05:600d:18:b0:4bb:b6a5:3747 with SMTP id 5b1f17b1804b1-4bbb6a53868mr329891195e9.18.1796302060852;
        Thu, 03 Dec 2026 04:47:40 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab658e2c8csm85126256f8f.2.2026.12.03.04.47.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 04:47:40 -0800 (PST)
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
Subject: [PATCH 5/7] ASoC: nau8810: Do not configure the PLL if freq_out is zero
Date: Thu,  3 Dec 2026 13:47:31 +0100
Message-ID: <20261203124733.2101884-6-mehmet.fide@gmail.com>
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

When a stream ends, the PLL or, with a later change, the system clock
may be set to zero. nau8810_set_pll() then fails with "Unsupported input
clock". Return early, as nau8822 does, but leave the PLL power to its
supply widget, which already powers the PLL down.

Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---
 sound/soc/codecs/nau8810.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/sound/soc/codecs/nau8810.c b/sound/soc/codecs/nau8810.c
index b5b18994ebaa..1a309d5c7454 100644
--- a/sound/soc/codecs/nau8810.c
+++ b/sound/soc/codecs/nau8810.c
@@ -561,6 +561,11 @@ static int nau8810_set_pll(struct snd_soc_dai *codec_dai, int pll_id,
 	struct nau8810_pll *pll_param = &nau8810->pll;
 	int ret, fs;
 
+	if (freq_out == 0) {
+		dev_dbg(nau8810->dev, "PLL disabled\n");
+		return 0;
+	}
+
 	fs = freq_out / 256;
 	ret = nau8810_calc_pll(freq_in, fs, pll_param);
 	if (ret < 0) {
-- 
2.56.0

