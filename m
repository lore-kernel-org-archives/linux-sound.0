Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798760375;
	b=bEiwwD+hb2ihb19bPh4nbqN77KduYiYhPpbU/nu1xsiREQ7MId1sy6aSUprZfmk5L3Fz
	 LPyRkFVtdxtjB63Li6YIQGF1a8JXVYb/SAwrXEv0dm8dupOHJe39T7ZZ+SPBRtCPWnJul
	 qqHrptb32QW213dBd7ufhhHLBZx9PXbnkGnNcRd2pjBc2sNZIR5qJtb/O7kNqZWGXFW4K
	 Idv2dnL5Jvt9iFS0m31PtghCUbp1aXKO2+Ez22snPixGwUpDrctTZ33X5mbDzOkmdolwN
	 gMhRokpuqF4HprZpCzZRcheNv8wY6eRhBdasfhjtSmn+TrIBC/rEagW+rh4AgGvD9kQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798760375;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=lvhWBjtrRZVjZ7gZkseITOjJJWX9CiAZVSGGPqrtsxo=;
	b=mUxPLG76nh3en3evRtTrvYWg+7NBiaymDSPGBM9luicPzJPHtdT1PGna6Z4BQn/ICBlP
	 OoV+F+U7SMNdIedxAlySL0tCeikXdNKRXsxsAcHP1/KUf8zDAlYeiZYOq3f2O5H9ODqvl
	 6RqIPZs2IUuyj8mirPWQG1lo3SJlSFGptNHL0pZPKguPVHJhgkSin0OuV6ZWVim54HGF7
	 cllQsjhsfrCDppIi+vodZWKc8tcnXwCws8k4Yrn4L9YRSfOimj3nvizxjP6IxRH5qjKVp
	 pMFQeayU/gkZNpyOzNaoG45FBaUN/b+B8R2mh6c3yJOEwcjYdm0qCTDGbFQpGhEPzSw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YXPJ0ago;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A0C0606A68A;
	Thu, 31 Dec 2026 23:39:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YXPJ0ago
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798760375;
	b=QWhwhwHmLcrti/birPL1gp8IabHqNDLjfTXr0yJDzCWIOGBdbJzXwVnvCXA/ZCG2hH+X
	 oVqmUVTigv/XFpoK8EHAGCBNWN/tZlbTFszWnBbT3BXBkoMc3Thh6lYnyDpr+2hGK5sG8
	 MNd5wSgwoxgRGGHiSHWFqfqLGBIQ5bJM/eSaboy4CGJ+6kkWOtFHXL9fgFKAJjY0130Qt
	 T3XUIi1CLpAnm7nPj1wge/4TXG59khCBQW8Qb0o7wyZthrv9CYeuZxuGI+l+sFlxT0HWY
	 oznwxNfYIEftlJigWwTfYwO5G1klxKDlPyfXgfsZSxSiPqXXbmBwM7JmZiEZX6I/nyQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798760375;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=lvhWBjtrRZVjZ7gZkseITOjJJWX9CiAZVSGGPqrtsxo=;
	b=Ecg3ujm2zSiFuIkUwK4FGsF5aJZWQxoRPFA8QMfiFVtKXOjIt43U187UJ2o6ktVg45Yc
	 SfXm8+QBW4gX0yfOgVcufgkZ2OvdOnna6DmzWA5uEhYu1OiK/NGCNWRABU+yI9v1oPYpu
	 faU37tIPaoK9v3jLRqnfzMektEVa/3WEInlKJwts1567RZsXesTdWwogZhwA1lwvAGi2F
	 9K+Lui9Z5y2p5/kudMeA5JkKuq9fHNW5ToxtSAkPOgyR8xu+8rpHJhbuoig9cJX2MQMmo
	 tnuGu9zPujEQMduclARN5gOcsGQ1YKWse9VCxGqgDzxnhTY+RTfBHb6oGfV2THEczFQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6061E1F000CA;
	Thu, 31 Dec 2026 23:39:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798760375;
	bh=lvhWBjtrRZVjZ7gZkseITOjJJWX9CiAZVSGGPqrtsxo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=YXPJ0ago8/zSNbCC1hf7/HdHX/06Uml07YwniEm3h8AQXUoB3xhHL0OSzg8zokhY0
	 LwIj/u4jcDxqPYIcub9AhjOSJn4r75YKjlpznJkD3KzLn99dwRoY/kd8g5P52QbxS1
	 G6IESRuaErrQSkAD9OIftqcO7rGiyu90A0m2vQXCmZ5bcjkr69jQkc/812WczSifaC
	 U4/iDQxFv4uzwBoicqHCykaCWpId7JdrNLPj85oaNs/94LAyY0mkLfSV7zEcpT/X3W
	 3q3WuBL8vHNy6V5rBeVKo31ccGIaC83P0qndOYOTm5matTphCwriEvjqHfZ2J9CHJ0
	 uvNnAUr9DEBTA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E33C454F27;
	Thu, 31 Dec 2026 23:39:33 +0000 (UTC)
