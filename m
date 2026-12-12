Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=81.91.87.87
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797093245;
	b=p9A8LQdvHaudmFI4/SeEU57kgw88hPQVijd14kOiVSittUOiNlRda2AsCFHuHjj8HCSI
	 YzX+EkQNtxwoOgWFEZHEC2YeymkjMVsnHTKkIWJzL2le7mEk5wSSXqCb1odyN963JAcux
	 XU732aSGKShDUQZ7rAUFK76UL3lcFav8w8VoAPYibekYJHrFG4hcxCa1R+g171OurQMeG
	 B1h11lB1+FmbVLr8IHzUJWsY4voDo1z6af9MzL08970wuSSDw8AG5WqKvOifFunALuh+5
	 5iuDo5sIxVYyriwMv+Xic8h0zDgg/0cpPdX99/uv/dh45BW2tW7xyt40yqRjzjUCUrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797093245;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-Pylter4U-dkim-type:
	 DKIM-Signature:X-W4U-Auth;
	bh=uJc7X7uQLN70HUd9k+7/Akc07kV2t/4tRBUyg89nfac=;
	b=rN68Mnjqm1eE3MpzWyYfjJReev8E2rR5wJpAAaZyAkce6yjLofRir/ZEqtVvTJG8v0i9
	 bnyZ1Gu06xDHkky+zAprtFPn8go+dyrgh2xW3MrenRo713zHo2BVFXVp+PfhbQFPF2eBL
	 vmS9RI4ptAyZTBt0z/Mbm+sUK0ZRTPA0Lf3qfzHLT41dDP/2JwpexO2sefIS4tIO44osJ
	 AISfPpnPQXup7sFr4gACZDVKkZHIjjrmw6OfQ4QT3YJRaP4m3ox/fRX8+ZcWBlPwWlWia
	 YOvHAmr1WCooUONzzv3BeIGcOLbHsxsNZY8mrZZi2nsBcR/YQfo3d4u3rSXewMeIFag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=pikron.com;
	spf=pass smtp.mailfrom=pikron.com;
	dkim=pass header.d=pikron.com header.i=@pikron.com header.a=rsa-sha256 header.s=w4u header.b=t06gWRI3;
	arc=none smtp.remote-ip=81.91.87.87
Received: from mx-8.mail.web4u.cz (smtp7.web4u.cz [81.91.87.87])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A6C0606A31A;
	Sat, 12 Dec 2026 16:34:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A6C0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pikron.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pikron.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pikron.com header.i=@pikron.com header.a=rsa-sha256 header.s=w4u header.b=t06gWRI3
Received: from mx-8.mail.web4u.cz (localhost [127.0.0.1])
	by mx-8.mail.web4u.cz (Postfix) with ESMTP id 3CE91202D4C;
	Sat, 12 Dec 2026 17:33:58 +0100 (CET)
Received: from baree.pikron.com (unknown [84.242.78.234])
	(Authenticated sender: ppisa@pikron.com)
	by mx-8.mail.web4u.cz (Postfix) with ESMTPA id C4695202D4B;
	Sat, 12 Dec 2026 17:33:57 +0100 (CET)
From: Pavel Pisa <ppisa@pikron.com>
To: linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	Srinivas Kandagatla <srini@kernel.org>,
	David Heidelberg <david@ixit.cz>,
	Mark Brown <broonie@kernel.org>,
	Shen Xiaopeng <doloers@hotmail.com>
Cc: Takashi Iwai <tiwai@suse.de>,
	Lee Jones <lee@kernel.org>,
	Pavel Pisa <ppisa@pikron.com>
