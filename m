Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796823656;
	b=K4qk82s3nBBEUFPjTlla3RZsDxDRD6Go/7JlzIscY2nNpBnrYioKgIrfndvJDJ1yqXOO
	 xCDEh75+/fHO95M49iluZZEMT1SGvnahGvJYUDhQl4P1+jWMhRhx06NLw8JR0rpv/fYy2
	 8/ocpeBUtz1Q2tejgvt6sKvgwu7Y1cGCc67LZUvWCxJgGIlW5w8baVjoyIxkMQTx0Paxl
	 O1i1lx8oHsE1Q2ug2hykj7QoQvipJOlZBxTm7CoNL3M2jfIy1S5luJB+3JkmMQNNoTysb
	 kOUqRGSY3QEZoED6F9yO+yd4QtNuCvA5RG2UYCtr6z1piP+C0cUhW4qg3dGrl6dQ5lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796823656;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gr0PTjAMu6P4Y3Eo+Ul7BlazGhzywRDyPmks4J3MB6c=;
	b=OPvdqZHm78Km4TyQrcvqkldfq4ixCfH+6Gdgm6PwJzrW8XTJ938a+NMAKaYI8DYygDTj
	 mByrjwYUaghGZ2wTRUzv1TUNkImGeocHRJY2fisrER9BrYtt3zhxuV9bRC95miygb8nDK
	 bQFZYJ014PcL9gb3XuI4ixEr5tdpd1g63ujr7shS/U6+6ebKAI/DtcbkIEecB5okcexYk
	 Qhokp7BYa+1FZFURbm+2QWR3qe3kVw7q13IimejMctMd72q8yC8A1IAoLgA4yPF67FrHQ
	 DBVIVFoJGzN9IwvO58uJ/eRsxjVDe32P5zHwBs8bsMVeKHODf9+lnG/H2dmwXIvvUnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H1RQQd5v;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 920B0606A31D
	for <linux-sound@vger.kernel.org>; Wed,  9 Dec 2026 13:40:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 920B0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H1RQQd5v
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-33fb4680717so2096354eec.1
        for <linux-sound@vger.kernel.org>; Wed, 09 Dec 2026 05:40:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796823656; x=1797428456; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gr0PTjAMu6P4Y3Eo+Ul7BlazGhzywRDyPmks4J3MB6c=;
        b=H1RQQd5vTpKs+xwBFcrZ2q9i5pgfxerrJUXGG6hJxRWM5weATAPMuNCFyxEKShvXfo
         1+0ajc49M74yXfeXtVF8mrSEmmKCJrfHD+k3iU17oA+VyUCp/RPESiQaCiZljczv5uvQ
         bt0A3sAr7BdMW8lJbzHjX2fNKSfIxHk6+OrfHN8IaNQ94i6e9zNiBVXJoGuOKytJVOAO
         BUJAxAzNh/KOb5tMTlzhKDZRrDcgRtPgj5jNMWidVETvb5H/La+zBvGfolA3OoLAobkQ
         o6FJEUAQlHmBuuTAJbGuZHmOgIJMbH5mLdcbLMftfvn2fdbv+96ZCeaF/wWo4cM7D+P8
         uRGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796823656; x=1797428456;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gr0PTjAMu6P4Y3Eo+Ul7BlazGhzywRDyPmks4J3MB6c=;
        b=zoApKEE2WQgo1ptTqTIqdgSicYThrIMO6USl/oouawa3zeAK26pNviJN3PWNhR/s/f
         Yfn/ePCc0IecE4xhfmrLArwoAVxLw4EgLPCyk0ZJ948W11VP9WXu99j8a4wl1i+6kudB
         59Axm7vUMP2ItLD7uDqlyeLQYTP0NsvsfGlUNB0pCS2K4RoUoHkCgqneIohAA8sQ8DsE
         1bk1/1niz6eb6oAfv0vnPrBpiWeAUADptgoEhuZCdm75ngp8Qi1ACVQvTUqF/SeZ0NkC
         QxjV7W36zXDDlLNlSrEac+0T1zBzW2pr5vQSyzBHRHQuisoqtUP1DfjpsrUhfAII/rFa
         H48g==
X-Forwarded-Encrypted: i=1; AL+hErE3MaFJlhe5DHPGCtk7ATJHLnnKQJlg6ww23JryPheKix404xzh5fMcsw+mMejFIpSz9Pldaf0MAxwjBA==@vger.kernel.org
X-Gm-Message-State: AB4q+uF0EACZ7kbqFUwyJnGCS5CXm6W9F/qUybRm7IAi4JJaO4XLIrWm
	+4RJtxuWttzOhL5ZGWtAlFUcjDcqepHDpQbmZVqFPUqIvf2za1mg3ldh
