Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798624439;
	b=BujL0m9QWlwPp0eCSwoOR5EDllUolXIw3uTLSkHq4YIX95ClysRl6Yh90vGeTKfE7Z8y
	 ns/oWV9itzSn7QeSMvK3rykE1gH8nJ1SluD3yRkwntbSNMGm8gXsBtJ/CXIJSmvVxAPH5
	 cxva/zpEJ8Emkxe/1pvquECLHqPZBlz/I9PsY/NVzhjB+9AJFOI8vjFPcX+gfXeTOD9q8
	 Tm6metv7hGB3GTOREnNqGvb+8Pt6QayBcmQQd/UN2P0resxmlfzwTbDTI/jeuhdUz6r6S
	 EC6PXHdNfPT4Jv7ZUg18EB9t8nRg/blMESVr5kE6ICCf56XOPccDd47orO9feibi4sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798624439;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UFI2FCNz3/OUUYdNi78KpI03W5/ZsojwTumlWb4jMac=;
	b=SZ0jo9qxF1SHZx6spcN8O47zNxoQGeHSgDNacJpI151vZq8uqETu50tfUiVpVsikrBYy
	 qkfmX1I1qECLKVyPHOX3UZ5w8LxTXlN1PnknboHouRX100TYvY39K9oXqPF9YoJ4A6D2L
	 7lIxpU6dI6PcdNjIKK06cwOTHphpKSqIDPvM88g1jROUodmkAzE4VFSggzMUT3iq5/vST
	 RND3KmLSTWpvdf9AHPzNk1IxpZCpVpaAquoR8V75IKFAsYOHlZZhOiIZKgNS2SZnan5gD
	 L4JyIpHRUnhaTV26v4VHzcJkbnHbvpZb/pzjAoXeyIBqmVEx4lf5JodhSBSVHLhaeOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uzHeSR9L;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF3D9606A335
	for <linux-sound@vger.kernel.org>; Wed, 30 Dec 2026 09:53:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF3D9606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uzHeSR9L
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8f23e273f34so3156508b3a.1
        for <linux-sound@vger.kernel.org>; Wed, 30 Dec 2026 01:53:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798624438; x=1799229238; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UFI2FCNz3/OUUYdNi78KpI03W5/ZsojwTumlWb4jMac=;
        b=uzHeSR9LQpMiJPzgVXWESAX8DRHKnZYPEB8m/szAkKXmP1V2JLEFebRZfxZbb0ZaQf
         O7gF+FdqiFCGiDCiyNvT0XIjDIozVOqJJKTaUO26xOYjXizuIa+2kW1uBxEhYVyXwoTn
         z2uV7I1mSd2+dzj7qH+hyBTkJEns0mwEXtWobe1sLWRXWyl1OeM/j+lzi4ZnjheHlJXZ
         Jb9LsdpPpLz7g8RtsTIxRIPTk5bo3V6UkdF5ZQLvu8mVFb+ijGsNuraSN7/JP3xjKXyq
         GrTffDAUVOQVrz1FV1vMZ0OPPszMNZzqyGhrcati4pkVZTaPy3vWekCQ2HSTCyzZMw/Y
         Lb/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798624438; x=1799229238;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UFI2FCNz3/OUUYdNi78KpI03W5/ZsojwTumlWb4jMac=;
        b=z+c+TbohOkbbZEDwGkCXzKgllMzztizziV3w3JgZyKn5lddSHnW44dSdbo0nZISIQI
         K5EOWoNHmkR0M5YmgK7kORkJ2Na5Pzwbe+dSQs05Fpcvqi9AFj6AlgHlxe+aZ9VA9lXu
         n5a8h83jFQSLzOdNWuqAQb7nraCwp0Td9O27/cisDgK1lw8kq7eaZhkRjTf54r3OnRTp
         Fw8cCkwDU+BwJtt0AWJuU0gJODPEc5vg3JccSNzkuI5x48sCU9ivk9N499l7yj3inoRz
         uTtSSZsxe+394zQzz9Wp8nTNxGac1V4IVLu5OHzmFwgFUaewNGdLossDTQYBr2L6c4q7
         BL9g==
X-Forwarded-Encrypted: i=1; AL+hErFCxs8SjbNM0RKJ5rEeHhPr8dKpbotd0vUW+pL6B6U93TWmCIAX1goOup358YxF9SA58c84kqHE+GNajw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGI2wy7d0OseZgZXVAN5DwwwQE6iGyjq7pXsd0A20p3uaIfPvHj
	rorMxIfpOlnUM8a3FSKYHL83ugqVjpRPRSawzKLBWM93ltlUP2n9YFn1
