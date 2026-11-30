Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796025659;
	b=ni11S62RhTSUn5LjEPnjvqOMaq5bM06SxXE59ct7VSd71OlzdwhFfKmCYhLvwiC9nE3+
	 zqeMt3eKf+o6dKwpKLq9SoRsGjZiQV/hJc6dB9B5lGY5hyF2lxgjE8hwDwB96FxP1TrhY
	 N9UbKHgEO9Oa8gATbMCMf5ORICvxD4ge5WYhN/hYTyzVikQZcps1W/x+0m5ikXpC8a3sS
	 EKmKxz9K5+qwl10rZe4BTB1vGPNhwz/bQhZrIkZDonZtpzgsn59+2B4YhsqGBspWxvMnI
	 RnP9uG27CY3Swef3Zrz9sTYGPctCURiyvftoqI0AfH9Iuv070xqiilVvCrFzj40kMfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796025659;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-META:X-CID-BVR:
	 X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:From:To:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zyHvk2cV1G/pdf1oWKk4776JzaWippTZJ1bbLTeJONU=;
	b=m1ttU1H1j2Rt9FUPPLrE5cjlNcaGIBKcAxkddRMbL0WRrbX7MlPuKN9MvqXIQZuZLDuo
	 N0tXd3xevmuSyLPweuu7IrKcO9Gp3XRwYUaLWFqXhsW/ifas+RQZbwWn+avVSeMmq3V7/
	 WFiWlI61XwX9CpojySMoUwQih/czFGThdmwz31TstUYGKI0veVwZ1ZJAz58Uj0NLJ7laA
	 nwRFq2zOlS70neAlpS6ixTXvC4DSuj0LjfES/wxS0jw9w+JqlbB6hj+uDZ6Ti45cWvKOl
	 VZRAgtddfS2bWrVeh32zdRwVdsYFcy031D/MlBXlBNUMAf4lhFHClqUcxNBYiB/GKOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 595FB606A31C
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 08:00:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 595FB606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 2a1e107eec9411f19a56ed5b684f684d-20261130
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:36a9eb1c-de50-492b-ab7a-c79edff81469,IP:0,U
	RL:0,TC:0,Content:0,EDM:25,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:25
X-CID-META: VersionHash:7db8b62,CLOUDID:2adefda65ae9e4eb36f76a32dc156f8b,BulkI
	D:nil,BulkQuantity:0,SF:102|850|865|898,TC:nil,Content:0|15|50|99,EDM:5,IP
	:nil,URL:0,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,
	LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 2a1e107eec9411f19a56ed5b684f684d-20261130
X-User: lijun01@kylinos.cn
Received: from localhost.localdomain [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <lijun01@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 577319586; Mon, 30 Nov 2026 16:00:53 +0800
From: Li Jun <lijun01@kylinos.cn>
To: lijun01@kylinos.cn,
	zhoubinbin@loongson.cn,
	lgirdwood@gmail.com,
	broonie@kernel.org,
	perex@perex.cz,
	tiwai@suse.com,
	linux-sound@vger.kernel.org
Subject: [PATCH v2] ASoC: loongson: Check sysclk in hw_params
Date: Mon, 30 Nov 2026 16:00:38 +0800
Message-Id: <20261130080038.789541-1-lijun01@kylinos.cn>
X-Mailer: git-send-email 2.25.1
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

loongson_i2s_hw_params() uses i2s->sysclk as a divisor when computing
the bclk and mclk ratios, so a zero sysclk would cause a division by
zero.
Return -EINVAL before the revision switch when sysclk is zero.

Fixes: d84881e06836 ("ASoC: Add support for Loongson I2S controller")
Signed-off-by: Li Jun <lijun01@kylinos.cn>
---
changelogs:
--add Fixes message.
---
 sound/soc/loongson/loongson_i2s.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/sound/soc/loongson/loongson_i2s.c b/sound/soc/loongson/loongson_i2s.c
index 438bbae0888f..76741ec139fe 100644
--- a/sound/soc/loongson/loongson_i2s.c
+++ b/sound/soc/loongson/loongson_i2s.c
@@ -73,6 +73,11 @@ static int loongson_i2s_hw_params(struct snd_pcm_substream *substream,
 	u32 mask;
 	u32 val = 0;
 
+	if (!sysclk) {
+		dev_err(i2s->dev, "invalid sysclk\n");
+		return -EINVAL;
+	}
+
 	switch (i2s->rev_id) {
 	case 0:
 		bclk_ratio = DIV_ROUND_CLOSEST(clk_rate,
-- 
2.25.1

