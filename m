Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795969710;
	b=TTFfEr9TQ08iL93lrNDqXsH6r2UcgWCnSGb+ikzOXgqEOAkzdy3OusjJ/EIFsjtZMKGe
	 oRm3T2BCOeCIy6KWNMVT43tLaQmUMEts9Ss1ndOekjTXObB+krldOICU2hHeuZF0WgYok
	 /xFC7smcWCxjEzpFXNxzh127vUVmahTAMVGsAHtrh0Ttok7PqBkgd2wHH81thO+oD5lh3
	 QjxxwXByFsqYt+VSamto/dK+czBCcot5oqjjRr9zf2L/PgAEAn5+vUyhGFH3NQ+N9Ku0l
	 f8YIP+b8x7JWwtYtGzs3B5c9dz6MmYb2V5wXFOo6M5G+HpKlHu7hcqUtAvck5owXXTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795969710;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=mfKnK/yAj+2ekQUy2qkal6cji4+2/SOTFoPRil1e4zE=;
	b=VkncBMKn/NLsxY6einokgc5MH5u1f7+s6xWG23mqFknGCzTxbKo3Vtjr6BJ5W1NhYcRc
	 /cLmGZgv/NeP5BCaQ/d9+b/5qrvSrY6nm4dtlxMUstQkGyxC6em55NGVLbM6wc0PT3PNy
	 Tnfof0ygzkNWG/xhFsZEROTG427JhOgpGwouhWoqHrjYbxMdLC2MDW6dlVIFh7erd9Lyz
	 6AX6mkKt6G+9VMY07/ojMgN9bbbQsz409mqmPZAwEOsbRKjvlL2czX/7/xeuGoCvi3Lco
	 8Fw2KCl0hjiu0+k1aLQq6izT7vJ+iIhTo3h22RjcCaPMB0kizYreYhs63c3S7ilRmnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=S8uuNWxc;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D794606A31C
	for <linux-sound@vger.kernel.org>; Sun, 29 Nov 2026 16:28:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D794606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=S8uuNWxc
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 56645605b;
	Mon, 30 Nov 2026 00:28:24 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: lgirdwood@gmail.com,
	broonie@kernel.org,
	perex@perex.cz,
	tiwai@suse.com,
	kuninori.morimoto.gx@renesas.com
Cc: linux-sound@vger.kernel.org
Subject: [PATCH] ASoC: ak4642: Release the output clock provider on teardown
Date: Mon, 30 Nov 2026 00:28:23 +0800
Message-ID: <20261130-7242f82796-u03-0@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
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
X-HM-Tid: 0aa22822e36e03a1kunmaf84e3504a2bff
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCS0JPVkxCTRkeGkNKQkgdGVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=S8uuNWxcHuB1MS/I3Lse17PlrxQ+02GQWZzbsCJFa8vlx1Ns1M6w/mHs+1xmyjapH7KG3JjNs9UJkyI6svyegEw7iD51fjicQHdZZmGmN0sVNhKBMzxGf9mkCIydgKxtCI8eAOdd/SyTPFWlwOhq11K2f+9CJqFyjl1JVj1bOGk=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=mfKnK/yAj+2ekQUy2qkal6cji4+2/SOTFoPRil1e4zE=;
	h=date:mime-version:subject:message-id:from;

The fixed-rate clock and its OF provider remain registered after
probe failure or removal. Manage both registrations so that the
provider is withdrawn before the clock is released.

This issue was found by our static analysis tool under development.

Fixes: 171a0138ab75 ("ASoC: ak4642: enable to use MCKO as fixed rate output pin on DT")
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
---
 sound/soc/codecs/ak4642.c | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/sound/soc/codecs/ak4642.c b/sound/soc/codecs/ak4642.c
index b099fd7c9eb2..4d228e97e2e2 100644
--- a/sound/soc/codecs/ak4642.c
+++ b/sound/soc/codecs/ak4642.c
@@ -610,7 +610,7 @@ static const struct ak4642_drvdata ak4648_drvdata = {
 static struct clk *ak4642_of_parse_mcko(struct device *dev)
 {
 	struct device_node *np = dev->of_node;
-	struct clk *clk;
+	struct clk_hw *hw;
 	const char *clk_name = np->name;
 	const char *parent_clk_name;
 	u32 rate;
@@ -622,11 +622,14 @@ static struct clk *ak4642_of_parse_mcko(struct device *dev)
 
 	of_property_read_string(np, "clock-output-names", &clk_name);
 
-	clk = clk_register_fixed_rate(dev, clk_name, parent_clk_name, 0, rate);
-	if (!IS_ERR(clk))
-		of_clk_add_provider(np, of_clk_src_simple_get, clk);
+	hw = devm_clk_hw_register_fixed_rate(dev, clk_name, parent_clk_name, 0, rate);
+	if (IS_ERR(hw))
+		return ERR_CAST(hw);
 
-	return clk;
+	if (devm_of_clk_add_hw_provider(dev, of_clk_hw_simple_get, hw))
+		dev_warn(dev, "Failed to publish output clock\n");
+
+	return hw->clk;
 }
 #else
 #define ak4642_of_parse_mcko(d) 0

base-commit: 626d2233d48884f22c16011a6e44f905824bd8e0
-- 
2.43.0

