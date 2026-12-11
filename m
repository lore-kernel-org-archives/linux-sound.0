Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.61.82.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796983413;
	b=21gEEiGd/5QhFAPrGiv10BjDkXDdEqt8QbAZ92JMiwr5db6lXdtMxJyZDmXjiJKpffFp
	 k/GOU2c5nB0UFlwhahUYtXrD49mM55/V0j74m5ZtrUsQFf5TOJjQmRW63+So/E/xB+DvA
	 aylZJMfpNRMmKtLXksJNmrwTU/MLeJShGQSEj8DxA+M+OmReIKjUatf044OLZ3rQhINeK
	 Ei5ZqC6NuMMEVhcu83Axo5e+bTX2FSY2Duyxln/2o9A4/CW83FOYl1zV0dh9wYykOkPly
	 ah0SEuDbIW+8Zrla1g8LNe1kgHnymxswy818WZ3BaBvA9bvFB25ewmfEXHgBavyiVLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796983413;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-MTK;
	bh=rpxYcs1YG17/s2LLAEb2jIfA3T3DxANfWGyUwL1YBeI=;
	b=nOwU+ykXOBQ9NHVS3qMM+rAoKzW6p/0FISka/4HxuRgUcFtpLHY/csaKjUHQINgHEcKG
	 irf+/0qsvZgi7tgZ/sY375B4cUO0F9XHsdK/T5negMV6mqpi5hVGGO9ZPJGQLu7/ht4RY
	 1M4BD/tJ3kv9v0NAQX6SuG8gUSgW1cujOZ9+VD9HB1dROg+vOP52G2XkhBIU/IzCUK/J3
	 VRgrX4uAohe2J3s1j+Gp1K9INycrhTzuxU+fVxDcf5lBmoujv2FYHHSIPHtsJq97geM7P
	 BXK30Z3hx760y8cqex2oxRECT70c2PF3pCYvsI8E10W7413m0c+pCZOwLmUu/5QA/UA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=sdqCNect;
	arc=none smtp.remote-ip=210.61.82.184
