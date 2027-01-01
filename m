Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798788025;
	b=uVyRoyhpemBbzeQSqb1HmmxaH6RVWDCN6AvGsuz28gWM2jgaNN0LlVqeSjNezx+bS0IK
	 ZRejmmR/h0g/rSi2/G1hbNyyY1Y9u0Mo+1yc5bwQ8hhH8J53+zpmmKnzJtLSzUPku/dlX
	 m/u5ryDJgNF47dQiVH0AJSxpjrnaeJfv3MAs+OQZKtBwBOtTcnQnl4voqRDz+Z4IQ3MV4
	 DgpmfALttmk9PX6+tqToDHrc72gq8lOep0LdX5K6sU7jbV4UZH9dHDgQHyiHLGXlhTl22
	 /tfJlQUn9GxUoxY1Xs2qW5ZXuRDDwKFHkyMxZ0RWxktKb6vWBU91bwZH9ZfdcMC8hmg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798788025;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=YLhhrSJfuYvsKI/HyroyaVhtCEFmnBqhC7db3R9u8cw=;
	b=1jazwlF+xieYuLIxXkJ7hMZyAOjhno5T5mdADrSZ7Wtlb43OdZp9ZYbtORXM30NBtSHf
	 opiiCMRsQquEYxCEMeq0MOMlFcXJXvBwWdBmR4dAVUgcKbCKW2JTlJB4/bX22RTrpHGN5
	 chRzbQMrnt2o06wRfIHFpnyKZCyhBYQ2+Mo3lgng9QB0fbGoc53OsRD630n+7TLTyfXZu
	 xVIRZL8AxA3HEd2tNNtBEBIwVldLraOHEm9ijS33d7Ie+/FY0ejawOj/Rp35mNfxMlfCq
	 8wkOeTPpr8xruv8ZEM0bwRKz3Mpd+gkCzAhFZD5SEZ2GqMmC+X3jVeaGVSM1ME7LGzA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jm2a4jqt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86767606A31F;
	Fri,  1 Jan 2027 07:20:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jm2a4jqt
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798788025;
	b=C01i1v8IoBkxyNitdNeqP/W5+0fbrghlH256moDb6COU0YEehROA8m++ky58uhECC5V6
	 n+ee28Do0iMpwk9iLISQooN8MO6PI9CXkYjeFqzxcBNYAsAz3+PA3KuQWVoeXz6hq/27Y
	 ckMtGE3i96iGKEYeaPcPeg4364wqd5JInjDMUjPaEQuVWUB7wFVcIrYN9968oIILgvJ19
	 bPWrUzKimkx+j0qFLGKnvpP4kJOYroiM2dfYYJWjs7Um/0gDa2cBw6jESC72QxyW1WURz
	 u8WEsZz1bKejez5hEIpoqZvyJub2/w9tI28Qt/mWYXTU6Vp458EMLfLIjVvkkgZVftg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798788025;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=YLhhrSJfuYvsKI/HyroyaVhtCEFmnBqhC7db3R9u8cw=;
	b=YqLJjTdmHktl2ReZr8XannQM4hocPBTaqivQEfByMv7yuLN+kWecqvY6J5yF2SKZkIEW
	 5bAby/N3AkGTDK0T43ZLWdiDf7bK1vnIhNsz486hRZwLe8cpMFJUNKs/35B4KcEWMaKvI
	 ythxeE4vRSw+EDn7Xl+Muq8gY1iZ/U5LR0QPQeSBEaMB562xQy6GymI1xF0DZSG/L1Tpr
	 vMSHIp4eAA1iYHN1DVOZBNSlB91NMq4f5z2rxprKr5tydmiHb9qfsrZKq5v21IuxKtGgU
	 zV1An4lgVsFzSrbVl8GqF+BvH02g52iR1eIJPjEWKV3Om+plegSFJ1D/nfGvrVVft9w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E1FCC1F000C4;
	Fri,  1 Jan 2027 07:20:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798788025;
	bh=YLhhrSJfuYvsKI/HyroyaVhtCEFmnBqhC7db3R9u8cw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Jm2a4jqtJ9g+8jcWo8ZJF3muC0/9KBzgDP1j4q2J33qHpt+Brb96R4mMhMhWrIo0m
	 jmtQ+LF75hRql4T2dRJC+ulhu7sJbmPsS/WVrhTL2u4hbs0E+ZjuhLLP2o4U2J++ZT
	 jz6CqcPZvEHC2HSfiMWZnnrK/wVci6lDhVG/65AqGA5UEVK5SqlVh86xzK4Zfclxy4
	 20LGe05CS9QQUXXcF/Afw+X8lT7Ddd6aOrO3q5X3F9I71+xYpEurpEmzpS668wuQ4g
	 9ekUiUpnNipNAGpFRiR6yUQh+Wze6n2ybEPWk+YsrIBvr/wG4cmr9v2fthfnGwym+9
	 damfilInSW6Hw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6D53755014;
	Fri,  1 Jan 2027 07:20:24 +0000 (UTC)
