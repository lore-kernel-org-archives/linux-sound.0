Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796203740;
	b=BcMy+u2Faq7SJplVuCFXDuEFFncCPVCc645kuqbEnP9FkVbib8qGoEuPoRJCMew72xhY
	 9cXxy/jhgjAnXkZNOvKbFFVs4ULjfEKU5Id/dZ8f9XuG2kBShNKFwfbmCyW7PS3nPpgVE
	 ZkfhGuAbPIuUvzfn/kC8RjbH838oGIE6F+1RYxlOQWORfqfpz8Ij2/Cip9yBXxMm+UlLT
	 X3GxyH8G7Ci191XIGYK2tZkxSv1HI2/HSdR1ZX5HbkFwujEwYKGRAbr3CLFUn3Yigck3m
	 9BEZ9TtPW2bhz9MW5VsUO4kzWZo4GOsoZ7S5mAZ0YbmQNHL8QmDylEAFV/SdG8Jz1Ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796203740;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-META:X-CID-BVR:
	 X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:From:To:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lXikGvD3du0TmhkU6kdi9oCkrwyPwzFCsf4U8OWXY68=;
	b=dYusNhbaaZhIyTYdurUK99Qq4N8qiFT60oP0G7dZKHay6V7QrQtZEgjFEDJ1Rs9SPUir
	 9rP9b+ktlcbG8HnN52GdyWh+qlqVsJY5nV0DFaJhzHhlMwcoSSfnaIIVZugjBm0UADtvA
	 z7Zx0yIHXe5GiHT1hvuizor02WsYxYJDsmjbtZdcmRBixJvyx6E/5dkR1K1iH7WJYzFFE
	 wsO+JPk+mokoe4exuBz/PDbo/AXZXvMgEADLN35yEauIR6CG0SQB/jmcSdvaHphbwkDU1
	 XOOUoEfhBxC9q7Nlb4yh3+S8H1Sa/G2556SM0dzFApeYYflNZlTXSa80qNApIOye6uA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AA61606A322
	for <linux-sound@vger.kernel.org>; Wed,  2 Dec 2026 09:28:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AA61606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: c894a930ee3211f19a56ed5b684f684d-20261202
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:8db5a6e2-115f-4357-9f54-1a8f28a3cf9d,IP:0,U
	RL:0,TC:0,Content:0,EDM:25,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:25
X-CID-META: VersionHash:7db8b62,CLOUDID:50d79c52f8e9702de45f4ed119c14e89,BulkI
	D:nil,BulkQuantity:0,SF:102|850|865|898,TC:nil,Content:0|15|50|99,EDM:5,IP
	:nil,URL:0,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,
	LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: c894a930ee3211f19a56ed5b684f684d-20261202
X-User: lijun01@kylinos.cn
Received: from localhost.localdomain [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <lijun01@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 2089420371; Wed, 02 Dec 2026 17:28:50 +0800
From: Li Jun <lijun01@kylinos.cn>
To: lijun01@kylinos.cn,
	lars@metafoo.de,
	nuno.sa@analog.com,
	lgirdwood@gmail.com,
	broonie@kernel.org,
	perex@perex.cz,
	tiwai@suse.com,
	linux-sound@vger.kernel.org
Subject: [PATCH] ASoC: adau-utils: Fix divide-by-zero when freq_in is zero
Date: Wed,  2 Dec 2026 17:28:12 +0800
Message-Id: <20261202092812.2283516-1-lijun01@kylinos.cn>
X-Mailer: git-send-email 2.25.1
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

adau_calc_pll_cfg() uses freq_in as a divisor without validating it.
With a non-zero freq_out and freq_in = 0, freq_out % freq_in causes a
divide-by-zero exception.
Both adau17x1 and adau1372 call the helper at probe time with the rate
returned by clk_get_rate(), in clk_get_rate():
	 if (!clk)
    		return 0;
if the rate returned by clk_get_rate() is 0, call adau_calc_pll_cfg in
adau17x1_probe and adau1372_setup_pll causes a divide-by-zero.

Fixes: 0eadaa9ce2aa ("ASoC: adau: Factor out shared PLL configuration code")
Signed-off-by: Li Jun <lijun01@kylinos.cn>
---
 sound/soc/codecs/adau-utils.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/sound/soc/codecs/adau-utils.c b/sound/soc/codecs/adau-utils.c
index 836940f2ab92..875dea223ee5 100644
--- a/sound/soc/codecs/adau-utils.c
+++ b/sound/soc/codecs/adau-utils.c
@@ -24,6 +24,9 @@ int adau_calc_pll_cfg(unsigned int freq_in, unsigned int freq_out,
 		m = 0;
 		div = 0;
 	} else {
+		if (!freq_in)
+			return -EINVAL;
+
 		if (freq_out % freq_in != 0) {
 			div = DIV_ROUND_UP(freq_in, 13500000);
 			freq_in /= div;
-- 
2.25.1