From: Aaron Kling via B4 Relay <devnull+webgeek1234.gmail.com@kernel.org>
Date: Thu, 31 Dec 2026 17:39:28 -0600
Subject: [PATCH v2 2/6] ASoC: codecs: aw88166: add TDM support
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261231-aw88166-cleanup-v2-2-b968f5d8a411@gmail.com>
References: <20261231-aw88166-cleanup-v2-0-b968f5d8a411@gmail.com>
In-Reply-To: <20261231-aw88166-cleanup-v2-0-b968f5d8a411@gmail.com>
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Weidong Wang <wangweidong.a@awinic.com>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Val Packett <val@packett.cool>, Aaron Kling <webgeek1234@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798760372; l=9127;
 i=webgeek1234@gmail.com; s=20250217; h=from:subject:message-id;
 bh=Sny1WmOfzZPOYe6OAxjRGRU9aLVidjOP6TS6uxfpWeg=;
 b=n9MaRxm80tKiAs/jE5a840nCnWfQxbRyZfuw7sNzR4WkFVUjcpKYlqFpfBQugPEvNF5bQXAjz
 uYETyTU2z3VDjwV4Adz7KDN3LXm70/frvlq1PU3zGDde1NVdtGcM8Fb
X-Developer-Key: i=webgeek1234@gmail.com; a=ed25519;
 pk=TQwd6q26txw7bkK7B8qtI/kcAohZc7bHHGSD7domdrU=
X-Endpoint-Received: by B4 Relay for webgeek1234@gmail.com/20250217 with
 auth_id=342
X-Original-From: Aaron Kling <webgeek1234@gmail.com>
Reply-To: webgeek1234@gmail.com
Content-Transfer-Encoding: 7bit

From: Aaron Kling <webgeek1234@gmail.com>

This amp supports TDM mode, so implement the set_tdm_slot operation to
let the SoC driver configure the TDM slot number, width, and masks.

Based-on: https://lore.kernel.org/linux-sound/20260529200550.529719-3-val@packett.cool/
Based-on-patch-by: Val Packett <val@packett.cool>
Signed-off-by: Aaron Kling <webgeek1234@gmail.com>
---
 sound/soc/codecs/aw88166.c | 123 ++++++++++++++++++++++++++++++++++++++++++++-
 sound/soc/codecs/aw88166.h |  50 ++++++++++++++++++
 2 files changed, 171 insertions(+), 2 deletions(-)

diff --git a/sound/soc/codecs/aw88166.c b/sound/soc/codecs/aw88166.c
index cc745007e0768..2747f69cdcd79 100644
--- a/sound/soc/codecs/aw88166.c
+++ b/sound/soc/codecs/aw88166.c
@@ -7,6 +7,7 @@
 // Author: Weidong Wang <wangweidong.a@awinic.com>
 //
 
+#include <linux/bitops.h>
 #include <linux/cleanup.h>
 #include <linux/crc32.h>
 #include <linux/firmware.h>
@@ -39,8 +40,14 @@ struct aw88166 {
 	unsigned int fs_value;
 	unsigned int bck_value;
 	unsigned int bck_inv_value;
+	unsigned int tdm_bck_value;
 	unsigned int md_value;
 
+	unsigned int slot_num_value;
+	unsigned int tx_slotvld_mask;
+	unsigned int rxl_slotvld_mask;
+	unsigned int rxr_slotvld_mask;
+
 	bool phase_sync;
 };
 
