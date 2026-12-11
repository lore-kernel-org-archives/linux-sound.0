Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=60.244.123.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796981331;
	b=v60wFrutNjXViptZfk2hi/YcAG7xHjLht1lbvX8blKkF4a5DPRR3BTyXn/FclRmrbpOu
	 UMClKmEB0TqydA5PPq1InJ1utwvgkbKR7wTzq4VNwBGATvr2z9S+65eBXQl33sf1nZyPc
	 Q/K7AEHqvlzQQZAmLXBD70VBJFemxNOGMwJ006y5WhKJ3EhK6zWNVBq9RWidXsgTtc2Zu
	 MDJGJDbPr5iIkR64VMkRESb48TlSFmD4VW42jIVD4q5gqafgWuVer/221Qyt9DliDvzvq
	 ype/MLOAjiWrQy+EOYlVQ96/dnJATNzzlWMsWaMBHMQErtKMkLN8f+lSsqL48hbEX/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796981331;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-CACHE:X-CID-P-RULE:
	 X-CID-O-INFO:X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:
	 X-UUID:Received:Received:Received:From:To:CC:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-MTK;
	bh=1s7+LBePi6mPyNT7lNuJrWZj76Wb1lHpVQTjN4rx/Js=;
	b=JeOSjvANfw37V4HZOh+DCdS8LFUB5vucnoio+T6e2pYXelirut8VFiL3lfIBkmZKiPlK
	 duGep5H9S3UC3IU9oY4I9ByU17CX/H9EmJTej8i2MAdGB+C0qzMT7y3GR/H/bvQf3Mrik
	 lY0++uyB+GZ6ko1PoOGpOOnpGBbM4j0wYt0L7Ju3y8DuYtw6y7a6iCr0Yxe1FpJxpe3UT
	 xtfnyhX+tmheIu68rh66vinzOkIrnqZE/ExY/CzC6QWLCkLDAlgbJaVEmud9WaPnRMbQ3
	 rpfQSSNu+jDFoHNA82fFV5tFRA2zkSacOrZI2TH+4fwo8ewwLnpOGUqVJvTKePSyzCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=tIg84hX1;
	arc=none smtp.remote-ip=60.244.123.138