Received: from mailgw02.mediatek.com (unknown [210.61.82.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8E47606A698;
	Fri, 11 Dec 2026 10:03:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8E47606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=sdqCNect
X-UUID: 1a887992f54a11f1a7aecdb2598be72c-20261211
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From; bh=rpxYcs1YG17/s2LLAEb2jIfA3T3DxANfWGyUwL1YBeI=;
	b=sdqCNectWdCGbH3oX0HtmK9Wk1FG50fuwb2l+Hmhd0tloRplnG0syyrroxKJBbEACogYWiJjzzEy4ZHqcPlbfwVF3f05yMiFiiL59P+60NFMlpf0tYmxdhE0J8qz5qSLXwXBb0yuXcQ+Fr0QUpgz+ZtuKuEDQzTkJySsyGDIzPM=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:88511d4d-f004-44ef-9861-a123f2b30975,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:3def33d4-0044-43bb-a2c6-bc47c0fbb17f,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|836|865|888|898,TC:-5,Content:0|15|5
	0|99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,BEC:nil,COL
	:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 1a887992f54a11f1a7aecdb2598be72c-20261211
Received: from mtkmbs10n1.mediatek.inc [(172.21.101.34)] by mailgw02.mediatek.com
	(envelope-from <trevor.wu@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1946335334; Fri, 11 Dec 2026 18:03:24 +0800
Received: from mtkmbs11n2.mediatek.inc (172.21.101.187) by
 mtkmbs13n1.mediatek.inc (172.21.101.193) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 11 Dec 2026 18:03:24 +0800
Received: from mtksitap99.mediatek.inc (10.233.130.16) by
 mtkmbs11n2.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Fri, 11 Dec 2026 18:03:24 +0800
From: Trevor Wu <trevor.wu@mediatek.com>
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, Matthias
 Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno
	<angelogioacchino.delregno@collabora.com>
CC: <linux-kernel@vger.kernel.org>, <linux-sound@vger.kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <linux-mediatek@lists.infradead.org>,
	Trevor Wu <trevor.wu@mediatek.com>, Weiyi Hsieh <weiyi.hsieh@mediatek.com>,
	David Cemin <dcemin@nvidia.com>
Subject: [PATCH 09/15] ASoC: mediatek: mt8901: add mixer controls, DAPM widgets and routes
Date: Fri, 11 Dec 2026 18:03:14 +0800
Message-ID: <20261211100320.55882-10-trevor.wu@mediatek.com>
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

Add the interconnection mixer controls, the clock domain selection
controls of the memifs, and the DAPM widgets and routes of the
memory interfaces.

Co-developed-by: Weiyi Hsieh <weiyi.hsieh@mediatek.com>
Signed-off-by: Weiyi Hsieh <weiyi.hsieh@mediatek.com>
Signed-off-by: Trevor Wu <trevor.wu@mediatek.com>
---
 sound/soc/mediatek/mt8901/mt8901-afe-common.h |   5 +
 sound/soc/mediatek/mt8901/mt8901-afe-pcm.c    | 397 ++++++++++++++++++
 2 files changed, 402 insertions(+)

diff --git a/sound/soc/mediatek/mt8901/mt8901-afe-common.h b/sound/soc/mediatek/mt8901/mt8901-afe-common.h
index 4b3c1ae743e3..5c361df17e86 100644
--- a/sound/soc/mediatek/mt8901/mt8901-afe-common.h
+++ b/sound/soc/mediatek/mt8901/mt8901-afe-common.h
@@ -66,6 +66,11 @@ enum {
 	MT8901_AFE_IRQ_NUM,
 };
 
+enum {
+	MT8901_DOMAIN_HOPPING = 0,
+	MT8901_DOMAIN_APLL,
+};
+
 struct mtk_dai_memif_irq_priv {
 	unsigned int asys_timing_sel;
 };
diff --git a/sound/soc/mediatek/mt8901/mt8901-afe-pcm.c b/sound/soc/mediatek/mt8901/mt8901-afe-pcm.c
index 854cf14abc4c..bdbeb714b7e3 100644
--- a/sound/soc/mediatek/mt8901/mt8901-afe-pcm.c
+++ b/sound/soc/mediatek/mt8901/mt8901-afe-pcm.c
@@ -774,3 +774,400 @@ static struct snd_soc_dai_driver mt8901_memif_dai_driver[] = {
 		.ops = &mt8901_afe_fe_dai_ops,
 	},
 };
+
+/*
+ * VUL_2CH_0: Mic 2CH
+ *   first-fit: PDI8 (I170/I171); contention: PDI12 (I178/I179),
+ *              PDI13 (I180/I181)
+ */
+static const struct snd_kcontrol_new o018_mix[] = {
+	SOC_DAPM_SINGLE_AUTODISABLE("I170 Switch", AFE_CONN018_5, 10, 1, 0),
+	SOC_DAPM_SINGLE_AUTODISABLE("I178 Switch", AFE_CONN018_5, 18, 1, 0),
+	SOC_DAPM_SINGLE_AUTODISABLE("I180 Switch", AFE_CONN018_5, 20, 1, 0),
+};
+
+static const struct snd_kcontrol_new o019_mix[] = {
+	SOC_DAPM_SINGLE_AUTODISABLE("I171 Switch", AFE_CONN019_5, 11, 1, 0),
+	SOC_DAPM_SINGLE_AUTODISABLE("I179 Switch", AFE_CONN019_5, 19, 1, 0),
+	SOC_DAPM_SINGLE_AUTODISABLE("I181 Switch", AFE_CONN019_5, 21, 1, 0),
+};
+
+/*
+ * VUL_2CH_1: HeadsetMic 2CH
+ *   first-fit: PDI7 (I168/I169); contention: PDI12~14 (I178~I183)
+ */
+static const struct snd_kcontrol_new o020_mix[] = {
+	SOC_DAPM_SINGLE_AUTODISABLE("I168 Switch", AFE_CONN020_5, 8, 1, 0),
+	SOC_DAPM_SINGLE_AUTODISABLE("I178 Switch", AFE_CONN020_5, 18, 1, 0),
+	SOC_DAPM_SINGLE_AUTODISABLE("I180 Switch", AFE_CONN020_5, 20, 1, 0),
+	SOC_DAPM_SINGLE_AUTODISABLE("I182 Switch", AFE_CONN020_5, 22, 1, 0),
+};
+
+static const struct snd_kcontrol_new o021_mix[] = {
+	SOC_DAPM_SINGLE_AUTODISABLE("I169 Switch", AFE_CONN021_5, 9, 1, 0),
+	SOC_DAPM_SINGLE_AUTODISABLE("I179 Switch", AFE_CONN021_5, 19, 1, 0),
+	SOC_DAPM_SINGLE_AUTODISABLE("I181 Switch", AFE_CONN021_5, 21, 1, 0),
+	SOC_DAPM_SINGLE_AUTODISABLE("I183 Switch", AFE_CONN021_5, 23, 1, 0),
+};
+
+/* VUL_2CH_4: BRA RX SDW0 - I186/I187 exclusive non-SDCA path */
+static const struct snd_kcontrol_new o026_mix[] = {
+	SOC_DAPM_SINGLE_AUTODISABLE("I186 Switch", AFE_CONN026_5, 26, 1, 0),
+};
+
+static const struct snd_kcontrol_new o027_mix[] = {
+	SOC_DAPM_SINGLE_AUTODISABLE("I187 Switch", AFE_CONN027_5, 27, 1, 0),
+};
+
+/* VUL_2CH_5: BRA RX SDW1 - I166/I167 exclusive non-SDCA path */
+static const struct snd_kcontrol_new o028_mix[] = {
+	SOC_DAPM_SINGLE_AUTODISABLE("I166 Switch", AFE_CONN028_5, 6, 1, 0),
+};
+
+static const struct snd_kcontrol_new o029_mix[] = {
+	SOC_DAPM_SINGLE_AUTODISABLE("I167 Switch", AFE_CONN029_5, 7, 1, 0),
+};
+
+/*
+ * VUL_CM2: Mic >2CH, max 16CH (PDI8~PDI15, I170~I185).
+ * O064~O079 each connect to one I port (no contention fallback in CM path).
+ */
+static const struct snd_kcontrol_new o064_mix[] = {
+	SOC_DAPM_SINGLE_AUTODISABLE("I170 Switch", AFE_CONN064_5, 10, 1, 0),
+};
+
+static const struct snd_kcontrol_new o065_mix[] = {
+	SOC_DAPM_SINGLE_AUTODISABLE("I171 Switch", AFE_CONN065_5, 11, 1, 0),
+};
+
+static const struct snd_kcontrol_new o066_mix[] = {
+	SOC_DAPM_SINGLE_AUTODISABLE("I172 Switch", AFE_CONN066_5, 12, 1, 0),
+};
+
+static const struct snd_kcontrol_new o067_mix[] = {
+	SOC_DAPM_SINGLE_AUTODISABLE("I173 Switch", AFE_CONN067_5, 13, 1, 0),
+};
+
+static const struct snd_kcontrol_new o068_mix[] = {
+	SOC_DAPM_SINGLE_AUTODISABLE("I174 Switch", AFE_CONN068_5, 14, 1, 0),
+};
+
+static const struct snd_kcontrol_new o069_mix[] = {
+	SOC_DAPM_SINGLE_AUTODISABLE("I175 Switch", AFE_CONN069_5, 15, 1, 0),
+};
+
+static const struct snd_kcontrol_new o070_mix[] = {
+	SOC_DAPM_SINGLE_AUTODISABLE("I176 Switch", AFE_CONN070_5, 16, 1, 0),
+};
+
+static const struct snd_kcontrol_new o071_mix[] = {
+	SOC_DAPM_SINGLE_AUTODISABLE("I177 Switch", AFE_CONN071_5, 17, 1, 0),
+};
+
+static const struct snd_kcontrol_new o072_mix[] = {
+	SOC_DAPM_SINGLE_AUTODISABLE("I178 Switch", AFE_CONN072_5, 18, 1, 0),
+};
+
+static const struct snd_kcontrol_new o073_mix[] = {
+	SOC_DAPM_SINGLE_AUTODISABLE("I179 Switch", AFE_CONN073_5, 19, 1, 0),
+};
+
+static const struct snd_kcontrol_new o074_mix[] = {
+	SOC_DAPM_SINGLE_AUTODISABLE("I180 Switch", AFE_CONN074_5, 20, 1, 0),
+};
+
+static const struct snd_kcontrol_new o075_mix[] = {
+	SOC_DAPM_SINGLE_AUTODISABLE("I181 Switch", AFE_CONN075_5, 21, 1, 0),
+};
+
+static const struct snd_kcontrol_new o076_mix[] = {
+	SOC_DAPM_SINGLE_AUTODISABLE("I182 Switch", AFE_CONN076_5, 22, 1, 0),
+};
+
+static const struct snd_kcontrol_new o077_mix[] = {
+	SOC_DAPM_SINGLE_AUTODISABLE("I183 Switch", AFE_CONN077_5, 23, 1, 0),
+};
+
+static const struct snd_kcontrol_new o078_mix[] = {
+	SOC_DAPM_SINGLE_AUTODISABLE("I184 Switch", AFE_CONN078_5, 24, 1, 0),
+};
+
+static const struct snd_kcontrol_new o079_mix[] = {
+	SOC_DAPM_SINGLE_AUTODISABLE("I185 Switch", AFE_CONN079_5, 25, 1, 0),
+};
+
+static const char * const mt8901_afe_domain_sel_text[] = {
+	"hopping", "apll",
+};
+
+static const unsigned int mt8901_afe_domain_sel_values[] = {
+	MT8901_DOMAIN_HOPPING, MT8901_DOMAIN_APLL,
+};
+
+struct mt8901_memif_domain_sel {
+	struct soc_enum e;
+	unsigned int memif_id;
+};
+
+static struct mtk_dai_memif_priv *
+mt8901_memif_domain_sel_priv(struct snd_kcontrol *kcontrol)
+{
+	struct snd_soc_component *component = snd_kcontrol_chip(kcontrol);
+	struct mtk_base_afe *afe = snd_soc_component_get_drvdata(component);
+	struct mt8901_afe_private *afe_priv = afe->platform_priv;
+	struct soc_enum *e = (struct soc_enum *)kcontrol->private_value;
+	struct mt8901_memif_domain_sel *sel =
+		container_of(e, struct mt8901_memif_domain_sel, e);
+
+	return afe_priv->dai_priv[sel->memif_id];
+}
+
+static int mt8901_memif_domain_sel_get(struct snd_kcontrol *kcontrol,
+				       struct snd_ctl_elem_value *ucontrol)
+{
+	struct mtk_dai_memif_priv *priv =
+		mt8901_memif_domain_sel_priv(kcontrol);
+	int i;
+
+	for (i = 0; i < ARRAY_SIZE(mt8901_afe_domain_sel_values); i++) {
+		if (mt8901_afe_domain_sel_values[i] == priv->domain) {
+			ucontrol->value.enumerated.item[0] = i;
+			return 0;
+		}
+	}
+	return -EINVAL;
+}
+
+static int mt8901_memif_domain_sel_put(struct snd_kcontrol *kcontrol,
+				       struct snd_ctl_elem_value *ucontrol)
+{
+	struct mtk_dai_memif_priv *priv =
+		mt8901_memif_domain_sel_priv(kcontrol);
+	unsigned long idx = ucontrol->value.enumerated.item[0];
+	unsigned int reg_val;
+
+	if (idx >= ARRAY_SIZE(mt8901_afe_domain_sel_values))
+		return -EINVAL;
+	reg_val = mt8901_afe_domain_sel_values[idx];
+	if (reg_val == priv->domain)
+		return 0;
+	priv->domain = reg_val;
+	return 1;
+}
+
+#define MT8901_MEMIF_DOMAIN_SEL(xname, xid) \
+	SOC_ENUM_EXT(xname, \
+		     ((const struct mt8901_memif_domain_sel) { \
+			.e = SOC_ENUM_SINGLE_EXT( \
+				ARRAY_SIZE(mt8901_afe_domain_sel_text), \
+				mt8901_afe_domain_sel_text), \
+			.memif_id = (xid), \
+		     }).e, \
+		     mt8901_memif_domain_sel_get, \
+		     mt8901_memif_domain_sel_put)
+
+static const struct snd_kcontrol_new mt8901_memif_controls[] = {
+	MT8901_MEMIF_DOMAIN_SEL("DL0_Domain_Sel", MT8901_AFE_MEMIF_DL0),
+	MT8901_MEMIF_DOMAIN_SEL("DL1_Domain_Sel", MT8901_AFE_MEMIF_DL1),
+	MT8901_MEMIF_DOMAIN_SEL("DL2_Domain_Sel", MT8901_AFE_MEMIF_DL2),
+	MT8901_MEMIF_DOMAIN_SEL("DL3_Domain_Sel", MT8901_AFE_MEMIF_DL3),
+	MT8901_MEMIF_DOMAIN_SEL("DL4_Domain_Sel", MT8901_AFE_MEMIF_DL4),
+	MT8901_MEMIF_DOMAIN_SEL("DL5_Domain_Sel", MT8901_AFE_MEMIF_DL5),
+	MT8901_MEMIF_DOMAIN_SEL("DL_24CH_Domain_Sel",
+				MT8901_AFE_MEMIF_DL_24CH_0),
+	MT8901_MEMIF_DOMAIN_SEL("UL0_Domain_Sel", MT8901_AFE_MEMIF_UL0),
+	MT8901_MEMIF_DOMAIN_SEL("UL1_Domain_Sel", MT8901_AFE_MEMIF_UL1),
+	MT8901_MEMIF_DOMAIN_SEL("UL2_Domain_Sel", MT8901_AFE_MEMIF_UL2),
+	MT8901_MEMIF_DOMAIN_SEL("UL3_Domain_Sel", MT8901_AFE_MEMIF_UL3),
+	MT8901_MEMIF_DOMAIN_SEL("UL4_Domain_Sel", MT8901_AFE_MEMIF_UL4),
+	MT8901_MEMIF_DOMAIN_SEL("UL5_Domain_Sel", MT8901_AFE_MEMIF_UL5),
+	MT8901_MEMIF_DOMAIN_SEL("VUL_CM0_Domain_Sel", MT8901_AFE_MEMIF_VUL_CM0),
+	MT8901_MEMIF_DOMAIN_SEL("VUL_CM1_Domain_Sel", MT8901_AFE_MEMIF_VUL_CM1),
+	MT8901_MEMIF_DOMAIN_SEL("VUL_CM2_Domain_Sel", MT8901_AFE_MEMIF_VUL_CM2),
+};
+
+static const struct snd_soc_dapm_widget mt8901_memif_widgets[] = {
+	/* DL0 */
+	SND_SOC_DAPM_MIXER("I032", SND_SOC_NOPM, 0, 0, NULL, 0),
+	SND_SOC_DAPM_MIXER("I033", SND_SOC_NOPM, 0, 0, NULL, 0),
+
+	/* DL1 */
+	SND_SOC_DAPM_MIXER("I034", SND_SOC_NOPM, 0, 0, NULL, 0),
+	SND_SOC_DAPM_MIXER("I035", SND_SOC_NOPM, 0, 0, NULL, 0),
+
+	/* DL4 */
+	SND_SOC_DAPM_MIXER("I040", SND_SOC_NOPM, 0, 0, NULL, 0),
+	SND_SOC_DAPM_MIXER("I041", SND_SOC_NOPM, 0, 0, NULL, 0),
+
+	/* DL5 */
+	SND_SOC_DAPM_MIXER("I042", SND_SOC_NOPM, 0, 0, NULL, 0),
+	SND_SOC_DAPM_MIXER("I043", SND_SOC_NOPM, 0, 0, NULL, 0),
+
+	/* DL_24CH */
+	SND_SOC_DAPM_MIXER("I054", SND_SOC_NOPM, 0, 0, NULL, 0),
+	SND_SOC_DAPM_MIXER("I055", SND_SOC_NOPM, 0, 0, NULL, 0),
+	SND_SOC_DAPM_MIXER("I056", SND_SOC_NOPM, 0, 0, NULL, 0),
+	SND_SOC_DAPM_MIXER("I057", SND_SOC_NOPM, 0, 0, NULL, 0),
+	SND_SOC_DAPM_MIXER("I058", SND_SOC_NOPM, 0, 0, NULL, 0),
+	SND_SOC_DAPM_MIXER("I059", SND_SOC_NOPM, 0, 0, NULL, 0),
+	SND_SOC_DAPM_MIXER("I060", SND_SOC_NOPM, 0, 0, NULL, 0),
+	SND_SOC_DAPM_MIXER("I061", SND_SOC_NOPM, 0, 0, NULL, 0),
+
+	/* UL0 */
+	SND_SOC_DAPM_MIXER("O018", SND_SOC_NOPM, 0, 0,
+			   o018_mix, ARRAY_SIZE(o018_mix)),
+	SND_SOC_DAPM_MIXER("O019", SND_SOC_NOPM, 0, 0,
+			   o019_mix, ARRAY_SIZE(o019_mix)),
+
+	/* UL1 */
+	SND_SOC_DAPM_MIXER("O020", SND_SOC_NOPM, 0, 0,
+			   o020_mix, ARRAY_SIZE(o020_mix)),
+	SND_SOC_DAPM_MIXER("O021", SND_SOC_NOPM, 0, 0,
+			   o021_mix, ARRAY_SIZE(o021_mix)),
+
+	/* UL4 */
+	SND_SOC_DAPM_MIXER("O026", SND_SOC_NOPM, 0, 0,
+			   o026_mix, ARRAY_SIZE(o026_mix)),
+	SND_SOC_DAPM_MIXER("O027", SND_SOC_NOPM, 0, 0,
+			   o027_mix, ARRAY_SIZE(o027_mix)),
+
+	/* UL5 */
+	SND_SOC_DAPM_MIXER("O028", SND_SOC_NOPM, 0, 0,
+			   o028_mix, ARRAY_SIZE(o028_mix)),
+	SND_SOC_DAPM_MIXER("O029", SND_SOC_NOPM, 0, 0,
+			   o029_mix, ARRAY_SIZE(o029_mix)),
+
+	/* VUL_CM2: O64~O79 (link0 UL pool PDI8~PDI15, max 16ch) */
+	SND_SOC_DAPM_MIXER("O064", SND_SOC_NOPM, 0, 0,
+			   o064_mix, ARRAY_SIZE(o064_mix)),
+	SND_SOC_DAPM_MIXER("O065", SND_SOC_NOPM, 0, 0,
+			   o065_mix, ARRAY_SIZE(o065_mix)),
+	SND_SOC_DAPM_MIXER("O066", SND_SOC_NOPM, 0, 0,
+			   o066_mix, ARRAY_SIZE(o066_mix)),
+	SND_SOC_DAPM_MIXER("O067", SND_SOC_NOPM, 0, 0,
+			   o067_mix, ARRAY_SIZE(o067_mix)),
+	SND_SOC_DAPM_MIXER("O068", SND_SOC_NOPM, 0, 0,
+			   o068_mix, ARRAY_SIZE(o068_mix)),
+	SND_SOC_DAPM_MIXER("O069", SND_SOC_NOPM, 0, 0,
+			   o069_mix, ARRAY_SIZE(o069_mix)),
+	SND_SOC_DAPM_MIXER("O070", SND_SOC_NOPM, 0, 0,
+			   o070_mix, ARRAY_SIZE(o070_mix)),
+	SND_SOC_DAPM_MIXER("O071", SND_SOC_NOPM, 0, 0,
+			   o071_mix, ARRAY_SIZE(o071_mix)),
+	SND_SOC_DAPM_MIXER("O072", SND_SOC_NOPM, 0, 0,
+			   o072_mix, ARRAY_SIZE(o072_mix)),
+	SND_SOC_DAPM_MIXER("O073", SND_SOC_NOPM, 0, 0,
+			   o073_mix, ARRAY_SIZE(o073_mix)),
+	SND_SOC_DAPM_MIXER("O074", SND_SOC_NOPM, 0, 0,
+			   o074_mix, ARRAY_SIZE(o074_mix)),
+	SND_SOC_DAPM_MIXER("O075", SND_SOC_NOPM, 0, 0,
+			   o075_mix, ARRAY_SIZE(o075_mix)),
+	SND_SOC_DAPM_MIXER("O076", SND_SOC_NOPM, 0, 0,
+			   o076_mix, ARRAY_SIZE(o076_mix)),
+	SND_SOC_DAPM_MIXER("O077", SND_SOC_NOPM, 0, 0,
+			   o077_mix, ARRAY_SIZE(o077_mix)),
+	SND_SOC_DAPM_MIXER("O078", SND_SOC_NOPM, 0, 0,
+			   o078_mix, ARRAY_SIZE(o078_mix)),
+	SND_SOC_DAPM_MIXER("O079", SND_SOC_NOPM, 0, 0,
+			   o079_mix, ARRAY_SIZE(o079_mix)),
+};
+
+static const struct snd_soc_dapm_route mt8901_memif_routes[] = {
+	{"I032", NULL, "DL0"},
+	{"I033", NULL, "DL0"},
+
+	{"I034", NULL, "DL1"},
+	{"I035", NULL, "DL1"},
+
+	{"I040", NULL, "DL4"},
+	{"I041", NULL, "DL4"},
+
+	{"I042", NULL, "DL5"},
+	{"I043", NULL, "DL5"},
+
+	{"I054", NULL, "DL_24CH"},
+	{"I055", NULL, "DL_24CH"},
+	{"I056", NULL, "DL_24CH"},
+	{"I057", NULL, "DL_24CH"},
+	{"I058", NULL, "DL_24CH"},
+	{"I059", NULL, "DL_24CH"},
+	{"I060", NULL, "DL_24CH"},
+	{"I061", NULL, "DL_24CH"},
+
+	{"UL0", NULL, "O018"},
+	{"UL0", NULL, "O019"},
+
+	{"UL1", NULL, "O020"},
+	{"UL1", NULL, "O021"},
+
+	{"UL4", NULL, "O026"},
+	{"UL4", NULL, "O027"},
+
+	{"UL5", NULL, "O028"},
+	{"UL5", NULL, "O029"},
+
+	{"VUL_CM2", NULL, "O064"},
+	{"VUL_CM2", NULL, "O065"},
+	{"VUL_CM2", NULL, "O066"},
+	{"VUL_CM2", NULL, "O067"},
+	{"VUL_CM2", NULL, "O068"},
+	{"VUL_CM2", NULL, "O069"},
+	{"VUL_CM2", NULL, "O070"},
+	{"VUL_CM2", NULL, "O071"},
+	{"VUL_CM2", NULL, "O072"},
+	{"VUL_CM2", NULL, "O073"},
+	{"VUL_CM2", NULL, "O074"},
+	{"VUL_CM2", NULL, "O075"},
+	{"VUL_CM2", NULL, "O076"},
+	{"VUL_CM2", NULL, "O077"},
+	{"VUL_CM2", NULL, "O078"},
+	{"VUL_CM2", NULL, "O079"},
+
+	/* UL5: BRA RX SDW1 - I166/I167 exclusive */
+	{"O028", "I166 Switch", "I166"},
+	{"O029", "I167 Switch", "I167"},
+
+	/* UL1: HeadsetMic 2CH - I168/I169 first-fit (PDI7),
+	 * I178~I183 contention (PDI12~14)
+	 */
+	{"O020", "I168 Switch", "I168"},
+	{"O020", "I178 Switch", "I178"},
+	{"O020", "I180 Switch", "I180"},
+	{"O020", "I182 Switch", "I182"},
+	{"O021", "I169 Switch", "I169"},
+	{"O021", "I179 Switch", "I179"},
+	{"O021", "I181 Switch", "I181"},
+	{"O021", "I183 Switch", "I183"},
+
+	/* UL0: Mic 2CH - I170/I171 first-fit (PDI8),
+	 * I178~I181 contention (PDI12/13)
+	 */
+	{"O018", "I170 Switch", "I170"},
+	{"O018", "I178 Switch", "I178"},
+	{"O018", "I180 Switch", "I180"},
+	{"O019", "I171 Switch", "I171"},
+	{"O019", "I179 Switch", "I179"},
+	{"O019", "I181 Switch", "I181"},
+
+	/* VUL_CM2: Mic >2CH - I170~I185 (PDI8~PDI15, max 16CH) */
+	{"O064", "I170 Switch", "I170"},
+	{"O065", "I171 Switch", "I171"},
+	{"O066", "I172 Switch", "I172"},
+	{"O067", "I173 Switch", "I173"},
+	{"O068", "I174 Switch", "I174"},
+	{"O069", "I175 Switch", "I175"},
+	{"O070", "I176 Switch", "I176"},
+	{"O071", "I177 Switch", "I177"},
+	{"O072", "I178 Switch", "I178"},
+	{"O073", "I179 Switch", "I179"},
+	{"O074", "I180 Switch", "I180"},
+	{"O075", "I181 Switch", "I181"},
+	{"O076", "I182 Switch", "I182"},
+	{"O077", "I183 Switch", "I183"},
+	{"O078", "I184 Switch", "I184"},
+	{"O079", "I185 Switch", "I185"},
+
+	/* UL4: BRA RX SDW0 - I186/I187 exclusive */
+	{"O026", "I186 Switch", "I186"},
+	{"O027", "I187 Switch", "I187"},
+};
-- 
2.45.2

