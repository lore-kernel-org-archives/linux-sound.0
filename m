Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=60.244.123.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796983413;
	b=Im8wg74p5V0g8o5qU7lCcB/QbtMijEsHbGr7bNzsk68y/CS1jeGFOcMS6JLf1cWECZU/
	 oaufcbbhulnFI3/Ap7V/P9cmnNpoWiaVWX7YwycKmGTV66tUHmJjWs2jmXnUDs6tVvNqO
	 qpbLtrzHZAYZQABCJXihjDPR1R0HXH/8OqC2vcucm9Ux+YnggK7oTz20J5mruSTgAvwWs
	 B0sOJ02MmkY3de2g2IldKl+DQZ/tHau3ft22Tm0Zu6IYn3HMOodpQOFBlqwuiEK+CqoFN
	 CYMvTGv6x4n0UdrEqDdPInpJdY1yknE8qT1oY2wyvF/GM2ajbN4hU6M/VJHxiChBssQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796983413;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-MTK;
	bh=ohL3AYVvC0uqq0H3oU7lPD3xmBuO5w7jSLHO2BiSgQs=;
	b=0/45otJJwyRkdC6WBW1q7/efOH2ltQicVW3Dbvg4BZu+ZDF/Bq26DBxrFWUozkYgYzFO
	 S6uyZkGM+Jpow0TZY7u9wCe/TebJaLG4pJZ2HQ489rvVMnbZeqrPPzm6J5CLaAAl5ULHJ
	 JJ/AR7cPuxQg/JBuKVLwXnQUVYPJBxVu3ewCx9UKSSmylBSG1paVvt5d52Qh+YwyMHN1e
	 gFNflxXGwXxz7PdMTBqRuIS68/cuJy+L2UTUYmt//7rMFjwJi6EPZwcXamtk8XI79/NB2
	 LHjZPt3eL6O5kNyn5WVhTtiYLwddhenik0dyBu674RXX9S+h7oBhdAlHKcFFVCJGInA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=poBL8LOP;
	arc=none smtp.remote-ip=60.244.123.138
Received: from mailgw01.mediatek.com (unknown [60.244.123.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A126606A693;
	Fri, 11 Dec 2026 10:03:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A126606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=poBL8LOP
X-UUID: 1a6f345af54a11f1b9cf3d4034dccee2-20261211
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From; bh=ohL3AYVvC0uqq0H3oU7lPD3xmBuO5w7jSLHO2BiSgQs=;
	b=poBL8LOPW7VSQ5gvd0mjn7kTWurHFw1Pbowe14N9X7NKO++UKmRFyMtnL3RG/AYOueSIF7ygja9Di7AI5HjmnK9Zx8rrxv+3u5c8wLsWq5l2CEcQrrYW1Xd2XKiC54aHyqNZ4s8zQHzevixZIprCVddvQe+nRlE4hDptbFH6K3c=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:26a0bd08-6726-4c25-a0ff-b9c9dca5e5a9,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:c197ae65-4590-48ff-b272-d50ba242e6dc,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|836|865|888|898,TC:-5,Content:0|15|5
	0|99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,BEC:nil,COL
	:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 1a6f345af54a11f1b9cf3d4034dccee2-20261211
Received: from mtkmbs09n1.mediatek.inc [(172.21.101.35)] by mailgw01.mediatek.com
	(envelope-from <trevor.wu@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1552621627; Fri, 11 Dec 2026 18:03:24 +0800
Received: from mtkmbs11n2.mediatek.inc (172.21.101.187) by
 mtkmbs11n1.mediatek.inc (172.21.101.185) with Microsoft SMTP Server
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
Subject: [PATCH 02/15] ASoC: mediatek: mt8188: drop channel number register write
Date: Fri, 11 Dec 2026 18:03:07 +0800
Message-ID: <20261211100320.55882-3-trevor.wu@mediatek.com>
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
it. The write in mt8188_afe_fe_hw_params() therefore does the same
thing a second time, so remove it together with the local variables
that only it used.

No functional change intended.

Signed-off-by: Trevor Wu <trevor.wu@mediatek.com>
---
 sound/soc/mediatek/mt8188/mt8188-afe-pcm.c | 10 ----------
 1 file changed, 10 deletions(-)

diff --git a/sound/soc/mediatek/mt8188/mt8188-afe-pcm.c b/sound/soc/mediatek/mt8188/mt8188-afe-pcm.c
index c1697c7212cb..bbd0a15b84ee 100644
--- a/sound/soc/mediatek/mt8188/mt8188-afe-pcm.c
+++ b/sound/soc/mediatek/mt8188/mt8188-afe-pcm.c
@@ -337,22 +337,12 @@ static int mt8188_afe_fe_hw_params(struct snd_pcm_substream *substream,
 				   struct snd_pcm_hw_params *params,
 				   struct snd_soc_dai *dai)
 {
-	struct snd_soc_pcm_runtime *rtd = snd_soc_substream_to_rtd(substream);
 	struct mtk_base_afe *afe = snd_soc_dai_get_drvdata(dai);
-	int id = snd_soc_rtd_to_cpu(rtd, 0)->id;
-	struct mtk_base_afe_memif *memif = &afe->memif[id];
-	const struct mtk_base_memif_data *data = memif->data;
 	const struct mt8188_afe_channel_merge *cm = mt8188_afe_found_cm(dai);
 	unsigned int channels = params_channels(params);
 
 	mt8188_afe_config_cm(afe, cm, channels);
 
-	if (data->ch_num_reg >= 0) {
-		regmap_update_bits(afe->regmap, data->ch_num_reg,
-				   data->ch_num_maskbit << data->ch_num_shift,
-				   channels << data->ch_num_shift);
-	}
-
 	return mtk_afe_fe_hw_params(substream, params, dai);
 }
 
-- 
2.45.2

