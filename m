Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.61.82.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796981328;
	b=0YIGEDe+fxeY68WZqC3Y5k5cWgg1jPT2lcJBYy6UfZXjF2mzxPXFyL6NoPkP/6kOHFvD
	 0r+JmhF4jNao9A5bcRjHf4Nl6CkQuPA2+IFXkHnFY4a+Rrnq8ugnjtHzpm7b3ZcJwC0u9
	 Z5eQuwkvqJ+dqFrDgmUFQUQtZDktFzXbivebSZ6MFmR5An/MpGJ09Tyic8lIoMN6SMmku
	 nV+ZcgObptyOwyl+iGsON+IW65SLv5yXqouGVDkSycsEqTQWwLiVWS6d4B733aVKX1y8P
	 tJKj9F0BJy71qDSh/breveon9PhT1hNo+vqW+Fg+zIp+1MuwlOZczLLQDHXhEMrutBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796981328;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-CACHE:X-CID-P-RULE:
	 X-CID-O-INFO:X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:
	 X-UUID:Received:Received:Received:From:To:CC:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-MTK;
	bh=z2dvLnwoldpzSzo/XbMW/zXI8uzORBfRrsI5RPoAhjk=;
	b=DuFNcs0it5nq3LTyk1L8NjbZFloUEQ9uLpM4Kfbj1omqyBR3K8lH6/9wcIqdGpxbYJJm
	 JrTuXcSUppwfCUKgKwf/HxmEttY3j2Zbw7aO14Pdf8VXPP1a41lE3S6b/tbGkcPWuWY3V
	 cBmztiqFF3hMhthiN0WzoKhBFg2jpJGiki25KSLwDD1M4Qx1DhhPkQaf3lGgYLm9JdG3D
	 zREl7wMfNjI7KXOaT9kQFGEzX6VWHtKZhLy7mtOMhzWV5hislh8IFwOaoWyyp0/llFN35
	 gDnchkIF8Zv3VvyI/hFTzuBDYUGWz4BDUIdHfaT/Eg49AFSmRNKQxQoViJN005mX+Iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=qAj2gEuO;
	arc=none smtp.remote-ip=210.61.82.184
