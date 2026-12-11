Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.61.82.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796983415;
	b=TY8KKmhAtk5UOfWW5Kub7eGCv+omdF//NQ6ynxtuxJqXj/UBlNtoub32pEggsV98aOsq
	 Wp2vOULYyOtz/RC3wKoSNGkC5QhpUqtllH5sgHMVLXo4fxcuj51hcM7nijJP/SBx4Y309
	 zK99m48WZeZXNm5AEwJjUn7TTlq0mBP5bFLbX10qOxI2NXUkk016KZRDmB4C373PN9ydp
	 9WKZ+G1vkNDQC3WNWRqDnrahOpFexiA8ekh1juU++O25KsPuA5vA9H0DfWz/qe9Is04GE
	 Bw6iKJQIWVC3CpSbQ2Hryr2R5lbhSLxDKRlK+555LigVefjVpQVRoaEubU/oM4UmBOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796983415;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-MTK;
	bh=wevsQrPl/RwtTG1aiyukNv1Kl/2jBqd8JBoOn33pZnI=;
	b=k8PKukjXZyZMC3ynhwYTXRnAFVBOLXGN2grKSzaJG8F8KXH6W/4ghilXagNDik7+i3CI
	 Lkc3+a+WF9iVpPgWnltd1YHxhvwYmuIeFs24VSNk1mmhloiuTstTwMXwC3wkJ4ZSSCr4E
	 sS/Nq9k3HAxjSnPQsXqk60PqFK4BvDjcCncxkfs9yOEKqhBC3KYaTxZxdJrlGOGiUZ0ir
	 QWZF01aw9dOZ2b9/TQhqXRLDw/Y2r1jdF//r+BiRUGYWscsuQugmiHluXQtv9Wc7tfNFX
	 5jL+X/yw8ll+EMKbiBWUfmilDN9GsmFQTUUfqkExW6TONh2xDQJL/06chYfsYAEUQoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=YVVRxYiM;
	arc=none smtp.remote-ip=210.61.82.184
Received: from mailgw02.mediatek.com (unknown [210.61.82.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97E7B60A261F;
	Fri, 11 Dec 2026 10:03:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97E7B60A261F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=YVVRxYiM
X-UUID: 1a85a7daf54a11f1a7aecdb2598be72c-20261211
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From; bh=wevsQrPl/RwtTG1aiyukNv1Kl/2jBqd8JBoOn33pZnI=;
	b=YVVRxYiM6K6lrCJDWHHf516RshgOOJ5NhzsSMX/bDLN6UDqUt53qzxj1l6d5urePkF5+8CDLfOJF8k6pF+Ys5T2buMePP+ghy02+tzKaUWy2X5S4NuiGZk81bSZSJA6/NOznQ7OlyF11fG3ZJu2uBDshvyC3eY/7QXkInpedANQ=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:2628d135-7c9e-42d6-90df-65c423b3cbce,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:b703f69b-d9d5-464e-824c-a4a932ae5fff,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|836|865|888|898,TC:-5,Content:0|15|5
	0|99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,BEC:nil,COL
	:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 1a85a7daf54a11f1a7aecdb2598be72c-20261211
Received: from mtkmbs10n1.mediatek.inc [(172.21.101.34)] by mailgw02.mediatek.com
	(envelope-from <trevor.wu@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1825043103; Fri, 11 Dec 2026 18:03:24 +0800
Received: from mtkmbs11n2.mediatek.inc (172.21.101.187) by
 mtkmbs13n1.mediatek.inc (172.21.101.193) with Microsoft SMTP Server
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
Subject: [PATCH 03/15] ASoC: mediatek: mt8195: drop channel number register write
Date: Fri, 11 Dec 2026 18:03:08 +0800
Message-ID: <20261211100320.55882-4-trevor.wu@mediatek.com>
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
it. The write in mt8195_afe_fe_hw_params() therefore does the same
thing a second time, so remove it together with the local variables
that only it used.

No functional change intended.

Signed-off-by: Trevor Wu <trevor.wu@mediatek.com>
---
 sound/soc/mediatek/mt8195/mt8195-afe-pcm.c | 11 -----------
 1 file changed, 11 deletions(-)

diff --git a/sound/soc/mediatek/mt8195/mt8195-afe-pcm.c b/sound/soc/mediatek/mt8195/mt8195-afe-pcm.c
index 5cb2b781c0d1..8ad4600ca9c2 100644
--- a/sound/soc/mediatek/mt8195/mt8195-afe-pcm.c
+++ b/sound/soc/mediatek/mt8195/mt8195-afe-pcm.c
@@ -410,22 +410,11 @@ static int mt8195_afe_fe_hw_params(struct snd_pcm_substream *substream,
 				   struct snd_pcm_hw_params *params,
 				   struct snd_soc_dai *dai)
 {
-	struct snd_soc_pcm_runtime *rtd = snd_soc_substream_to_rtd(substream);
 	struct mtk_base_afe *afe = snd_soc_dai_get_drvdata(dai);
-	int id = snd_soc_rtd_to_cpu(rtd, 0)->id;
-	struct mtk_base_afe_memif *memif = &afe->memif[id];
-	const struct mtk_base_memif_data *data = memif->data;
 	const struct mt8195_afe_channel_merge *cm = mt8195_afe_found_cm(dai);
-	unsigned int ch_num = params_channels(params);
 
 	mt8195_afe_config_cm(afe, cm, params_channels(params));
 
-	if (data->ch_num_reg >= 0) {
-		regmap_update_bits(afe->regmap, data->ch_num_reg,
-				   data->ch_num_maskbit << data->ch_num_shift,
-				   ch_num << data->ch_num_shift);
-	}
-
 	return mtk_afe_fe_hw_params(substream, params, dai);
 }
 
-- 
2.45.2

