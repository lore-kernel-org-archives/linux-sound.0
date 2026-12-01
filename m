Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796153166;
	b=llwouD8G7o5EBgRvyK4UfqZHc3t8dMBXFxb844lOQbgJ8svzi3RXzjxvjZaXQzsDuqs1
	 Pq5ds6R4udqRPlkeoe7UduKXSPM7bjzRKGochT/IOvWZ3murEqt50p4uYzX1wtyLD5Ylc
	 PTuU744yLhF+Qq9o99sDEmsr5yBxyhl7n4a8o1uGbm6HkaTQXiPQdkQo8NlzTABSrp8kV
	 EWScF6OR+ks2FrR5pnxsMWg8vCz5fB3XdyoFgtdBs5KWiK0seUiiOo22AtyOOKfMrb9n0
	 DQgSI6DsaaSfoFmbephY0hF3sTXu7fBRGZ10S0goxdqB1Tpu5jOhqv9j6Mrh+1et1ng==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796153166;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=aJCK2CNXyUh70Z6M6OzpF6BBG1IMta/O7rWgZjDN1ok=;
	b=B4cNJapfQLE7C+T9LDvuj+0bJ/8ZxvpaR8Zim+6EslIActRvxosvVC+KShLgM0ICMmWR
	 6llMVbTVaDGSGFXexSwcXwdqj6GgF5d7IDD5QAHc25kPOacxZhXmk75t27s3u4JTvXTO/
	 jBjZsIfIwgmR89oWkhrkXFexTQeVjyB4uhMYNIj27Bhxx16AHMX1L3da2Cijgt6RPvw4O
	 P41iITnxO5HiDz7aX4LdtRMITDiTG7dlYMKUEIZwqmna9lczYpjOsYePTPyVJuPwa/pbd
	 YfSPRFuUVblXYDwo4R4hMa0cTod52qfRHAHRv9MIAvNRwk+xAVOGCBobI6YdQjTEVxQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="fFQi/D5W";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E6FF606A31A
	for <linux-sound@vger.kernel.org>; Tue,  1 Dec 2026 19:26:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fFQi/D5W
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796153166;
	b=tHKtNZh4N5+47sXyGy5fMAxJo6sgaFkAaK3xfUKWP+CC1kQfwb7J8qlKoSFxommAxMYZ
	 Ll/pkumvc9mN7gvdeytgkJy910vpiwW8B/pgSWo4v243FRjt8+OBQEO3jQTlh2rqA08Ij
	 PmfT7hDbG7doxsTdWZ3+rZGM+we++n2tjFj75fK1fvTBKSRbP9GU47mhPPR121LiQG85H
	 Vw6N0Ig3XMiWi/h9yfwF1CNz8WMWoHKk8QhgRIhsx24XlYvRjTnUtE26yFsYlND3pkA9K
	 pIdv/kFXpT/L2J6Kh396WDeYM3gbslIFSFtzP5DzM1eh9H4QnglGH6dpFTMy2kepUDQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796153166;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=aJCK2CNXyUh70Z6M6OzpF6BBG1IMta/O7rWgZjDN1ok=;
	b=k/+lqzMZmrSFT0zD4/Z32YkEjsZm71JlxKWdUbW3NOBaUbSiFxbFgXWuNXA+3FCQwqh0
	 rxykN6bdVPLbxRDvU6Hm+jZ1oGE6LgOMx4iqruitd5zTF45rmxbrCboiQ60tLTUhNTmZ1
	 +UO0dWSXHMiS6h/vs/PWc7BiausdU3BuGX5I6a8INxThJlUuDSpvsdkxOlLDj8EBmSS0i
	 VgC3ijw3tFz5RRjPEDtUj9M6+qs5yjWHMm9n3pa/VAEFSlJk1zuT5m1XI96Cyp7L5tKri
	 SHGDbvSJQyoWp66jlxY8W8gEEmOPl9WA7PreGuk2NUf8s0y3Bk5JBVihAXMK6N7ipnA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 065731F00898;
	Tue,  1 Dec 2026 19:25:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796153166;
	bh=aJCK2CNXyUh70Z6M6OzpF6BBG1IMta/O7rWgZjDN1ok=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=fFQi/D5WFzlkzuJx/TkiKmJQRy8nc8QLMVGrAsGWZeoM/tfCFIEgKgNOBoH+CmJr4
	 MLZfLa83lWNjErmfuZ4jiNOGOMSOF3xOXF9RsLXDvZ/JeIHJ8/mT2YuTQBQeVsHN1A
	 95dzQEkUf/CL7LIsl6TAJrn0RIe57kDAwDEE4zK8pT5gNLcxYQMu8wpLV7YieY3KG3
	 CoIpqxQrfXggGbD575bgp3jJ9JwnDc514sgg5GWXH7S3Z1gmgmpW/bUJS22n1PA0fk
	 +WpMXTNZnV0nwhBGEYRjaPHM8HaGnya6mXmdP+zJ1dXwZawEthEmSyf/Snc+QyUVy/
	 8va8WEO4IPG0A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8AF814F015;
	Tue,  1 Dec 2026 19:25:54 +0000 (UTC)