Subject: [PATCH v2] ASoC: codecs: wcd934x: correct wcd934x_slim_set_hw_params mapping
Date: Sat, 12 Dec 2026 17:33:40 +0100
Message-ID: <20261212163340.9419-1-ppisa@pikron.com>
X-Mailer: git-send-email 2.47.3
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
X-Pylter4U-dkim-type: user
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=pikron.com;
	i=@pikron.com; q=dns/txt; s=w4u; t=1797093238; h=from : date : to :
	subject; bh=J0+T7+AOgcnCYtD2L3CjaNrAUXm3dibnGSPyoxOtOsE=;
	b=t06gWRI3UtHVLlFqqg35Tv1A4RFsSNd34knGK6qHl/7EyVPemwokD9GftIpJYz57mqAZw
	jD3aFeEIUbEuplj2Sn+Adud/HBIzp5KpLjgwjmWrbHiY6aZcbUiDgqJvLwWCTvmL6q4hcoQ
	/Y2i9B2HuYDQHf11kRSh94VErVj3gsAUFL96lLr6kdP3BcxX00WSbKOESxDfTeVdkVPu1qS
	eF5DzxQ6wu5w6R7GDFlz/oSJUBNajtEKIDo9H9JmGSGU69LzuX7U4O9ATwY0Ru1ni2gyTw5
	wkUsbuLrPwhNxCuAvYzou04s9DGjCPtD7/eCZwe0zj5VgtxpkxGtuDYWPjmQ==
X-W4U-Auth: 3732c7faa32446d44dc3d62a19dbd2a9e3d24d03

The code ch->port directly for WCD934X_SLIM_PGD_RX_PORT_MULTI_CHNL_0
indexing, but the logical RX port numbers are shifted
by WCD934X_RX_START offset (16). The unrelated registers
has been accessed by this mistake.

The logic does not check and accumulate multichannel
bit masks correctly when two channels are mapped
to the single port.

The register access macros would break if there
an expression is used in the port number parameter.

Signed-off-by: Pavel Pisa <ppisa@pikron.com>
---
Changes in v2:
- resolved problem with WCD934X_SLIM_PGD_RX_PORT_CFG shifted indexing
- ensure that WCD934X_SLIM_PGD_RX_PORT_CFG and WCD934X_SLIM_PGD_TX_PORT_CFG
  registers are assigned only once
- optimized stack usage by only one multi_mask array use, only one
  direction is possible during given wcd934x_slim_set_hw_params() call

 include/linux/mfd/wcd934x/registers.h | 21 +++++---
 sound/soc/codecs/wcd934x.c            | 75 +++++++++++++++++++++++----
 2 files changed, 77 insertions(+), 19 deletions(-)

diff --git a/include/linux/mfd/wcd934x/registers.h b/include/linux/mfd/wcd934x/registers.h
index 76a943c83c630..43d0a1ad52f86 100644
--- a/include/linux/mfd/wcd934x/registers.h
+++ b/include/linux/mfd/wcd934x/registers.h
@@ -559,6 +559,8 @@
 #define WCD934X_WINDOW_LENGTH					0x100
 
 /* SLIMBUS Slave Registers */
+/* The HW indexing in registers layout and bitfields is RX 0..15, TX 16..31 */
+/* The external SoC mapping is vice versa, which is reflected by WCD934X_RX_START */
 #define WCD934X_SLIM_PGD_PORT_INT_EN0				0x30
 #define WCD934X_SLIM_PGD_PORT_INT_STATUS_RX_0			0x34
 #define WCD934X_SLIM_PGD_PORT_INT_STATUS_RX_1			0x35
@@ -570,15 +572,18 @@
 #define WCD934X_SLIM_PGD_PORT_INT_CLR_TX_1			0x3B
 #define WCD934X_SLIM_PGD_PORT_INT_RX_SOURCE0			0x60
 #define WCD934X_SLIM_PGD_PORT_INT_TX_SOURCE0			0x70
