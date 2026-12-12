Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=81.91.87.87
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797078723;
	b=QGrQ6VoRCQsYphih8CDzOYTu1tMRWtZuai+ZXJFuS/kmGV+bOs1r1eDfn5BIkp4/g97a
	 /iTtvbpUO5Bnv9ToqzZydbKFKkEUT9CsdE2YJvVWU6Mf5t8P/7s4Meo5GwBpGxfJf843T
	 aFouS5vIuuTDSCnpV12HoUhBnBbo4BbXMHRkiKH31CQG3NuQP2oQpCBB3rDI9T9m32K/l
	 BgIOEYWBSKylIfDS+r2Yzy7ugaH9Cf8qIzudESdDwEi7GcICMg0Jrvgh2VL3SP0ogooJf
	 Z5rviXujuSkr1Xf+q8SyXWP7w7/tG/aPlKcBp4lRV6b6hziDrFmjeJBMCFRFLValzew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797078723;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-Pylter4U-dkim-type:
	 DKIM-Signature:X-W4U-Auth;
	bh=/P/poUirJ61i0iWbHirKpf1iQXXl5tPmPwI29ovMMb4=;
	b=01m0V6m8UPAOKdGuWSNwyxQpZ4PMyyhxjGXzFElFpjoYNXbNCEXA3kBAl7bxI+QytEeE
	 hpvPcOTgquEDp+EaNF7gDmudTgi8WywFH1Y9LbYNVjyYwIhtUWI7vmJgn6S269F+jd89n
	 Uhe3oS2pNYEsLb7AJZG2VnM3MqRaRufaGDRydyx8FMHnnZS2h6UNQEVtMWhny4dZpm2LY
	 Eb/bcgbEfZR8dJhi05btrlI3Td4TD+pZDra37ziecwrgAx9D7rfkUpSKShjXmDLCI0/uZ
	 Qv8lMfEaohperGkK65r2PDhsGUPYso/ovjMS7jXguYW3ACxUT1FRXgqPwNu9VijRg9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=pikron.com;
	spf=pass smtp.mailfrom=pikron.com;
	dkim=pass header.d=pikron.com header.i=@pikron.com header.a=rsa-sha256 header.s=w4u header.b=dEDO3P3r;
	arc=none smtp.remote-ip=81.91.87.87
Received: from mx-8.mail.web4u.cz (smtp7.web4u.cz [81.91.87.87])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45CB8606A31A;
	Sat, 12 Dec 2026 12:32:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45CB8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pikron.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pikron.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pikron.com header.i=@pikron.com header.a=rsa-sha256 header.s=w4u header.b=dEDO3P3r
Received: from mx-8.mail.web4u.cz (localhost [127.0.0.1])
	by mx-8.mail.web4u.cz (Postfix) with ESMTP id 969DC202767;
	Sat, 12 Dec 2026 13:31:50 +0100 (CET)
Received: from baree.pikron.com (unknown [84.242.78.234])
	(Authenticated sender: ppisa@pikron.com)
	by mx-8.mail.web4u.cz (Postfix) with ESMTPA id 320DD20270B;
	Sat, 12 Dec 2026 13:31:50 +0100 (CET)
From: Pavel Pisa <ppisa@pikron.com>
To: linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	Srinivas Kandagatla <srini@kernel.org>,
	David Heidelberg <david@ixit.cz>,
	Mark Brown <broonie@kernel.org>,
	Shen Xiaopeng <doloers@hotmail.com>
Cc: Takashi Iwai <tiwai@suse.de>,
	Pavel Pisa <ppisa@pikron.com>
Subject: [PATCH] ASoC: codecs: wcd934x: correct wcd934x_slim_set_hw_params mapping
Date: Sat, 12 Dec 2026 13:31:15 +0100
Message-ID: <20261212123115.4811-1-ppisa@pikron.com>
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
	i=@pikron.com; q=dns/txt; s=w4u; t=1797078710; h=from : date : to :
	subject; bh=HmHt4/8YkQCakh7zcS0pwYIeHGIrbhASGMcTVt1RXfg=;
	b=dEDO3P3rdcJRPqPGHXC3YH52r3KOP0wBoqP1bnFyG6heh6degX1oHMU0BGrZKiWHwMAdJ
	PxPhPUcPiwjTERcU/lt1p+dGWD01ps+93JzLjx2mPxjr1BmqAmS1ka5OKfG3QypqutxA+xG
	45fTyXPDWSeFb+Mg5fgmqlC73+6zjGLyRFhvf8LzBf9LB/r0IHutWTFL8/9eBRIFKQ2a+0k
	5SjYbYRk2nQmvdZGpopHW1WopMXtus9eT7/v0xaLL9xrlWNY57QOllkgHSzeVsyELcbx7AS
	p0uK8KLWhYZTlSc46bVo3u1Tkj/ZBW6YIkRGjgBds7vQFdOyMy0C7/5nNumg==