@@ -126,11 +133,35 @@ static int aw88166_dev_check_pll(struct aw_device *aw_dev)
 	return -EPERM;
 }
 
-static int aw88166_dev_configure_syspll(struct aw88166 *aw88261)
+static int aw88166_dev_configure_syspll(struct aw88166 *aw88166)
 {
 	struct aw_device *aw_dev = aw88166->aw_pa;
 	int ret;
 
+	/* Configure TDM slots (I2S is represented as no slots) */
+	ret = regmap_update_bits(aw_dev->regmap, AW88166_I2SCTRL2_REG,
+			~AW88166_SLOT_NUM_MASK, aw88166->slot_num_value);
+	if (ret)
+		return ret;
+
+	ret = regmap_update_bits(aw_dev->regmap, AW88166_I2SCTRL2_REG,
+			~AW88166_I2S_TX_SLOTVLD_MASK,
+			aw88166->tx_slotvld_mask);
+	if (ret)
+		return ret;
+
+	ret = regmap_update_bits(aw_dev->regmap, AW88166_I2SCTRL2_REG,
+			~AW88166_I2S_RXL_SLOTVLD_MASK,
+			aw88166->rxl_slotvld_mask);
+	if (ret)
+		return ret;
+
+	ret = regmap_update_bits(aw_dev->regmap, AW88166_I2SCTRL2_REG,
+			~AW88166_I2S_RXR_SLOTVLD_MASK,
+			aw88166->rxr_slotvld_mask);
+	if (ret)
+		return ret;
+
 	/* PLL divider must be used for 8/16/32 kHz modes */
 	ret = regmap_update_bits(aw_dev->regmap, AW88166_PLLCTRL1_REG,
 			~AW88166_CCO_MUX_MASK, aw88166->cco_mux_value);
@@ -145,7 +176,9 @@ static int aw88166_dev_configure_syspll(struct aw88166 *aw88261)
 
 	/* The bit clock (BCK) defines the length of a frame */
 	ret = regmap_update_bits(aw_dev->regmap, AW88166_I2SCTRL1_REG,
-			~AW88166_I2SBCK_MASK, aw88166->bck_value);
+			~AW88166_I2SBCK_MASK,
+			(aw88166->tdm_bck_value != AW88166_TDM_BCK_UNSET)
+			? aw88166->tdm_bck_value : aw88166->bck_value);
 	if (ret)
 		return ret;
 