From: Lewis Lakerink via B4 Relay <devnull+lewis.retsim.com@kernel.org>
Date: Fri, 01 Jan 2027 18:20:19 +1100
Subject: [PATCH 1/2] ASoC: mediatek: common: Handle a failed resume in
 mtk_afe_resume()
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
Message-Id: <20270101-upstream-mt8196-afe-v1-1-77616eb9d3d5@retsim.com>
References: <20270101-upstream-mt8196-afe-v1-0-77616eb9d3d5@retsim.com>
In-Reply-To: <20270101-upstream-mt8196-afe-v1-0-77616eb9d3d5@retsim.com>
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 Darren Ye <darren.ye@mediatek.com>, Cyril Chao <Cyril.Chao@mediatek.com>, 
 Venkat Yadlapati <venkat.yadlapati@yahoo.com>, 
 Lewis Lakerink <lewis@retsim.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798788023; l=1881;
 i=lewis@retsim.com; s=default; h=from:subject:message-id;
 bh=cChdBuGhU3qo6kkfXdp3yR/FmUm1lXOHJkeSlcvB04s=;
 b=w2IbJb65RwueNvBMTxaf0YVB6FPUaBdNq83qtGAW5BwfKhrQdYRssLFCXfZhyGhOwhs0HFOZM
 wTcdq4r8jpUDGBTJbw8wdCLjJ5KvB71j6OISErpOPJga2s3CkWXSC1G
X-Developer-Key: i=lewis@retsim.com; a=ed25519;
 pk=CexlkDNYh7/WrDMRbcGAlwteGmxj/CqQNuMsW1iGNOs=
X-Endpoint-Received: by B4 Relay for lewis@retsim.com/default with
 auth_id=2048
X-Original-From: Lewis Lakerink <lewis@retsim.com>
Reply-To: lewis@retsim.com
Content-Transfer-Encoding: 7bit

From: Lewis Lakerink <lewis@retsim.com>

mtk_afe_resume() ignores errors from the driver's runtime_resume()
callback. If it fails, the AFE is off, but runtime PM still thinks it's
on. When the stream is closed, runtime PM suspends it and the clocks are
disabled again, even though they're already off.

I tested this on MT8196 by making the callback fail after a sleep with a
stream open. There were warnings about the clocks, and then the kernel
panicked while the audio DSP was being suspended. The DSP shares one of
those clocks, but its driver isn't in mainline yet.

Return the error, and tell runtime PM that the AFE is suspended. The
next user can then try to resume it again.

Fixes: 283b612429a2 ("ASoC: mediatek: implement mediatek common structure")
Signed-off-by: Lewis Lakerink <lewis@retsim.com>
---
 sound/soc/mediatek/common/mtk-afe-fe-dai.c | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/sound/soc/mediatek/common/mtk-afe-fe-dai.c b/sound/soc/mediatek/common/mtk-afe-fe-dai.c
index 34a6990c49..4da3522ad4 100644
--- a/sound/soc/mediatek/common/mtk-afe-fe-dai.c
+++ b/sound/soc/mediatek/common/mtk-afe-fe-dai.c
@@ -352,12 +352,21 @@ int mtk_afe_resume(struct snd_soc_component *component)
 	struct mtk_base_afe *afe = snd_soc_component_get_drvdata(component);
 	struct device *dev = afe->dev;
 	struct regmap *regmap = afe->regmap;
-	int i;
+	int i, ret;
 
 	if (pm_runtime_status_suspended(dev) || !afe->suspended)
 		return 0;
 
-	afe->runtime_resume(dev);
+	ret = afe->runtime_resume(dev);
+	if (ret) {
+		/* The AFE is off, so stop runtime PM from turning it off again */
+		pm_runtime_disable(dev);
+		pm_runtime_set_suspended(dev);
+		pm_runtime_enable(dev);
+
+		afe->suspended = false;
+		return ret;
+	}
 
 	if (!afe->reg_back_up) {
 		dev_dbg(dev, "%s no reg_backup\n", __func__);

-- 
2.53.0.697.g625c4fb2daa