Received: from mailgw02.mediatek.com (unknown [210.61.82.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38894606A334;
	Fri, 11 Dec 2026 09:28:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38894606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=qAj2gEuO
X-UUID: 40c68cfcf54511f1a7aecdb2598be72c-20261211
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From; bh=z2dvLnwoldpzSzo/XbMW/zXI8uzORBfRrsI5RPoAhjk=;
	b=qAj2gEuOF0Pr2w1ikQcGQkRFsa746mycT4TTvkoOyfPRHemQYwbdpGpKx3HgcUoNL1NbiAG3gE11Mr1GRVs5tQQQksMkscrsqWgPpTwuIyQ4ad5TsWSlS4mNHxtJsfRt9pw9nztW5slWC7VaKBouUwkZU3eXU/Ieroqjs5MW5Q0=;
X-CID-CACHE: Type:Local,Time:202612111632+08,HitQuantity:2
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:eff0d0ba-d36d-4269-b026-faae09aafe90,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:05b5ad65-4590-48ff-b272-d50ba242e6dc,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|836|865|888|898,TC:-5,Content:0|15|5
	0|99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,BEC:nil,COL
	:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 40c68cfcf54511f1a7aecdb2598be72c-20261211
Received: from mtkmbs11n1.mediatek.inc [(172.21.101.185)] by mailgw02.mediatek.com
	(envelope-from <trevor.wu@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 2141166672; Fri, 11 Dec 2026 17:28:41 +0800
Received: from mtkmbs11n2.mediatek.inc (172.21.101.187) by
 MTKMBS14N1.mediatek.inc (172.21.101.75) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 11 Dec 2026 17:28:40 +0800
Received: from mtksitap99.mediatek.inc (10.233.130.16) by
 mtkmbs11n2.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Fri, 11 Dec 2026 17:28:40 +0800
From: Trevor Wu <trevor.wu@mediatek.com>
To: Vinod Koul <vkoul@kernel.org>, Bard Liao
	<yung-chuan.liao@linux.intel.com>, Pierre-Louis Bossart
	<pierre-louis.bossart@linux.dev>, Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
CC: <linux-kernel@vger.kernel.org>, <linux-sound@vger.kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <linux-mediatek@lists.infradead.org>,
	Trevor Wu <trevor.wu@mediatek.com>, Weiyi Hsieh <weiyi.hsieh@mediatek.com>,
	David Cemin <dcemin@nvidia.com>
Subject: [PATCH 09/12] soundwire: mediatek: add ASoC DAI operations
Date: Fri, 11 Dec 2026 17:27:43 +0800
Message-ID: <20261211092750.47819-10-trevor.wu@mediatek.com>
X-Mailer: git-send-email 2.45.2
In-Reply-To: <20261211092750.47819-1-trevor.wu@mediatek.com>
References: <20261211092750.47819-1-trevor.wu@mediatek.com>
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

Add the DAI operations that connect ASoC PCM streams to the SoundWire
data ports: the stream handling, hw_params, hw_free, prepare and
trigger.

The manager only supports an even number of channels, so pad the
channel count of the master port to the next even number. The
peripherals keep their real channel count.

Co-developed-by: David Cemin <dcemin@nvidia.com>
Signed-off-by: David Cemin <dcemin@nvidia.com>
Signed-off-by: Trevor Wu <trevor.wu@mediatek.com>
---
 drivers/soundwire/mediatek/mtk-sdw.c | 294 +++++++++++++++++++++++++++
 drivers/soundwire/mediatek/mtk-sdw.h |  22 ++
 2 files changed, 316 insertions(+)

diff --git a/drivers/soundwire/mediatek/mtk-sdw.c b/drivers/soundwire/mediatek/mtk-sdw.c
index c233fa149bd8..a0facee681e2 100644
--- a/drivers/soundwire/mediatek/mtk-sdw.c
+++ b/drivers/soundwire/mediatek/mtk-sdw.c
@@ -10,11 +10,15 @@
 #include <linux/platform_device.h>
 #include <linux/property.h>
 #include <linux/soundwire/sdw.h>
+#include <sound/pcm.h>
+#include <sound/pcm_params.h>
 #include <sound/soc.h>
 #include <sound/soc-acpi.h>
+#include <sound/soc-dai.h>
 #include "mtk-sdw.h"
 #include "mtk-sdw-clk.h"
 #include "mtk-sdw-mach.h"
+#include "mtk-sdw-top.h"
 #include "bus.h"
 
 static int mtk_sdw_parse_dp_allocation(struct mtk_sdw *mst, int idx,
@@ -87,6 +91,296 @@ static int mtk_sdw_parse_link_subprops(struct mtk_sdw *mst, int idx)
 	return ret;
 }
 
+/* =======================================================================
+ * ASoC DAI layer  (ALSA <-> SoundWire stream binding)
+ * =======================================================================
+ */
+
+static int mtk_sdw_set_sdw_stream(struct snd_soc_dai *dai, void *stream,
+				  int direction)
+{
+	struct mtk_sdw *mst = snd_soc_dai_get_drvdata(dai);
+
+	mst->dais[dai->id].sruntime = stream;
+	return 0;
+}
+
+static void *mtk_sdw_get_sdw_stream(struct snd_soc_dai *dai, int direction)
+{
+	struct mtk_sdw *mst = snd_soc_dai_get_drvdata(dai);
+
+	return mst->dais[dai->id].sruntime;
+}
+
+static void mtk_sdw_dai_release_params(struct mtk_sdw *mst,
+				       struct mtk_sdw_dai *mdai)
+{
+	int i;
+
+	for (i = 0; i < mdai->pdi_count; i++)
+		mtk_sdw_clear_pdi_settings(&mdai->link->core,
+					   &mdai->pdi_params[i]);
+	mdai->pdi_count = 0;
+	mtk_sdw_clear_stream_ctx(&mdai->link->core, mdai->sruntime);
+
+	if (mdai->top_stream.group_sync_id > 0)
+		mtk_sdw_top_group_sync_release(&mst->top,
+					       mdai->top_stream.group_sync_id);
+	memset(&mdai->top_stream, 0, sizeof(mdai->top_stream));
+	memset(mdai->top_pdi_params, 0, sizeof(mdai->top_pdi_params));
+}
+
+static int mtk_sdw_dai_hw_params(struct snd_pcm_substream *substream,
+				 struct snd_pcm_hw_params *params,
+				 struct snd_soc_dai *dai)
+{
+	struct mtk_sdw *mst = snd_soc_dai_get_drvdata(dai);
+	struct mtk_sdw_dai *mdai = &mst->dais[dai->id];
+	struct sdw_stream_config sconfig = { 0 };
+	struct sdw_port_config pconfig = { 0 };
+	struct mtk_sdw_port_params mtk_port_param = { 0 };
+	struct mtk_sdw_top_pdi_params *top_params;
+	int dir, ret, i, fs;
+	unsigned long pdis;
+	unsigned int pdi;
+	unsigned int channels = params_channels(params);
+	struct mtk_sdw_stream_ctx ctx = {
+		.stream = mdai->sruntime,
+		.pcm_ch = channels,
+	};
+	unsigned int rate = params_rate(params);
+	unsigned int pdi_count;
+	unsigned int ch_per_pdi = SDW_DEFAULT_CH_PER_PDI;
+	unsigned int tmp = 0;
+	unsigned int group_sync_config = 0;
+	unsigned int pdi_begin;
+	unsigned int last_pdi;
+
+	mdai->suspended = false;
+	if (substream->stream == SNDRV_PCM_STREAM_CAPTURE)
+		dir = SDW_DATA_DIR_RX;
+	else
+		dir = SDW_DATA_DIR_TX;
+
+	fs = mtk_sdw_derive_fs_mode(mst, rate);
+	if (fs < 0)
+		return fs;
+
+	pdis = (mdai->port_num < MTK_SDW_MAX_DP) ?
+		mst->dp_pdi_mask[mdai->port_num] : 0;
+	for_each_set_bit(pdi, &pdis, MTK_SDW_MAX_DP) {
+		if (substream->stream == SNDRV_PCM_STREAM_CAPTURE)
+			dev_dbg(dai->dev, "DP%u -> PDI%u\n",
+				mdai->port_num, pdi);
+		else
+			dev_dbg(dai->dev, "DP%u <- PDI%u\n",
+				mdai->port_num, pdi);
+		if (tmp++) {
+			if (pdi != last_pdi + 1) {
+				dev_dbg(dai->dev,
+					"unexpected last PDI %u, PDI%u\n",
+					last_pdi, pdi);
+				return -EINVAL;
+			}
+		} else {
+			pdi_begin = pdi;
+		}
+		last_pdi = pdi;
+	}
+
+	pdi_count = (channels + ch_per_pdi - 1) / ch_per_pdi;
+	if (pdi_count > SDW_PDI_CONFIG_NUM) {
+		dev_err(dai->dev, "too many PDIs %u for %u channels\n",
+			pdi_count, channels);
+		return -EINVAL;
+	}
+
+	if (tmp != pdi_count) {
+		dev_err(dai->dev, "pdi mask 0x%lx doesn't match channel %u",
+			pdis, channels);
+		return -EINVAL;
+	}
+
+	/*
+	 * ALSA allows HW_PARAMS again from SETUP or PREPARED without an
+	 * intervening HW_FREE: drop the previous call's group sync
+	 * reference and PDI state so nothing leaks or is released twice.
+	 */
+	mtk_sdw_dai_release_params(mst, mdai);
+
+	if (pdi_count > 1) {
+		ret = mtk_sdw_top_group_sync_acquire(&mst->top,
+						     dir == SDW_DATA_DIR_TX);
+		if (ret <= 0)
+			return -EINVAL;
+		mdai->top_stream.group_sync_id = ret;
+
+		ret = mtk_sdw_top_group_sync_config_get(&mst->top,
+							mdai->top_stream.group_sync_id,
+							&group_sync_config);
+		if (ret < 0)
+			goto err_release;
+
+		mdai->top_stream.use_group_sync = true;
+	}
+
+	/* update pdi_params */
+	mdai->pdi_count = pdi_count;
+	mdai->top_stream.need_enable_delay = true;
+	for (i = 0; i < pdi_count; i++) {
+		mdai->pdi_params[i].pdi_num = pdi_begin++;
+		mdai->pdi_params[i].port_num = mdai->port_num;
+		mdai->pdi_params[i].ch_mask = (1 << (i * ch_per_pdi)) |
+			(1 << (i * ch_per_pdi + 1));
+
+		top_params = &mdai->top_pdi_params[i];
+		top_params->group_sync = group_sync_config;
+		top_params->bra_slave = 0;
+		top_params->bra_mode = 0;
+		top_params->bra_eop = (top_params->bra_mode != 0) ? 1 : 0;
+		top_params->dmic_1xen = 0;
+		top_params->pdm_one_wire = 0;
+		top_params->pdm_mode = 0;
+		top_params->clock = IS_48K_RATE_DOMAIN(rate) ? 1 : 0;
+		top_params->pdm2pcm = 0;
+		top_params->sdw_ip_sel = mdai->link->ip_idx;
+		top_params->domain = MTK_SDW_APLL_CLK_DOMAIN;
+		top_params->fs = (u32)fs;
+
+		if (top_params->bra_mode != 0 && top_params->bra_slave != 0)
+			mdai->top_stream.need_enable_delay = false;
+	}
+
+	pconfig.num = mdai->port_num;
+	/* the manager only supports an even number of channels: mono uses CHANNELEN 0x3 */
+	pconfig.ch_mask = GENMASK(round_up(channels, 2) - 1, 0);
+
+	sconfig.frame_rate = rate;
+	/* an even count reserves the right bandwidth, mirror mode is redone in compute_params */
+	sconfig.ch_count = round_up(channels, 2);
+	sconfig.bps = snd_pcm_format_width(params_format(params));
+	sconfig.direction = dir;
+	sconfig.type = SDW_STREAM_PCM;
+
+	mtk_port_param.port_num = pconfig.num;
+	mtk_port_param.bpt_payload_type = 0;
+	mtk_port_param.bpt_en = true;
+	mtk_sdw_configure_port_params(&mdai->link->core, &mtk_port_param, dir);
+
+	for (i = 0; i < mdai->pdi_count; i++) {
+		top_params = &mdai->top_pdi_params[i];
+		mtk_sdw_top_configure_pdi(&mst->top, mdai->pdi_params[i].pdi_num,
+					  top_params);
+		mtk_sdw_configure_pdi_params(&mdai->link->core,
+					     &mdai->pdi_params[i]);
+		mtk_sdw_clear_pdi_fifo(&mdai->link->core,
+				       &mdai->pdi_params[i]);
+	}
+
+	mtk_sdw_set_stream_ctx(&mdai->link->core, &ctx);
+
+	ret = sdw_stream_add_master(&mdai->link->core.bus, &sconfig, &pconfig,
+				    1, mdai->sruntime);
+	if (ret)
+		goto err_release;
+
+	return 0;
+
+err_release:
+	mtk_sdw_dai_release_params(mst, mdai);
+	return ret;
+}
+
+static int mtk_sdw_dai_hw_free(struct snd_pcm_substream *substream,
+			       struct snd_soc_dai *dai)
+{
+	struct mtk_sdw *mst = snd_soc_dai_get_drvdata(dai);
+	struct mtk_sdw_dai *mdai = &mst->dais[dai->id];
+	int ret;
+
+	ret = sdw_stream_remove_master(&mdai->link->core.bus, mdai->sruntime);
+	if (ret < 0)
+		dev_err(dai->dev, "remove manager from stream %s failed: %d\n",
+			mdai->sruntime->name, ret);
+
+	mdai->suspended = false;
+	mtk_sdw_dai_release_params(mst, mdai);
+	return ret;
+}
+
+static int mtk_sdw_dai_prepare(struct snd_pcm_substream *substream,
+			       struct snd_soc_dai *dai)
+{
+	struct mtk_sdw *mst = snd_soc_dai_get_drvdata(dai);
+	struct mtk_sdw_dai *mdai = &mst->dais[dai->id];
+	struct mtk_sdw_port_params mtk_port_param = { 0 };
+	int i, dir;
+
+	if (mdai->suspended) {
+		mdai->suspended = false;
+
+		if (substream->stream == SNDRV_PCM_STREAM_CAPTURE)
+			dir = SDW_DATA_DIR_RX;
+		else
+			dir = SDW_DATA_DIR_TX;
+
+		mtk_port_param.port_num = mdai->port_num;
+		mtk_port_param.bpt_payload_type = 0;
+		mtk_port_param.bpt_en = true;
+		mtk_sdw_configure_port_params(&mdai->link->core,
+					      &mtk_port_param, dir);
+
+		for (i = 0; i < mdai->pdi_count; i++) {
+			mtk_sdw_configure_pdi_params(&mdai->link->core,
+						     &mdai->pdi_params[i]);
+		}
+	}
+
+	for (i = 0; i < mdai->pdi_count; i++) {
+		mtk_sdw_clear_pdi_fifo(&mdai->link->core,
+				       &mdai->pdi_params[i]);
+	}
+
+	return 0;
+}
+
+/* configure top stream here, it is called before dai_link ops */
+static int mtk_sdw_dai_trigger(struct snd_pcm_substream *substream, int cmd,
+			       struct snd_soc_dai *dai)
+{
+	struct mtk_sdw *mst = snd_soc_dai_get_drvdata(dai);
+	struct mtk_sdw_dai *mdai = &mst->dais[dai->id];
+
+	switch (cmd) {
+	case SNDRV_PCM_TRIGGER_START:
+	case SNDRV_PCM_TRIGGER_RESUME:
+	case SNDRV_PCM_TRIGGER_PAUSE_RELEASE:
+		return mtk_sdw_top_enable_stream(&mst->top, &mdai->top_stream,
+						 mdai->top_pdi_params,
+						 mdai->pdi_params,
+						 mdai->pdi_count);
+	case SNDRV_PCM_TRIGGER_SUSPEND:
+		mdai->suspended = true;
+		fallthrough;
+	case SNDRV_PCM_TRIGGER_STOP:
+	case SNDRV_PCM_TRIGGER_PAUSE_PUSH:
+		return mtk_sdw_top_disable_stream(&mst->top, &mdai->top_stream,
+						  mdai->pdi_params,
+						  mdai->pdi_count);
+	default:
+		return -EINVAL;
+	}
+}
+
+static const struct snd_soc_dai_ops mtk_sdw_dai_ops = {
+	.hw_params = mtk_sdw_dai_hw_params,
+	.hw_free = mtk_sdw_dai_hw_free,
+	.prepare = mtk_sdw_dai_prepare,
+	.trigger = mtk_sdw_dai_trigger,
+	.set_stream = mtk_sdw_set_sdw_stream,
+	.get_stream = mtk_sdw_get_sdw_stream,
+};
+
 /* =======================================================================
  * Per-IP bring-up
  * =======================================================================
diff --git a/drivers/soundwire/mediatek/mtk-sdw.h b/drivers/soundwire/mediatek/mtk-sdw.h
index 447586abb78f..7ccb3101d234 100644
--- a/drivers/soundwire/mediatek/mtk-sdw.h
+++ b/drivers/soundwire/mediatek/mtk-sdw.h
@@ -8,6 +8,28 @@
 #ifndef __MTK_SDW_H
 #define __MTK_SDW_H
 
+#include "mtk-sdw-common.h"
+
+enum mtk_sdw_clk_domain {
+	MTK_SDW_HOPPING_CLK_DOMAIN = 0,
+	MTK_SDW_APLL_CLK_DOMAIN = 1,
+};
+
+#define IS_48K_RATE_DOMAIN(x) (((x) % 8000) == 0)
+
+#define SDW_DEFAULT_CH_PER_PDI 2
+
 #define SDW_DEFAULT_MCLK_CLK_FREQ       (24576000)
 
+struct mtk_sdw_dai {
+	struct mtk_sdw_link *link;
+	unsigned int port_num;
+	struct sdw_stream_runtime *sruntime;
+	unsigned int pdi_count;
+	struct mtk_sdw_pdi_params pdi_params[SDW_PDI_CONFIG_NUM];
+	struct mtk_sdw_top_pdi_params top_pdi_params[SDW_PDI_CONFIG_NUM];
+	struct mtk_sdw_top_stream top_stream;
+	bool suspended;
+};
+
 #endif /* __MTK_SDW_H */
-- 
2.45.2

