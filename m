Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=60.244.123.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796983411;
	b=qX5X0uLKr6vDp22+i/MGdzHFVBTgPKSLXOwuCOWjr64cwoiWeTzXiZtsbaYPDdq0/muw
	 SQRUo7e+HwZ0Ts9m7NQpEMLyKk+jGiUBVsVgJYdFzX6opAWOLqAkcYBfNW5cgqd8Uldmo
	 SN+bCMvByv6WeWqIDvnadQfNswJZZVDI3/V21zI91KRlfzwiMEZl0f2jzIV63LM7fQtna
	 7Q/Jdl8Z/Fqn9TRS1/bOZPI1h2ZjwGB9d3tA6da/ZGcpWP+xQlPmjtkPVYXvLijh/ghF+
	 2rwUJCf0dC9TdDB06MsCzjt/ZF/ZMcM5He/Rb/A5ix2jhW/l7at5ArvNRHYLhRWs69Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796983411;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-MTK;
	bh=7g7o7r6XErPiTgS+OzkfUcg/+oOzgnqUTQNLoeR2EwI=;
	b=gTjm0eDiFIf/q/1HkjKCmSQ5Mk6MfFPE0LDl7uitk9jccNzAKJC0TwFWKTda6RS7XeVY
	 kvqc3bmjkiYs5/ImPuvkpaYK+sHAIwyAs+dqmdbifWiZL5893OniTN1vYJV2Km9bV28dN
	 QfUNYXNx3GbI+dcM/748/w9tvLMzwbdLgn3NC9rKZ2EI0jf4Ph/kziirpL0kcIUJhLZNf
	 NEscAsz/iTDBzF6mC4TxJ5sBUeSrry6O6t7XRCma+j4eX0bnwtl0LMfsgjuyw/34x7MIM
	 F2L5Q/DIN/3YZX7mo23WOS9ny36xkBe/3OEYLOSnLl7Ja39EmYyiYxSbfBiuluZQt+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=GqOiMwQK;
	arc=none smtp.remote-ip=60.244.123.138
Received: from mailgw01.mediatek.com (unknown [60.244.123.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DB91606A31D;
	Fri, 11 Dec 2026 10:03:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DB91606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=GqOiMwQK
X-UUID: 1a9b367cf54a11f1b9cf3d4034dccee2-20261211
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From; bh=7g7o7r6XErPiTgS+OzkfUcg/+oOzgnqUTQNLoeR2EwI=;
	b=GqOiMwQKN28gcySn5bozFjwPB+JKeH0Lnvc++cPOcWTw2BQcdkE6fJ7NfyHKOS1dzQRSP7J72PmLjBPxqLfJwe9O4YqSRUYdZyqapmNvxwohQvvryTZYSBbT9QuZFH/MUuEfCybyE9It0SDF/A3fM/9mmAWyPQM/PBZor7t03ao=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:2917c94a-9c70-48e2-884d-e5c779042686,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:c097ae65-4590-48ff-b272-d50ba242e6dc,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|836|865|888|898,TC:-5,Content:0|15|5
	0|99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,BEC:nil,COL
	:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 1a9b367cf54a11f1b9cf3d4034dccee2-20261211
Received: from mtkmbs13n2.mediatek.inc [(172.21.101.108)] by mailgw01.mediatek.com
	(envelope-from <trevor.wu@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1987412566; Fri, 11 Dec 2026 18:03:24 +0800
Received: from mtkmbs11n2.mediatek.inc (172.21.101.187) by
 mtkmbs13n2.mediatek.inc (172.21.101.108) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 11 Dec 2026 18:03:23 +0800
Received: from mtksitap99.mediatek.inc (10.233.130.16) by
 mtkmbs11n2.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Fri, 11 Dec 2026 18:03:23 +0800
From: Trevor Wu <trevor.wu@mediatek.com>
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, Matthias
 Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno
	<angelogioacchino.delregno@collabora.com>
CC: <linux-kernel@vger.kernel.org>, <linux-sound@vger.kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <linux-mediatek@lists.infradead.org>,
	Trevor Wu <trevor.wu@mediatek.com>, Weiyi Hsieh <weiyi.hsieh@mediatek.com>,
	David Cemin <dcemin@nvidia.com>
Subject: [PATCH 04/15] ASoC: mediatek: mt8196: drop channel number register write
Date: Fri, 11 Dec 2026 18:03:09 +0800
Message-ID: <20261211100320.55882-5-trevor.wu@mediatek.com>
X-Mailer: git-send-email 2.45.2
In-Reply-To: <20261211100320.55882-1-trevor.wu@mediatek.com>
References: <20261211100320.55882-1-trevor.wu@mediatek.com>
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
Content-Type: text/plain
X-MTK: N

mtk_memif_set_channel() now programs the channel number register of
a memif when the memif describes one, and mtk_afe_fe_hw_params() calls
it. The write in mt8196_fe_hw_params() therefore does the same thing a
second time, so remove it together with the local variables that only
it used.

No functional change intended.

Signed-off-by: Trevor Wu <trevor.wu@mediatek.com>
---
 sound/soc/mediatek/mt8196/mt8196-afe-pcm.c | 9 ---------
 1 file changed, 9 deletions(-)

diff --git a/sound/soc/mediatek/mt8196/mt8196-afe-pcm.c b/sound/soc/mediatek/mt8196/mt8196-afe-pcm.c
index b0ac6cdb1613..1194f0557eb8 100644
--- a/sound/soc/mediatek/mt8196/mt8196-afe-pcm.c
+++ b/sound/soc/mediatek/mt8196/mt8196-afe-pcm.c
@@ -217,19 +217,10 @@ static int mt8196_fe_hw_params(struct snd_pcm_substream *substream,
 	unsigned int channels = params_channels(params);
 	struct mt8196_afe_private *afe_priv = afe->platform_priv;
 	int id = snd_soc_rtd_to_cpu(rtd, 0)->id;
-	struct mtk_base_afe_memif *memif = &afe->memif[id];
-	const struct mtk_base_memif_data *data = memif->data;
 	int cm;
 
 	afe_priv->cm_channels = channels;
 
-	/* set channels */
-	if (data->ch_num_shift >= 0) {
-		regmap_update_bits(afe->regmap, data->ch_num_reg,
-				   data->ch_num_maskbit << data->ch_num_shift,
-				   channels << data->ch_num_shift);
-	}
-
 	switch (id) {
 	case MT8196_MEMIF_VUL8:
 	case MT8196_MEMIF_VUL_CM0:
-- 
2.45.2