X-Gm-Gg: AZFdTZfgEao942O7nFn7Dc94DfETagJ7Db73273HsNHp1kchTepIQiN6tXUZJmGrs5D
	zill6f7a8EEOg1EmhspgiNXzxDtYNzi2beSwS/q1tVnMbdTDeYQBNxmq2INRA0KRAUo1WceM4nQ
	7mdFHWWBby7nF2nghxM4vJ5pLpvaf7dgwL8qZUjfNkIHV7BZ7PUjUSaJF/aRkVXNgKrt4ueC5aI
	vgMiEV2i5c4ZfO56Usn4X6KV9wzii58pVmyQsISOaEjz8HNz/ZVNUYMIJuT+Mkiw8qbVRAQDiP7
	NLA4K/R/+mP4zpWj7VPAdKEFQgtt9xv5Z6m0ehVGTKYkUtNqGEFIsFtgVKD8w/LxthVrwfZ+P9g
	KsU6MpXcAttKRNAUWHZgOoyYfkZayvq7QkdAs70nvpHxigi+cm3KPkh6j6g+sI4EwPAZfO2k87C
	vCR54EW6bdqpzauSVeVASJ6psP/VLAgsJaaBoaZNlFDNjjrkltNNd8U9lnGfTepFuDU28YaC4BM
	+p/qkHcpZdPdSg9tatZyFpFy3uN6cD+etQd3z1M54s1Ydo+wcXSGPjb135b/1Y4oNNolb67/4h7
	1TDg1PCt5HIOUi9JQLpdCgsd3jvkR0tRZ9aD/oz0M7HJzu3vViResJ3nQnCqNEHza08IUicyoFy
	dVPvI4SnrI1kqpJokgpxXICl8JXUaf1mn+sgT7/AJHQJUq5/QDvA+HS2z/jMclLrw+q2dO87Oqv
	H4ufwRe3xhocc=
X-Received: by 2002:a05:6a00:181b:b0:8f2:50bc:d27c with SMTP id d2e1a72fcca58-8f274daf8e5mr20904612b3a.54.1798624437638;
        Wed, 30 Dec 2026 01:53:57 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623b276sm24167047b3a.20.2026.12.30.01.53.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 01:53:57 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Nicolas Frattaroli <nicolas.frattaroli@collabora.com>,
	Heiko Stuebner <heiko@sntech.de>,
	Hsieh Hung-En <hungen3108@gmail.com>,
	Bob Hui <bg9oxa@163.com>,
	Binbin Zhou <zhoubinbin@loongson.cn>,
	Chancel Liu <chancel.liu@nxp.com>,
	Kees Cook <kees+treewide@kernel.org>,
	Romain Perier <romain.perier@collabora.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Cristian Ciocaltea <cristian.ciocaltea@collabora.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	Shawn Lin <shawn.lin@rock-chips.com>,
	John Keeping <john@keeping.me.uk>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-sound@vger.kernel.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH 2/2] ASoC: codecs: es8328: Allow arbitrary SYSCLK in consumer mode
Date: Wed, 30 Dec 2026 16:53:12 +0700
Message-ID: <20261230095312.164558-3-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261230095312.164558-1-phucduc.bui@gmail.com>
References: <20261230095312.164558-1-phucduc.bui@gmail.com>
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

es8328_set_sysclk() currently rejects frequencies outside the predefined
MCLK ratio tables regardless of clock role. In consumer mode, BCLK and
LRCLK come from the CPU DAI, so predefined SYSCLK constraints are not
needed.

Allow arbitrary frequencies in consumer mode by clearing sysclk_constraints
and mclk_ratios, while continuing to return -EINVAL in provider mode.

Fixes: 45749c918129 ("ASoC: es8328: Support more sample rates")
Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 sound/soc/codecs/es8328.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/sound/soc/codecs/es8328.c b/sound/soc/codecs/es8328.c
index 5a0fd72bd00a..74ae1eeb2783 100644
--- a/sound/soc/codecs/es8328.c
+++ b/sound/soc/codecs/es8328.c
@@ -599,7 +599,11 @@ static int es8328_set_sysclk(struct snd_soc_dai *codec_dai,
 		es8328->mclk_ratios = ratios_12288;
 		break;
 	default:
-		return -EINVAL;
+		if (es8328->provider)
+			return -EINVAL;
+		es8328->sysclk_constraints = NULL;
+		es8328->mclk_ratios = NULL;
+		break;
 	}
 
 	es8328->mclkdiv2 = mclkdiv2;
-- 
2.43.0

