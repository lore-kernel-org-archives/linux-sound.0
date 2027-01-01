Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798787960;
	b=0cRyyOrqk1kJqZq2C9wFzgWQNpn/7fYFsN3XxkyVZ5MWzCeqIamrGExKrz8WBdczfncA
	 1DY0RQ/2FLXeYmnRloNj0JgX8/EyxRIwyws7YrH/Up/zKQokvTV2LON9WZ6S1qZr41lZV
	 Hi1loP5cw90Cqcd76w4hULdBSecgxkgr5AeEiQO95N9NhyxZAkH+r7eH4yexY4G8YjjuW
	 /fH7Dh4zDG65uS+aM89xjTa27K8C2rwDzaHFmcLwy0Pbfo03GztEu5xgGikXi69MTHtTg
	 1wfMMJvz5opVH14J0itLsCPw3VL58bnaVZ+Lla1x4bdzHX6nuYvm3zu/kTjrP4tTaUA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798787960;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=9hzovB43zT9OZAAc7qJo8XFn8uJ2AhyRTQTxK88U8qE=;
	b=MRvb3eNOe3oLgXWRc+O3NMO6EkQGnGFmwpLsF8hY6EpbDsptNuGUFHvpEGMzKMa0Iok8
	 CzcCb2S5/GrviY+NSxlxIlsZ61nyjrK/86yASUNM7IeEDV4gSoX37oLX42xtv5+Lbf+2f
	 +/rvgdwyXTB7rlTEFV/X23OFCDe+F5TH2fdXB9no5UOIm2HkoR1stl4NS2/pRHAgyzCKd
	 bKLKajmMQW0mEhbXlNsqPuu+4j5N7pxkMofDLyB6KA9QGnCwRUN1g7ea8w3+nl7wxHJGi
	 7ST7ZZpi59h8AjGxMdTvFVppPof0iSipDvpfz3yg6GqR26PSsfn3iqW7cnL86i7SL9A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UPZgLIi5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CE86606A685;
	Fri,  1 Jan 2027 07:19:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UPZgLIi5
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798787960;
	b=k/kyvxMS9pyobPzR0ikIMmppyOjP9+lyksbr8TdxiBAf/lGRnS9y8aFYrCaKbB6uGtZR
	 XMbq0rXjX04O2sv23T//1/b9tMdznlFaR1IJ++PAVu/laznFEO8sU9eNVyv89ERd9EpdR
	 gs9szTSBgUhIHPKMQIvmAf8ydPWx7dQQ7XZAlXvClkZ8l+cEGSIj+L/XUHqG4jtgOkmcl
	 bqF5K+Pb9XudJZOEJhc8vioRHMhO639gqvz6s7zC1c1dFEtnWkFpdwSsb2ar9rh8HF10R
	 tI0FDhQLVX3RBVyubzg71EUO+O2YUtEx+p5FYGgAbpB7sfNlDGDST94GjBrvR6D6r/w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798787960;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=9hzovB43zT9OZAAc7qJo8XFn8uJ2AhyRTQTxK88U8qE=;
	b=h0BLfpzaWkDs5mHvtJSH0GmZIvzGxNdXmivWDBDTFV5O1ifD/2d+7Hhfmf3iBiciyVdy
	 HuobXg//6j0Y7ZYpItkmT0uJZsj3lcjpd4IJ4ICzOJAQfZFMyIaI2PF26vxMh3go8cOM5
	 CuOpxrNhngMP74PDxBjpif6DKGmPY+ZtyV288TMNUqcHQTU+T9f81Cpb2IUu1S8kEt5E/
	 ZMDI0HLVcEA8y8Uj9cZ9j+nQXS6JYDj2d+MxSvYqtUKMzJSzURWt5ozh4rTx5Vmc8CZN1
	 YNiH1Ar9EdXsoltfSt07BPpYvkZPDoZ5qyZFoNok418xJwsJrsclhr5x/PTDsHZhxpQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 88A5F1F000D0;
	Fri,  1 Jan 2027 07:19:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798787960;
	bh=9hzovB43zT9OZAAc7qJo8XFn8uJ2AhyRTQTxK88U8qE=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=UPZgLIi5yEcyUpHu916CADvJPN8akk+6/bU71ptZB3ssM2owKjbQ2KtY9c2IqHfqk
	 byM2cvGHfwRtUJLSP9UbizOiirjqtRoBuyzkqw9Pgc+WbchhXfrtuGpx4OK8czHCHe
	 Qv7LrKd6fPg4J6/tVLpi5u5mEj3fzWBX+fZeAobNJLCfJPl8MUf2W5dpxxUgT2oqXM
	 rcrillCfEjUbPh+HuRaKt+6McixPfbDBH+Q6IiftL/PzPt1JoO365SliVQD7Ada897
	 s2k1zUlnMoXB2PzM531ophAzNhReL8zxH/x+aY/rtK0trUb+aD3AwfF79BgXxdw1Hj
	 ftTqd2jgjcP5w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D7E9C55001;
	Fri,  1 Jan 2027 07:19:18 +0000 (UTC)