-#define WCD934X_SLIM_PGD_RX_PORT_CFG(p)				(0x30 + p)
-#define WCD934X_SLIM_PGD_PORT_CFG(p)				(0x40 + p)
-#define WCD934X_SLIM_PGD_TX_PORT_CFG(p)				(0x50 + p)
-#define WCD934X_SLIM_PGD_PORT_INT_SRC(p)			(0x60 + p)
-#define WCD934X_SLIM_PGD_PORT_INT_STATUS(p)			(0x80 + p)
-#define WCD934X_SLIM_PGD_TX_PORT_MULTI_CHNL_0(p)		(0x100 + 4 * p)
+/* The local, HW matching, SLIM bus indexing expected, RX 0..15, TX 16..31 */
+#define WCD934X_SLIM_PGD_PORT_CFG(p)				(0x40 + (p))
+/* The port numbers without WCD934X_RX_START should be used as index */
+#define WCD934X_SLIM_PGD_RX_PORT_CFG(p)				(0x40 + (p))
+#define WCD934X_SLIM_PGD_TX_PORT_CFG(p)				(0x50 + (p))
+#define WCD934X_SLIM_PGD_PORT_INT_SRC(p)			(0x60 + (p))
+#define WCD934X_SLIM_PGD_PORT_INT_STATUS(p)			(0x80 + (p))
+#define WCD934X_SLIM_PGD_TX_PORT_MULTI_CHNL_0(p)		(0x100 + 4 * (p))
 /* ports range from 10-16 */
-#define WCD934X_SLIM_PGD_TX_PORT_MULTI_CHNL_1(p)		(0x101 + 4 * p)
-#define WCD934X_SLIM_PGD_RX_PORT_MULTI_CHNL_0(p)		(0x140 + 4 * p)
+#define WCD934X_SLIM_PGD_TX_PORT_MULTI_CHNL_1(p)		(0x101 + 4 * (p))
+#define WCD934X_SLIM_PGD_RX_PORT_MULTI_CHNL_0(p)		(0x140 + 4 * (p))
+#define WCD934X_SLIM_PGD_RX_PORT_MULTI_CHNL_1(p)		(0x141 + 4 * (p))
 
 #define SLIM_MANF_ID_QCOM			0x217
 #define SLIM_PROD_CODE_WCD9340			0x250