Received: from mailgw01.mediatek.com (unknown [60.244.123.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B1C6606A6BF;
	Fri, 11 Dec 2026 09:28:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B1C6606A6BF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=tIg84hX1
X-UUID: 405ac7d8f54511f1b9cf3d4034dccee2-20261211
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From; bh=1s7+LBePi6mPyNT7lNuJrWZj76Wb1lHpVQTjN4rx/Js=;
	b=tIg84hX1B9tpL8pu4Nnd0IsuH++oXQ78l3F7oSCnocXSNAxf/EOxP1wmWZB9zYTsKUhHWC0fj+OKYQNy6z5TY87ylYujP65M03YWOiKkmXOFAThhhPkDjwIpmHN3Cl+N8PuNkayDPRiiorFpFoorl+Ic9B7+ESHtcZP82V7a+yk=;
X-CID-CACHE: Type:Local,Time:202612111632+08,HitQuantity:2
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:fd0ed813-abdd-4b7c-824a-37bf84d54920,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:9b21f59b-d9d5-464e-824c-a4a932ae5fff,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|136|836|865|888|898,TC:-5,Content:0|
	15|50|99,EDM:-3|-100,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,BE
	C:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 405ac7d8f54511f1b9cf3d4034dccee2-20261211
Received: from mtkmbs13n2.mediatek.inc [(172.21.101.108)] by mailgw01.mediatek.com
	(envelope-from <trevor.wu@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 915365920; Fri, 11 Dec 2026 17:28:40 +0800
Received: from mtkmbs11n2.mediatek.inc (172.21.101.187) by
 MTKMBS09N2.mediatek.inc (172.21.101.94) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 11 Dec 2026 17:28:39 +0800
Received: from mtksitap99.mediatek.inc (10.233.130.16) by
 mtkmbs11n2.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Fri, 11 Dec 2026 17:28:39 +0800
From: Trevor Wu <trevor.wu@mediatek.com>
To: Vinod Koul <vkoul@kernel.org>, Bard Liao
	<yung-chuan.liao@linux.intel.com>, Pierre-Louis Bossart
	<pierre-louis.bossart@linux.dev>, Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
CC: <linux-kernel@vger.kernel.org>, <linux-sound@vger.kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <linux-mediatek@lists.infradead.org>,
	Trevor Wu <trevor.wu@mediatek.com>, Weiyi Hsieh <weiyi.hsieh@mediatek.com>,
	David Cemin <dcemin@nvidia.com>
Subject: [PATCH 04/12] soundwire: mediatek: add hardware init and reset
Date: Fri, 11 Dec 2026 17:27:38 +0800
Message-ID: <20261211092750.47819-5-trevor.wu@mediatek.com>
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

Add the configuration update, clock and control setup, core and
hardware initialization, and the master operations tables that tie the
core to the SoundWire bus.

Co-developed-by: David Cemin <dcemin@nvidia.com>
Signed-off-by: David Cemin <dcemin@nvidia.com>
Signed-off-by: Trevor Wu <trevor.wu@mediatek.com>
---
 drivers/soundwire/mediatek/mtk-sdw-core.c | 128 ++++++++++++++++++++++
 drivers/soundwire/mediatek/mtk-sdw-core.h |   3 +
 2 files changed, 131 insertions(+)

diff --git a/drivers/soundwire/mediatek/mtk-sdw-core.c b/drivers/soundwire/mediatek/mtk-sdw-core.c
index e61004e3f925..4b4bed443bcc 100644
--- a/drivers/soundwire/mediatek/mtk-sdw-core.c
+++ b/drivers/soundwire/mediatek/mtk-sdw-core.c
@@ -17,6 +17,8 @@
 
 #define CORE_CMD_TIMEOUT_US   50000
 #define CORE_CMD_POLL_US      10
+#define MTK_SDW_CONFIG_UPDATE_POLL_DELAY_US   100
+#define MTK_SDW_CONFIG_UPDATE_POLL_TIMEOUT_US 2000
 
 /* ---- register helpers ---- */
 static u32 core_readl(struct mtk_sdw_core *core, u32 off)
@@ -396,6 +398,102 @@ const struct sdw_master_ops mtk_sdw_core_ops = {
 	.set_bus_conf     = mtk_sdw_set_bus_conf,
 };
 
+static int mtk_do_config_update(struct mtk_sdw_core *core)
+{
+	u32 val;
+	int ret;
+
+	core_updatel(core, MCP_CONFIGUPDATE, MCP_CONFIGUPDATE_CU,
+		     MCP_CONFIGUPDATE_CU);
+	ret = readl_poll_timeout(core->regs + MCP_CONFIGUPDATE, val,
+				 !(val & MCP_CONFIGUPDATE_CU),
+				 MTK_SDW_CONFIG_UPDATE_POLL_DELAY_US,
+				 MTK_SDW_CONFIG_UPDATE_POLL_TIMEOUT_US);
+	if (ret) {
+		dev_err(core->dev, "[%u]config update timeout\n",
+			core->bus.link_id);
+		return ret;
+	}
+	return 0;
+}
+
+static int mtk_init_clock_ctrl(struct mtk_sdw_core *core)
+{
+	struct sdw_bus *bus = &core->bus;
+	struct sdw_master_prop *prop = &bus->prop;
+	int c;
+	int r;
+	u32 val;
+
+	dev_dbg(core->dev, "[%u]mclk %d max %d row %d col %d\n",
+		bus->link_id, prop->mclk_freq, prop->max_clk_freq,
+		prop->default_row, prop->default_col);
+
+	/* Set clock divider */
+	if (bus->params.curr_dr_freq && prop->mclk_freq) {
+		u32 mclkd = (prop->mclk_freq / bus->params.curr_dr_freq);
+
+		if (mclkd > 0)
+			mclkd--;
+		core_updatel(core, MCP_CLOCKCTRL_B0, MCP_CLOCKCTRL_MCLKD,
+			     FIELD_PREP(MCP_CLOCKCTRL_MCLKD, mclkd));
+		core_updatel(core, MCP_CLOCKCTRL_B1, MCP_CLOCKCTRL_MCLKD,
+			     FIELD_PREP(MCP_CLOCKCTRL_MCLKD, mclkd));
+	}
+
+	r = sdw_find_row_index(prop->default_row);
+	c = sdw_find_col_index(prop->default_col);
+	val = FIELD_PREP(MCP_FRAMESHAPE_NC, c) |
+	      FIELD_PREP(MCP_FRAMESHAPE_NR, r);
+
+	core_updatel(core, MCP_FRAMESHAPEINIT,
+		     (MCP_FRAMESHAPE_NC | MCP_FRAMESHAPE_NR), val);
+
+	if (prop->default_frame_rate % SDW_GSYNC_HZ) {
+		dev_warn(core->dev,
+			 "[%u]FrameRate:%u not aligned with GSYNC:%d",
+			 bus->link_id, prop->default_frame_rate, SDW_GSYNC_HZ);
+	}
+
+	val = prop->default_frame_rate / SDW_GSYNC_HZ;
+	val = FIELD_PREP(MCP_SSP_CTRL_SSP_INTERVAL, val);
+
+	core_updatel(core, MCP_SSP_CTRL_B0, MCP_SSP_CTRL_SSP_INTERVAL, val);
+	core_updatel(core, MCP_SSP_CTRL_B1, MCP_SSP_CTRL_SSP_INTERVAL, val);
+
+	return 0;
+}
+
+static int mtk_init_control_setting(struct mtk_sdw_core *core)
+{
+	u32 val;
+	u32 mask;
+
+	mask = MCP_CONTROL_RST_DELAY | MCP_CONTROL_CMD_RST |
+	       MCP_CONTROL_CMD_ACCEPT_MODE;
+
+	val = FIELD_PREP(MCP_CONTROL_RST_DELAY, 1) | MCP_CONTROL_CMD_RST;
+
+	core_updatel(core, MCP_CONTROL, mask, val);
+
+	return mtk_do_config_update(core);
+}
+
+static int mtk_init_config_setting(struct mtk_sdw_core *core)
+{
+	u32 val;
+	u32 mask;
+
+	mask = MCP_CONFIG_MCR | MCP_CONFIG_OP_MODE;
+
+	val = FIELD_PREP(MCP_CONFIG_MCR, SDW_DEFAULT_MAX_CMD_RETRY) |
+	      FIELD_PREP(MCP_CONFIG_OP_MODE, SDWC_OM_NORMAL);
+
+	core_updatel(core, MCP_CONFIG, mask, val);
+
+	return mtk_do_config_update(core);
+}
+
 static void mtk_sdw_enable_master_irq(struct mtk_sdw_core *core, bool enable)
 {
 	u32 mask = MCP_INT_MST_ERR_MASK;
@@ -757,6 +855,36 @@ static int mtk_sdw_compute_params(struct sdw_bus *bus,
 	return 0;
 }
 
+int mtk_sdw_core_init(struct mtk_sdw_core *core)
+{
+	core->bus.ops            = &mtk_sdw_core_ops;
+	core->bus.port_ops       = &mtk_sdw_core_port_ops;
+	core->bus.compute_params = mtk_sdw_compute_params;
+
+	spin_lock_init(&core->stream_ctx_lock);
+	INIT_WORK(&core->status_work, mtk_sdw_slave_status_work);
+	return 0;
+}
+
+int mtk_sdw_core_hw_init(struct mtk_sdw_core *core)
+{
+	int ret;
+
+	ret = mtk_init_clock_ctrl(core);
+	if (ret)
+		return ret;
+
+	ret = mtk_init_control_setting(core);
+	if (ret)
+		return ret;
+
+	ret = mtk_init_config_setting(core);
+	if (ret)
+		return ret;
+
+	return 0;
+}
+
 irqreturn_t mtk_sdw_core_irq(int irq, void *data)
 {
 	struct mtk_sdw_core *core = data;
diff --git a/drivers/soundwire/mediatek/mtk-sdw-core.h b/drivers/soundwire/mediatek/mtk-sdw-core.h
index d71b2faf26dc..5ee57df4f3a0 100644
--- a/drivers/soundwire/mediatek/mtk-sdw-core.h
+++ b/drivers/soundwire/mediatek/mtk-sdw-core.h
@@ -240,6 +240,9 @@ static inline struct mtk_sdw_core *bus_to_core(struct sdw_bus *bus)
  */
 extern const struct sdw_master_ops      mtk_sdw_core_ops;
 extern const struct sdw_master_port_ops mtk_sdw_core_port_ops;
+
+int mtk_sdw_core_init(struct mtk_sdw_core *core);
+int mtk_sdw_core_hw_init(struct mtk_sdw_core *core);
 void mtk_sdw_enable_irq(struct mtk_sdw_core *core, bool enable);
 void mtk_sdw_enable_slave_irq(struct mtk_sdw_core *core, bool enable);
 irqreturn_t mtk_sdw_core_irq(int irq, void *data);
-- 
2.45.2