X-Gm-Gg: AZFdTZdP39N7iKVoHuiZQDpRAkc77+KVsYW9MBeLd2j+YJ6U0TB3vBt7wktN08K5cQ6
	kyQyB8Af1unBQzBGVvY+HVKKQOQHGBI7apyWKIbppplSfmGNNrtYcT8shhIhcljRGm8TicTYHzF
	D9dh9ydyCtQ3SvX/h1a5gsrSphLwJ6f7w+VElMLLttnZmEQdZvqecILjAorip3Pc/5iNwr6iOQt
	IV4eMvbTrLEsmgMKWHefr1I8sCm6RIj40JUrrEWSyqXjGT5yI9EclxFWsyJhcBf2Ty6FFuX3nXo
	UnTKbACD1WQY+oNRwb8wfu6o5/D44guJYuuDzrTYJ76eR1C+bDPNOX27VVoExxfgQxQryL+1SLx
	cdohaYs+97oMdyMJu9D5xdvVxbdAoaVG0jG6MBaq9z+sqzC0jtG3ulZq3DYfOzBj7PiXekppwQr
	NHFMtLfWc/DCkClC/iNdZrZfdVFC40M3xthku9Tterc0SyAHeq0IhSBZ8SNmxAYk+PerlSzHsjK
	oI7BQEqb23F7yG5+g7d8SYYT4fHrzaE6d5Fo6ZYBBFMWto5iIk0D5mFsSK9+jNz/PBdoUUqH7cy
	e33Y5M6JYlMq+bVGB3Y5Av9ooFQtxrEeR5ICl+0NMDV06tOmy5WdZSldYJtPNfBgYJkk7XwsPyw
	VIYIQjw0RjXddYoRJ/1TPYVp+ZOfS1flsKN5xj4QcB00R2WP3F1H41+NX4aYKxZwO+K40FlvCX9
	94
X-Received: by 2002:a05:693c:87cc:20b0:369:21a:dcca with SMTP id 5a478bee46e88-389bc319597mr2404435eec.10.1796823655681;
        Wed, 09 Dec 2026 05:40:55 -0800 (PST)
Received: from localhost.localdomain ([2001:ee0:8204:a678:ac50:3303:1047:e03c])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befc5d03sm8341897eec.25.2026.12.09.05.40.47
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 05:40:55 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Oder Chiou <oder_chiou@realtek.com>,
	Shengjiu Wang <shengjiu.wang@nxp.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Support Opensource <support.opensource@diasemi.com>,
	Linus Walleij <linusw@kernel.org>,
	Cezary Rojewski <cezary.rojewski@intel.com>,
	Peter Ujfalusi <peter.ujfalusi@linux.intel.com>,
	u.kleine-koenig@baylibre.com,
	Arnd Bergmann <arnd@arndb.de>,
	Charles Keepax <ckeepax@opensource.cirrus.com>,
	Sebastian Krzyszkowiak <sebastian.krzyszkowiak@puri.sm>,
	amade@asmblr.net,
	Hemanth Selam <hemanth.selam@gmail.com>,
	Chancel Liu <chancel.liu@nxp.com>,
	Kees Cook <kees+treewide@kernel.org>,
	Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
	Myeonghun Pak <mhun512@gmail.com>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Wentao Liang <vulab@iscas.ac.cn>,
	Tristan Madani <tristan@talencesecurity.com>,
	patches@opensource.cirrus.com,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH v3 1/4] ASoC: codecs: wm8994: Use devm_pm_runtime_enable()
Date: Wed,  9 Dec 2026 20:40:22 +0700
Message-Id: <20261209134025.1269-2-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.37.1 (Apple Git-137.1)
In-Reply-To: <20261209134025.1269-1-phucduc.bui@gmail.com>
References: <20261209134025.1269-1-phucduc.bui@gmail.com>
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

From: bui duc phuc <phucduc.bui@gmail.com>

Replace pm_runtime_enable() with devm_pm_runtime_enable()
and remove the redundant remove callback.

Reviewed-by: Charles Keepax <ckeepax@opensource.cirrus.com>
Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 sound/soc/codecs/wm8994.c | 18 +++++-------------
 1 file changed, 5 insertions(+), 13 deletions(-)

diff --git a/sound/soc/codecs/wm8994.c b/sound/soc/codecs/wm8994.c
index 8134be7277f6..77bff17147c2 100644
--- a/sound/soc/codecs/wm8994.c
+++ b/sound/soc/codecs/wm8994.c
@@ -4738,20 +4738,13 @@ static int wm8994_probe(struct platform_device *pdev)
 	if (ret < 0)
 		return ret;
 
-	pm_runtime_enable(&pdev->dev);
+	ret = devm_pm_runtime_enable(&pdev->dev);
+	if (ret)
+		return ret;
 	pm_runtime_idle(&pdev->dev);
 
-	ret = devm_snd_soc_register_component(&pdev->dev, &soc_component_dev_wm8994,
-			wm8994_dai, ARRAY_SIZE(wm8994_dai));
-	if (ret < 0)
-		pm_runtime_disable(&pdev->dev);
-
-	return ret;
-}
-
-static void wm8994_remove(struct platform_device *pdev)
-{
-	pm_runtime_disable(&pdev->dev);
+	return devm_snd_soc_register_component(&pdev->dev, &soc_component_dev_wm8994,
+					       wm8994_dai, ARRAY_SIZE(wm8994_dai));
 }
 
 static int wm8994_suspend(struct device *dev)
@@ -4789,7 +4782,6 @@ static struct platform_driver wm8994_codec_driver = {
 		.pm = pm_ptr(&wm8994_pm_ops),
 	},
 	.probe = wm8994_probe,
-	.remove = wm8994_remove,
 };
 
 module_platform_driver(wm8994_codec_driver);
-- 
2.43.0