From: Arina Kharlamova via B4 Relay <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>
Date: Tue, 01 Dec 2026 23:25:50 +0400
Subject: [PATCH 2/2] ASoC: wm8994: Put the MCLK clocks when the codec is
 unbound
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
Message-Id: <20261201-s2p-lpr-asoc-v1-2-bd21e3a7a9ae@mbzuai.ac.ae>
References: <20261201-s2p-lpr-asoc-v1-0-bd21e3a7a9ae@mbzuai.ac.ae>
In-Reply-To: <20261201-s2p-lpr-asoc-v1-0-bd21e3a7a9ae@mbzuai.ac.ae>
To: Kevin Lu <kevin-lu@ti.com>, Baojun Xu <baojun.xu@ti.com>, 
 Sen Wang <sen@ti.com>, Liam Girdwood <lgirdwood@gmail.com>, 
 Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Peter Rosin <peda@lysator.liu.se>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Sylwester Nawrocki <s.nawrocki@samsung.com>, 
 Charles Keepax <ckeepax@opensource.cirrus.com>, 
 Shenghao Ding <shenghao-ding@ti.com>
Cc: linux-sound@vger.kernel.org, patches@opensource.cirrus.com, 
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796153153; l=1960;
 i=arina.kharlamova@mbzuai.ac.ae; s=20261123; h=from:subject:message-id;
 bh=QpIs9ns+pD8X6wi520sKHeBeiiffXISgpeQxACG8a0U=;
 b=TUGqgjRCLroWkMKp15WfXcHxKd25WBnGNRRmq/9DBDD2mroB5xqmPaNd46jYAw8C/e5vQG2+p
 uHbKfy1vFJUD1NaeoezKwYY3ZdX4mSmNRnPMg1v9gIu/AJZcjMiwPgY
X-Developer-Key: i=arina.kharlamova@mbzuai.ac.ae; a=ed25519;
 pk=DzQWwMpUtJvSDuzprqvRdbrC72n4Sq8dW6cq3NRt2Mk=
X-Endpoint-Received: by B4 Relay for arina.kharlamova@mbzuai.ac.ae/20261123
 with auth_id=1625
X-Original-From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Reply-To: arina.kharlamova@mbzuai.ac.ae
Content-Transfer-Encoding: 7bit

From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

wm8994_probe() gets MCLK1 and MCLK2 with devm_clk_bulk_get_optional()
on the parent MFD device, but the clk_bulk_data array is in the codec
private data. When the codec is unbound the array is freed while the
devres entry of the parent still points to it, and clk_bulk_put() then
uses the freed array when the parent goes away. Each new codec probe
also adds another entry to the parent.

Get the clocks with clk_bulk_get_optional() and put them from a devm
action of the codec device.

Fixes: 419e2f508336 ("ASoC: wm8994: Add support for setting MCLK clock rate")
Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
---
 sound/soc/codecs/wm8994.c | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/sound/soc/codecs/wm8994.c b/sound/soc/codecs/wm8994.c
index fcaeff208eb7..8134be7277f6 100644
--- a/sound/soc/codecs/wm8994.c
+++ b/sound/soc/codecs/wm8994.c
@@ -4703,6 +4703,13 @@ static const struct snd_soc_component_driver soc_component_dev_wm8994 = {
 	.endianness		= 1,
 };
 
+static void wm8994_put_mclk(void *data)
+{
+	struct wm8994_priv *wm8994 = data;
+
+	clk_bulk_put(ARRAY_SIZE(wm8994->mclk), wm8994->mclk);
+}
+
 static int wm8994_probe(struct platform_device *pdev)
 {
 	struct wm8994_priv *wm8994;
@@ -4720,13 +4727,17 @@ static int wm8994_probe(struct platform_device *pdev)
 	wm8994->mclk[WM8994_MCLK1].id = "MCLK1";
 	wm8994->mclk[WM8994_MCLK2].id = "MCLK2";
 
-	ret = devm_clk_bulk_get_optional(pdev->dev.parent, ARRAY_SIZE(wm8994->mclk),
-					 wm8994->mclk);
+	ret = clk_bulk_get_optional(pdev->dev.parent, ARRAY_SIZE(wm8994->mclk),
+				    wm8994->mclk);
 	if (ret < 0) {
 		dev_err(&pdev->dev, "Failed to get clocks: %d\n", ret);
 		return ret;
 	}
 
+	ret = devm_add_action_or_reset(&pdev->dev, wm8994_put_mclk, wm8994);
+	if (ret < 0)
+		return ret;
+
 	pm_runtime_enable(&pdev->dev);
 	pm_runtime_idle(&pdev->dev);
 

-- 
Git-157)