X-W4U-Auth: 557e42592c5c0bd8e5757bdf3b01bfe8deafa24c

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
 include/linux/mfd/wcd934x/registers.h | 16 ++++-----
 sound/soc/codecs/wcd934x.c            | 50 +++++++++++++++++++++------
 2 files changed, 48 insertions(+), 18 deletions(-)

diff --git a/include/linux/mfd/wcd934x/registers.h b/include/linux/mfd/wcd934x/registers.h
index 76a943c83c630..c024129b61037 100644
--- a/include/linux/mfd/wcd934x/registers.h
+++ b/include/linux/mfd/wcd934x/registers.h
@@ -570,15 +570,15 @@
 #define WCD934X_SLIM_PGD_PORT_INT_CLR_TX_1			0x3B
 #define WCD934X_SLIM_PGD_PORT_INT_RX_SOURCE0			0x60
 #define WCD934X_SLIM_PGD_PORT_INT_TX_SOURCE0			0x70
-#define WCD934X_SLIM_PGD_RX_PORT_CFG(p)				(0x30 + p)
-#define WCD934X_SLIM_PGD_PORT_CFG(p)				(0x40 + p)
-#define WCD934X_SLIM_PGD_TX_PORT_CFG(p)				(0x50 + p)
-#define WCD934X_SLIM_PGD_PORT_INT_SRC(p)			(0x60 + p)
-#define WCD934X_SLIM_PGD_PORT_INT_STATUS(p)			(0x80 + p)
-#define WCD934X_SLIM_PGD_TX_PORT_MULTI_CHNL_0(p)		(0x100 + 4 * p)
+#define WCD934X_SLIM_PGD_RX_PORT_CFG(p)				(0x30 + (p))
+#define WCD934X_SLIM_PGD_PORT_CFG(p)				(0x40 + (p))
+#define WCD934X_SLIM_PGD_TX_PORT_CFG(p)				(0x50 + (p))
+#define WCD934X_SLIM_PGD_PORT_INT_SRC(p)			(0x60 + (p))
+#define WCD934X_SLIM_PGD_PORT_INT_STATUS(p)			(0x80 + (p))
+#define WCD934X_SLIM_PGD_TX_PORT_MULTI_CHNL_0(p)		(0x100 + 4 * (p))
 /* ports range from 10-16 */
-#define WCD934X_SLIM_PGD_TX_PORT_MULTI_CHNL_1(p)		(0x101 + 4 * p)
-#define WCD934X_SLIM_PGD_RX_PORT_MULTI_CHNL_0(p)		(0x140 + 4 * p)
+#define WCD934X_SLIM_PGD_TX_PORT_MULTI_CHNL_1(p)		(0x101 + 4 * (p))
+#define WCD934X_SLIM_PGD_RX_PORT_MULTI_CHNL_0(p)		(0x140 + 4 * (p))
 
 #define SLIM_MANF_ID_QCOM			0x217
 #define SLIM_PROD_CODE_WCD9340			0x250