diff --git a/sound/soc/codecs/wcd934x.c b/sound/soc/codecs/wcd934x.c
index f274b24c58a75..a697b1b0ffd00 100644
--- a/sound/soc/codecs/wcd934x.c
+++ b/sound/soc/codecs/wcd934x.c
@@ -1692,7 +1692,7 @@ static int wcd934x_slim_set_hw_params(struct wcd934x_codec *wcd,
 	struct list_head *slim_ch_list = &dai_data->slim_ch_list;
 	struct slim_stream_config *cfg = &dai_data->sconfig;
 	struct wcd934x_slim_ch *ch;
-	u16 payload = 0;
+	u16 multi_mask[MAX((int)WCD934X_RX_MAX, (int)WCD934X_TX_MAX)] = {0};
 	int ret, i;
 
 	cfg->ch_count = 0;
@@ -1702,7 +1702,6 @@ static int wcd934x_slim_set_hw_params(struct wcd934x_codec *wcd,
 	/* Configure slave interface device */
 	list_for_each_entry(ch, slim_ch_list, list) {
 		cfg->ch_count++;
-		payload |= 1 << ch->shift;
 		cfg->port_mask |= BIT(ch->port);
 	}
 
@@ -1712,39 +1711,93 @@ static int wcd934x_slim_set_hw_params(struct wcd934x_codec *wcd,
 
 	i = 0;
 	list_for_each_entry(ch, slim_ch_list, list) {
+		unsigned int port_num;
 		cfg->chs[i++] = ch->ch_num;
 		if (direction == SNDRV_PCM_STREAM_PLAYBACK) {
+			if (ch->port < WCD934X_RX_START) {
+				dev_err(wcd->dev, "%s: RX port %d < WCD934X_RX_START\n",
+					__func__, ch->port);
+				ret = -EINVAL;
+				goto err;
+			}
+			port_num = ch->port - WCD934X_RX_START;
+			if (port_num >= WCD934X_RX_MAX) {
+				dev_err(wcd->dev, "%s: RX port %d exceeds WCD934X_RX_MAX\n",
+					__func__, ch->port);
+				ret = -EINVAL;
+				goto err;
+			}
+			multi_mask[port_num] |= BIT(ch->shift);
+			dev_dbg(wcd->dev, "%s: RX port=%u ch=%u shift=%u mask=%u\n",
+				__func__, ch->port, ch->ch_num, ch->shift, multi_mask[port_num]);
+		} else {
+			if (ch->port >= WCD934X_RX_START) {
+				dev_err(wcd->dev, "%s: TX port %d >= WCD934X_RX_START\n",
+					__func__, ch->port);
+				ret = -EINVAL;
+				goto err;
+			}
+			port_num = ch->port;
+			if (port_num >= WCD934X_TX_MAX) {
+				dev_err(wcd->dev, "%s: TX port %d exceeds WCD934X_TX_MAX\n",
+					__func__, ch->port);
+				ret = -EINVAL;
+				goto err;
+			}
+			multi_mask[port_num] |= BIT(ch->shift);
+			dev_dbg(wcd->dev, "%s: TX port=%u ch=%u shift=%u mask=%u\n",
+				__func__, ch->port, ch->ch_num, ch->shift, multi_mask[port_num]);
+		}
+	}
+
+	if (direction == SNDRV_PCM_STREAM_PLAYBACK) {
+		for (i = 0; i < WCD934X_RX_MAX; i++) {
+			if (multi_mask[i] == 0)
+				continue;
+
 			/* write to interface device */
 			ret = regmap_write(wcd->if_regmap,
-			   WCD934X_SLIM_PGD_RX_PORT_MULTI_CHNL_0(ch->port),
-			   payload);
+					WCD934X_SLIM_PGD_RX_PORT_MULTI_CHNL_0(i),
+					multi_mask[i] & 0x00FF);
+
+			if (ret < 0)
+				goto err;
+
+			ret = regmap_write(wcd->if_regmap,
+					WCD934X_SLIM_PGD_RX_PORT_MULTI_CHNL_1(i),
+					(multi_mask[i] & 0xFF00) >> 8);
 
 			if (ret < 0)
 				goto err;
 
 			/* configure the slave port for water mark and enable*/
 			ret = regmap_write(wcd->if_regmap,
-					WCD934X_SLIM_PGD_RX_PORT_CFG(ch->port),
+					WCD934X_SLIM_PGD_RX_PORT_CFG(i),
 					WCD934X_SLIM_WATER_MARK_VAL);
 			if (ret < 0)
 				goto err;
-		} else {
+		}
+	} else {
+		for (i = 0; i < WCD934X_TX_MAX; i++) {
+			if (multi_mask[i] == 0)
+				continue;
+
 			ret = regmap_write(wcd->if_regmap,
-				WCD934X_SLIM_PGD_TX_PORT_MULTI_CHNL_0(ch->port),
-				payload & 0x00FF);
+					WCD934X_SLIM_PGD_TX_PORT_MULTI_CHNL_0(i),
+					multi_mask[i] & 0x00FF);
 			if (ret < 0)
 				goto err;
 
 			/* ports 8,9 */
 			ret = regmap_write(wcd->if_regmap,
-				WCD934X_SLIM_PGD_TX_PORT_MULTI_CHNL_1(ch->port),
-				(payload & 0xFF00) >> 8);
+					WCD934X_SLIM_PGD_TX_PORT_MULTI_CHNL_1(i),
+					(multi_mask[i] & 0xFF00) >> 8);
 			if (ret < 0)
 				goto err;
 
 			/* configure the slave port for water mark and enable*/
 			ret = regmap_write(wcd->if_regmap,
-					WCD934X_SLIM_PGD_TX_PORT_CFG(ch->port),
+					WCD934X_SLIM_PGD_TX_PORT_CFG(i),
 					WCD934X_SLIM_WATER_MARK_VAL);
 
 			if (ret < 0)
-- 
2.47.3

