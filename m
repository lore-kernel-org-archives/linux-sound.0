Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350408;
	b=WoY08F9U1j8DE/9EnAoNtEpaCGzrZRZWqDQLi3WBdaJ4m92sZu5LHmXT2T1X59fyM20t
	 DvEmCef3XN4nKTntL+Gx8zmUGbA6CkXttzpw8kTzaN7qfev3UuIpmGRwMCCEDLfHEyO9f
	 R3BKmpNnj3ZnevhJhGdo9SY7O+2r+uFeGp+DTCutRqZjZveBtdcJBBZmNKluwKBnbAj2i
	 COelXnSCfRV2Qv0py5zAHjgpuo1pqUw0oV2wqxxSyMftU3Y9hvDcrxBc4kshTD3DkbmrS
	 VW5lji1TEJx6NAILgqPkstqllYYMrwukUJ7id9/mbHnFFRs2uYnUS3TPKhy+ZBWN5ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350408;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=o+di2FIR8v552YUrbnlXjFJKw8LMMi57nDzQJR8R5jA=;
	b=haJk0UPRXF81kAgcsiambOBQa4C3SEvtjiOiDQBXobo5LEfkjX9fyirKOLOloWhAK1+G
	 NmHsftE7vSpHyDirrZlazzJgHYRnDqZ/9+XegBSuVD8FjDIhxsm5NIYPTDyQOL2Ox+dD0
	 IvnefQ45SqbzxG53oSFuQod6qPkNp/9wlAAIDYb+e0aLcbv4wAciNdX2LiF+C3l8C4760
	 xJhpR8rESZqb0hX2FUhLmhYEaTpy+r2Ves4pT8pmzkXkHF681LQ02dF5ul5ldNw1nDgiZ
	 pOzuI/n+248REgILGq8Kob3NGc5MLha1cx2SlBzAfVqEPw7UhJrt8TOIxYBMtLHc3rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail2.sysu.edu.cn;
	spf=pass smtp.mailfrom=mail2.sysu.edu.cn;
	dkim=pass header.d=mail2.sysu.edu.cn header.i=@mail2.sysu.edu.cn header.a=rsa-sha256 header.s=default header.b=N6+zQMSC;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29A90606A681;
	Tue, 15 Dec 2026 16:00:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29A90606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail2.sysu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail2.sysu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail2.sysu.edu.cn header.i=@mail2.sysu.edu.cn header.a=rsa-sha256 header.s=default header.b=N6+zQMSC
Received: from localhost.localdomain (unknown [58.250.109.66])
	by smtp.qiye.163.com (Hmail) with ESMTP id 71076dca3;
	Wed, 16 Dec 2026 00:00:00 +0800 (GMT+08:00)
From: Juntao Hu <hujt25@mail2.sysu.edu.cn>
To: Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>
Cc: Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	linux-sound@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Juntao Hu <hujt25@mail2.sysu.edu.cn>
Subject: [PATCH] ASoC: mediatek: btcvsd: bound bt_sram_addr index in mtk_btcvsd_write_to_bt()
Date: Wed, 16 Dec 2026 00:00:00 +0800
Message-ID: <20261215160000.95930-1-hujt25@mail2.sysu.edu.cn>
X-Mailer: git-send-email 2.54.0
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
X-HM-Tid: 0aa27a6ea18f03a1kunm9a8f29721f2904
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZQklLVkpNGEhLSExLTR1JSlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJTktVSktCVU1NWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=N6+zQMSCNkl+ZOLY1yz1B5pInsWRY8m92wzPvtGv1HxUkESRUq5P5Pkkwz1OEe0uRfN8k3LL4AE5F3TuKPULLO/ZfDrTEue3a1pl9FyLvMI0Re5E790gZeWg+4RU2/+JEKkk6Cyx6FyuSjJkGrWz02OtqSv/KEtnytINJfCV/VY=; s=default; c=relaxed/relaxed; d=mail2.sysu.edu.cn; v=1;
	bh=o+di2FIR8v552YUrbnlXjFJKw8LMMi57nDzQJR8R5jA=;
	h=date:mime-version:subject:message-id:from;

In mtk_btcvsd_write_to_bt(), each unseen SRAM address read from
*bt->bt_reg_pkt_w unconditionally increments
bt->tx->buffer_info.num_valid_addr and stores ap_addr_tx at
bt->tx->buffer_info.bt_sram_addr[next_idx]. Because bt_sram_addr has a
fixed capacity of 20 elements, receiving more than 20 distinct SRAM
addresses from the BT subsystem causes an out-of-bounds write into
adjacent fields of struct mtk_btcvsd_snd_hw_info and slab memory in IRQ
context.

Check next_idx < ARRAY_SIZE(bt->tx->buffer_info.bt_sram_addr) under
bt->tx_lock before recording the address and advancing num_valid_addr.

Fixes: 4bd8597dc36c ("ASoC: mediatek: add btcvsd driver")
Cc: stable@vger.kernel.org
Signed-off-by: Juntao Hu <hujt25@mail2.sysu.edu.cn>
---
 sound/soc/mediatek/common/mtk-btcvsd.c | 21 +++++++++++++++------
 1 file changed, 15 insertions(+), 6 deletions(-)

diff --git a/sound/soc/mediatek/common/mtk-btcvsd.c b/sound/soc/mediatek/common/mtk-btcvsd.c
index 19329dd7c..fa7e95bf9 100644
--- a/sound/soc/mediatek/common/mtk-btcvsd.c
+++ b/sound/soc/mediatek/common/mtk-btcvsd.c
@@ -457,15 +457,24 @@ static int mtk_btcvsd_write_to_bt(struct mtk_btcvsd_snd *bt,
 	}
 	if (new_ap_addr_tx) {
 		unsigned int next_idx;
+		bool recorded = false;
 
 		scoped_guard(spinlock_irqsave, &bt->tx_lock) {
-			bt->tx->buffer_info.num_valid_addr++;
-			next_idx = bt->tx->buffer_info.num_valid_addr - 1;
-			bt->tx->buffer_info.bt_sram_addr[next_idx] = ap_addr_tx;
+			next_idx = bt->tx->buffer_info.num_valid_addr;
+			if (next_idx < ARRAY_SIZE(bt->tx->buffer_info.bt_sram_addr)) {
+				bt->tx->buffer_info.bt_sram_addr[next_idx] = ap_addr_tx;
+				bt->tx->buffer_info.num_valid_addr = next_idx + 1;
+				recorded = true;
+			}
 		}
-		dev_info(bt->dev, "%s(), new ap_addr_tx = 0x%lx, num_valid_addr %d\n",
-			 __func__, ap_addr_tx,
-			 bt->tx->buffer_info.num_valid_addr);
+		if (recorded)
+			dev_info(bt->dev, "%s(), new ap_addr_tx = 0x%lx, num_valid_addr %u\n",
+				 __func__, ap_addr_tx,
+				 bt->tx->buffer_info.num_valid_addr);
+		else
+			dev_warn_ratelimited(bt->dev,
+					     "%s(), bt_sram_addr table full\n",
+					     __func__);
 	}
 
 	if (bt->tx->mute)
-- 
2.34.1