diff --git a/sound/soc/codecs/wcd934x.c b/sound/soc/codecs/wcd934x.c
index f274b24c58a75..194301e6f1ccc 100644
--- a/sound/soc/codecs/wcd934x.c
+++ b/sound/soc/codecs/wcd934x.c
@@ -1692,7 +1692,8 @@ static int wcd934x_slim_set_hw_params(struct wcd934x_codec *wcd,
 	struct list_head *slim_ch_list = &dai_data->slim_ch_list;
 	struct slim_stream_config *cfg = &dai_data->sconfig;
 	struct wcd934x_slim_ch *ch;
-	u16 payload = 0;
+	u8 rx_multi_mask[WCD934X_RX_MAX] = {0};
+	u16 tx_multi_mask[WCD934X_TX_MAX] = {0};
 	int ret, i;
 
 	cfg->ch_count = 0;
@@ -1702,7 +1703,6 @@ static int wcd934x_slim_set_hw_params(struct wcd934x_codec *wcd,
 	/* Configure slave interface device */
 	list_for_each_entry(ch, slim_ch_list, list) {
 		cfg->ch_count++;
-		payload |= 1 << ch->shift;
 		cfg->port_mask |= BIT(ch->port);
 	}
 
@@ -1712,39 +1712,69 @@ static int wcd934x_slim_set_hw_params(struct wcd934x_codec *wcd,
 
 	i = 0;
 	list_for_each_entry(ch, slim_ch_list, list) {
+		unsigned int port_num;
 		cfg->chs[i++] = ch->ch_num;
 		if (direction == SNDRV_PCM_STREAM_PLAYBACK) {
+			if (ch->port < WCD934X_RX_START) {
+				dev_err(wcd->dev, "%s: RX port %d < WCD934X_RX_START\n",
+					__func__, ch->port);
+				goto err;
+			}
+			port_num = ch->port - WCD934X_RX_START;
+			if (port_num >= ARRAY_SIZE(rx_multi_mask)) {
+				dev_err(wcd->dev, "%s: RX port %d exceeds WCD934X_RX_MAX\n",
+					__func__, ch->port);
+				goto err;
+			}
+			rx_multi_mask[port_num] |= BIT(ch->shift);
+			dev_dbg(wcd->dev, "%s: RX port=%u ch=%u shift=%u mask=%u\n",
+				__func__, ch->port, ch->ch_num, ch->shift, rx_multi_mask[port_num]);
+
 			/* write to interface device */
 			ret = regmap_write(wcd->if_regmap,
-			   WCD934X_SLIM_PGD_RX_PORT_MULTI_CHNL_0(ch->port),
-			   payload);
+			   WCD934X_SLIM_PGD_RX_PORT_MULTI_CHNL_0(port_num),
+			   rx_multi_mask[port_num]);
 
 			if (ret < 0)
 				goto err;
 
 			/* configure the slave port for water mark and enable*/
 			ret = regmap_write(wcd->if_regmap,
-					WCD934X_SLIM_PGD_RX_PORT_CFG(ch->port),
+					WCD934X_SLIM_PGD_RX_PORT_CFG(port_num),
 					WCD934X_SLIM_WATER_MARK_VAL);
 			if (ret < 0)
 				goto err;
 		} else {
+			if (ch->port >= WCD934X_RX_START) {
+				dev_err(wcd->dev, "%s: TX port %d >= WCD934X_RX_START\n",
+					__func__, ch->port);
+				goto err;
+			}
+			port_num = ch->port;
+			if (port_num >= ARRAY_SIZE(tx_multi_mask)) {
+				dev_err(wcd->dev, "%s: TX port %d exceeds WCD934X_TX_MAX\n",
+					__func__, ch->port);
+				goto err;
+			}
+			tx_multi_mask[port_num] |= BIT(ch->shift);
+			dev_dbg(wcd->dev, "%s: TX port=%u ch=%u shift=%u mask=%u\n",
+				__func__, ch->port, ch->ch_num, ch->shift, tx_multi_mask[port_num]);
 			ret = regmap_write(wcd->if_regmap,
-				WCD934X_SLIM_PGD_TX_PORT_MULTI_CHNL_0(ch->port),
-				payload & 0x00FF);
+				WCD934X_SLIM_PGD_TX_PORT_MULTI_CHNL_0(port_num),
+				tx_multi_mask[port_num] & 0x00FF);
 			if (ret < 0)
 				goto err;
 
 			/* ports 8,9 */
 			ret = regmap_write(wcd->if_regmap,
-				WCD934X_SLIM_PGD_TX_PORT_MULTI_CHNL_1(ch->port),
-				(payload & 0xFF00) >> 8);
+				WCD934X_SLIM_PGD_TX_PORT_MULTI_CHNL_1(port_num),
+				(tx_multi_mask[port_num] & 0xFF00) >> 8);
 			if (ret < 0)
 				goto err;
 
 			/* configure the slave port for water mark and enable*/
 			ret = regmap_write(wcd->if_regmap,
-					WCD934X_SLIM_PGD_TX_PORT_CFG(ch->port),
+					WCD934X_SLIM_PGD_TX_PORT_CFG(port_num),
 					WCD934X_SLIM_WATER_MARK_VAL);
 
 			if (ret < 0)
-- 
2.47.3