From: Lewis Lakerink via B4 Relay <devnull+lewis.retsim.com@kernel.org>
Date: Fri, 01 Jan 2027 18:19:10 +1100
Subject: [PATCH] ASoC: mediatek: mt8196: Don't disable the AFE clocks twice
 on removal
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
Message-Id: <20270101-upstream-mt8196-afe-clks-v1-1-806c2bd8640e@retsim.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMTQ6CMBBA4auQWTtJSwgUrkJclGGqo/ylU4wJ4
 e5WXX6L9w5QjsIKXXFA5JeorEuGvRRAd7/cGGXMhtKUjbHG4r5piuxnnJOzbY0+MNL0VKR6dG5
 oqQoNQc63yEHev3V//Vv34cGUvj84zw9DqfsufAAAAA==
X-Change-ID: 20270101-upstream-mt8196-afe-clks-c6d88b9c4f7c
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 Darren Ye <darren.ye@mediatek.com>, Cyril Chao <Cyril.Chao@mediatek.com>, 
 Lewis Lakerink <lewis@retsim.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798787958; l=2167;
 i=lewis@retsim.com; s=default; h=from:subject:message-id;
 bh=Q5eChSW2hKb3DjME4nMtS7jFQNq8ZvvcKL5sKyOL8kU=;
 b=QgEzlFvVuErL/1JCeN02gxgFNC4HnMN4kj4DHwnii2+VgVGTEyCAKCp5xx+tYomF/ItRk7tIk
 bbvjmrj3LkrBsBYNTIa2ia/xHhJWZJ+URhpS4jbISBHRV+A/7KO/L8L
X-Developer-Key: i=lewis@retsim.com; a=ed25519;
 pk=CexlkDNYh7/WrDMRbcGAlwteGmxj/CqQNuMsW1iGNOs=
X-Endpoint-Received: by B4 Relay for lewis@retsim.com/default with
 auth_id=2048
X-Original-From: Lewis Lakerink <lewis@retsim.com>
Reply-To: lewis@retsim.com
Content-Transfer-Encoding: 7bit

From: Lewis Lakerink <lewis@retsim.com>

mt8196_afe_pcm_dev_remove() disables the AFE clocks when they're already
off. Either runtime PM has turned them off, or the function has just
called mt8196_afe_runtime_suspend() itself, which does the same.

So the second disable drops references the driver doesn't have.
Unloading the module warns that vlp_audio_h, vlp_aud_intbus and adsp are
already disabled and already unprepared.

Remove the second disable.

Fixes: 57513aabfe5b ("ASoC: mediatek: mt8196: add platform driver")
Signed-off-by: Lewis Lakerink <lewis@retsim.com>
---
Unloading the driver on my Lenovo Chromebook Plus 14 (MT8196) gave two
warnings for each of the three clocks. With this patch there were none.

There's no device tree for this laptop in mainline yet, so I tested this
on v7.4 with the cabochon/linux rauru-7.3 patches and some local ones. I
built the sound tree's AFE driver as a module for that kernel. On the
sound tree itself I've only compile tested it.

From reading the code, mt8189 looks like it has the same problem. I
don't have one to test on, so I've left it alone.

I used an AI coding assistant to find the bug, write the patch and the
test scripts, and draft the commit message and these notes (see
Documentation/process/generated-content.rst). I've reviewed it all
myself.
---
 sound/soc/mediatek/mt8196/mt8196-afe-pcm.c | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/sound/soc/mediatek/mt8196/mt8196-afe-pcm.c b/sound/soc/mediatek/mt8196/mt8196-afe-pcm.c
index 1194f0557e..5e4f45a3ec 100644
--- a/sound/soc/mediatek/mt8196/mt8196-afe-pcm.c
+++ b/sound/soc/mediatek/mt8196/mt8196-afe-pcm.c
@@ -2487,10 +2487,6 @@ static void mt8196_afe_pcm_dev_remove(struct platform_device *pdev)
 
 	if (!pm_runtime_status_suspended(dev))
 		mt8196_afe_runtime_suspend(dev);
-
-	mt8196_afe_disable_main_clock(afe);
-	/* disable afe clock */
-	mt8196_afe_disable_reg_rw_clk(afe);
 }
 
 static const struct of_device_id mt8196_afe_pcm_dt_match[] = {

---
base-commit: d496a20e49f7b4fe3c376e9364d70e107600b9a4
change-id: 20270101-upstream-mt8196-afe-clks-c6d88b9c4f7c

Best regards,
--  
Lewis Lakerink <lewis@retsim.com>