@@ -1265,9 +1298,11 @@ static int aw88166_set_fmt(struct snd_soc_dai *dai, unsigned int fmt)
 
 	switch (fmt & SND_SOC_DAIFMT_FORMAT_MASK) {
 	case SND_SOC_DAIFMT_I2S:
+	case SND_SOC_DAIFMT_DSP_A:
 		aw88166->md_value = AW88166_I2SMD_PHILIPS_STANDARD_VALUE;
 		break;
 	case SND_SOC_DAIFMT_MSB:
+	case SND_SOC_DAIFMT_DSP_B:
 		aw88166->md_value = AW88166_I2SMD_MSB_JUSTIFIED_VALUE;
 		break;
 	case SND_SOC_DAIFMT_LSB:
@@ -1374,9 +1409,90 @@ static int aw88166_hw_params(struct snd_pcm_substream *substream,
 	return 0;
 }
 
+static int aw88166_set_tdm_slot(struct snd_soc_dai *dai,
+	unsigned int tx_mask, unsigned int rx_mask, int slots, int slot_width)
+{
+	struct snd_soc_component *component = dai->component;
+	struct aw88166 *aw88166 = snd_soc_component_get_drvdata(component);
+	int chan;
+
+	switch (slots) {
+	case 0:
+		/* Just reset everything TDM related to I2S values */
+		aw88166->slot_num_value = AW88166_SLOT_NUM_I2S_MODE_VALUE;
+		aw88166->tdm_bck_value = AW88166_TDM_BCK_UNSET;
+		aw88166->tx_slotvld_mask = 0 << AW88166_I2S_TX_SLOTVLD_START_BIT;
+		aw88166->rxl_slotvld_mask = 0 << AW88166_I2S_RXL_SLOTVLD_START_BIT;
+		aw88166->rxr_slotvld_mask = 1 << AW88166_I2S_RXR_SLOTVLD_START_BIT;
+		return 0;
+	case 1:
+		aw88166->slot_num_value = AW88166_SLOT_NUM_TDM1S_VALUE;
+		break;
+	case 2:
+		aw88166->slot_num_value = AW88166_SLOT_NUM_TDM2S_VALUE;
+		break;
+	case 4:
+		aw88166->slot_num_value = AW88166_SLOT_NUM_TDM4S_VALUE;
+		break;
+	case 6:
+		aw88166->slot_num_value = AW88166_SLOT_NUM_TDM6S_VALUE;
+		break;
+	case 8:
+		aw88166->slot_num_value = AW88166_SLOT_NUM_TDM8S_VALUE;
+		break;
+	case 16:
+		aw88166->slot_num_value = AW88166_SLOT_NUM_TDM16S_VALUE;
+		break;
+	default:
+		dev_err(aw88166->aw_pa->dev, "unsupported slot count %d\n", slots);
+		return -EINVAL;
+	}
+
+	switch (slot_width) {
+	case 16:
+		aw88166->tdm_bck_value = AW88166_I2SBCK_32FS_VALUE;
+		break;
+	case 20:
+	case 24:
+		aw88166->tdm_bck_value = AW88166_I2SBCK_48FS_VALUE;
+		break;
+	case 32:
+		aw88166->tdm_bck_value = AW88166_I2SBCK_64FS_VALUE;
+		break;
+	default:
+		dev_err(aw88166->aw_pa->dev, "unsupported slot width %d\n",
+			slot_width);
+		return -EINVAL;
+	}
+
+	if (tx_mask != 0) {
+		if ((chan = __ffs(tx_mask)) > 16)
+			return -EINVAL;
+
+		aw88166->tx_slotvld_mask = chan << AW88166_I2S_TX_SLOTVLD_START_BIT;
+	}
+
+	if (rx_mask != 0) {
+		if ((chan = __ffs(rx_mask)) > 16)
+			return -EINVAL;
+
+		aw88166->rxl_slotvld_mask = chan << AW88166_I2S_RXL_SLOTVLD_START_BIT;
+	}
+
+	if ((rx_mask & ~BIT(chan)) != 0) {
+		if ((chan = __ffs(rx_mask & ~BIT(chan))) > 16)
+			return -EINVAL;
+
+		aw88166->rxr_slotvld_mask = chan << AW88166_I2S_RXR_SLOTVLD_START_BIT;
+	}
+
+	return 0;
+}
+
 static const struct snd_soc_dai_ops aw88166_dai_ops = {
 	.set_fmt = aw88166_set_fmt,
 	.hw_params = aw88166_hw_params,
+	.set_tdm_slot = aw88166_set_tdm_slot,
 };
 
 static struct snd_soc_dai_driver aw88166_dai[] = {
@@ -1905,12 +2021,15 @@ static int aw88166_i2c_probe(struct i2c_client *i2c)
 		return -ENOMEM;
 
 	/* set defaults */
+	aw88166->slot_num_value = AW88166_SLOT_NUM_I2S_MODE_VALUE;
 	aw88166->sr_value = AW88166_I2SSR_48KHZ_VALUE;
 	aw88166->cco_mux_value = AW88166_CCO_MUX_BYPASS_VALUE;
 	aw88166->fs_value = AW88166_I2SFS_24_BITS_VALUE;
 	aw88166->bck_value = AW88166_I2SBCK_64FS_VALUE;
 	aw88166->bck_inv_value = AW88166_BCKINV_NOT_INVERT_VALUE;
+	aw88166->tdm_bck_value = AW88166_TDM_BCK_UNSET;
 	aw88166->md_value = AW88166_I2SMD_PHILIPS_STANDARD_VALUE;
+	aw88166->rxr_slotvld_mask = 1 << AW88166_I2S_RXR_SLOTVLD_START_BIT;
 
 	mutex_init(&aw88166->lock);
 
diff --git a/sound/soc/codecs/aw88166.h b/sound/soc/codecs/aw88166.h
index 0aa92b3b6c3b8..377a733447e70 100644
--- a/sound/soc/codecs/aw88166.h
+++ b/sound/soc/codecs/aw88166.h
@@ -437,6 +437,8 @@
 #define AW88166_I2SBCK_64FS_VALUE	\
 	(AW88166_I2SBCK_64FS << AW88166_I2SBCK_START_BIT)
 
+#define AW88166_TDM_BCK_UNSET			UINT_MAX
+
 #define AW88166_I2SSR_START_BIT			(0)
 #define AW88166_I2SSR_BITS_LEN			(4)
 #define AW88166_I2SSR_MASK				\
@@ -476,6 +478,54 @@
 #define AW88166_I2SSR_192KHZ_VALUE		\
 	(AW88166_I2SSR_192KHZ << AW88166_I2SSR_START_BIT)
 
+#define AW88166_SLOT_NUM_START_BIT	(12)
+#define AW88166_SLOT_NUM_BITS_LEN	(3)
+#define AW88166_SLOT_NUM_MASK	\
+	(~(((1<<AW88166_SLOT_NUM_BITS_LEN)-1) << AW88166_SLOT_NUM_START_BIT))
+
+#define AW88166_SLOT_NUM_I2S_MODE	(0)
+#define AW88166_SLOT_NUM_I2S_MODE_VALUE	\
+	(AW88166_SLOT_NUM_I2S_MODE << AW88166_SLOT_NUM_START_BIT)
+
+#define AW88166_SLOT_NUM_TDM1S	(1)
+#define AW88166_SLOT_NUM_TDM1S_VALUE	\
+	(AW88166_SLOT_NUM_TDM1S << AW88166_SLOT_NUM_START_BIT)
+
+#define AW88166_SLOT_NUM_TDM2S	(2)
+#define AW88166_SLOT_NUM_TDM2S_VALUE	\
+	(AW88166_SLOT_NUM_TDM2S << AW88166_SLOT_NUM_START_BIT)
+
+#define AW88166_SLOT_NUM_TDM4S	(3)
+#define AW88166_SLOT_NUM_TDM4S_VALUE	\
+	(AW88166_SLOT_NUM_TDM4S << AW88166_SLOT_NUM_START_BIT)
+
+#define AW88166_SLOT_NUM_TDM6S	(4)
+#define AW88166_SLOT_NUM_TDM6S_VALUE	\
+	(AW88166_SLOT_NUM_TDM6S << AW88166_SLOT_NUM_START_BIT)
+
+#define AW88166_SLOT_NUM_TDM8S	(5)
+#define AW88166_SLOT_NUM_TDM8S_VALUE	\
+	(AW88166_SLOT_NUM_TDM8S << AW88166_SLOT_NUM_START_BIT)
+
+#define AW88166_SLOT_NUM_TDM16S	(6)
+#define AW88166_SLOT_NUM_TDM16S_VALUE	\
+	(AW88166_SLOT_NUM_TDM16S << AW88166_SLOT_NUM_START_BIT)
+
+#define AW88166_I2S_TX_SLOTVLD_START_BIT	(8)
+#define AW88166_I2S_TX_SLOTVLD_BITS_LEN	(4)
+#define AW88166_I2S_TX_SLOTVLD_MASK	\
+	(~(((1<<AW88166_I2S_TX_SLOTVLD_BITS_LEN)-1) << AW88166_I2S_TX_SLOTVLD_START_BIT))
+
+#define AW88166_I2S_RXR_SLOTVLD_START_BIT	(4)
+#define AW88166_I2S_RXR_SLOTVLD_BITS_LEN	(4)
+#define AW88166_I2S_RXR_SLOTVLD_MASK	\
+	(~(((1<<AW88166_I2S_RXR_SLOTVLD_BITS_LEN)-1) << AW88166_I2S_RXR_SLOTVLD_START_BIT))
+
+#define AW88166_I2S_RXL_SLOTVLD_START_BIT	(0)
+#define AW88166_I2S_RXL_SLOTVLD_BITS_LEN	(4)
+#define AW88166_I2S_RXL_SLOTVLD_MASK	\
+	(~(((1<<AW88166_I2S_RXL_SLOTVLD_BITS_LEN)-1) << AW88166_I2S_RXL_SLOTVLD_START_BIT))
+
 #define AW88166_CCO_MUX_START_BIT	(8)
 #define AW88166_CCO_MUX_BITS_LEN	(1)
 #define AW88166_CCO_MUX_MASK		\

-- 
2.56.1


