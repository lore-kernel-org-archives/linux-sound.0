Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797877401;
	b=KcSX+cfOx/r1fqIC/1hLWsSOSOwcNgxm7h+iS0rYTAfAE90OrP8+9zDaKB/SjfWaMSeM
	 wZIgnmNipyoaj95qj4+blNR5sfEawzruKmI4suKViHnsUl9/JByT5+dplOfF2fq+30Kuh
	 Vll9a3wRtssmI8ZoJWGND7psRZg5QNkYV7cMjYN+Pzh1yBPqX7EG7/UAb83tvrdxggw4J
	 MfJ/Mz4TP40QNPjODopv/5YVw3omR7d8rHwEwsctem6EXYQ/JUnseubJsXxf7OftVRm7D
	 nhqL/tds9JmWp0tLpY3+WfIfQ5DzQKZUATCPzloGjxioNWEuO6PHHLhq68S5jwnOOpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797877401;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Developer-Signature:X-Developer-Key:
	 Content-Transfer-Encoding;
	bh=EGHO56o6rHWI6i9N+GMyzaD9PAMXFNbP6/vW9zguuZU=;
	b=OjUWLGE60kqZeqIDXR31egLm/P9PVVF5/4BwvCa+TUxS3OXKIZ/d7Ic0EAgeO4tggdZp
	 fM/ibZXAFuSeE1b6wt8KAzc5S8T/7r6/hF5i4RdbttHIXJxg9bRwmqrZmkrJRohN6mmXE
	 6uyNbJxlaNW/MzeTp4mvvkVX1m9Vzxl6BbANiv5ExgdFl9lZ1qZ8KnMB7h4HUVb+UZQ5K
	 B8fbCUFa+KQZEEC7ROnMDxzN8kxgt00XR61VWRugjVSmTpcQMk+YxBkBjEzjeAUMEpKBD
	 UOJ2wvEp3b/q3UKDoI1A92BCuYLUtE8XJMRpbrcuKUjmYnI12yunvM9o5TsUhOWUTag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b="GH1Oe4/k";
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7747606F9C0
	for <linux-sound@vger.kernel.org>; Mon, 21 Dec 2026 18:23:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7747606F9C0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=GH1Oe4/k
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bdb24bdafbso382275e9.0
        for <linux-sound@vger.kernel.org>; Mon, 21 Dec 2026 10:23:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797877399; x=1798482199; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EGHO56o6rHWI6i9N+GMyzaD9PAMXFNbP6/vW9zguuZU=;
        b=GH1Oe4/km516ca1lcz80aWHuwdW2T3yRdTuXmRNQ2i27LDt7wU4MCFfNPgbHwtIji2
         pmtMQQs+HDTBpWcitLm8YZKF3cR02A7RNFxmy2j9yWixW0fDn3I7jxAwemuaigqWqr3S
         bmsuG6wOL3d3IAVZm43ESIpzNMdEcu6BPfM9wnUiudXOX/HpQI5YQOZlNtWZAcFd2zJ+
         pmbw/lADdRcFGqDtwM0kv5YaoPgzqtymWvHQBfRl2nLaP59WVAZt+mZ6Q4OWkQsAQz+7
         P3krhghFpyVuyYY63W+3l5FJYLdnJJk0XnmksgrvVwAznhCJl0ayLBB2Vh8EmrbJiGVd
         G9cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797877399; x=1798482199;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EGHO56o6rHWI6i9N+GMyzaD9PAMXFNbP6/vW9zguuZU=;
        b=cKBfXEhX9rDqnpTsjQyf+OSxWvsSEgbxICZl+KyJup+7Mgq7k9CraioL9fdPZmb4Ye
         8xCO0QFycI6bK60m3VuKaTotP058hp6SHeP3V4QHTdKPyRAPBgFCDcwUz1yGIUtdShZ0
         LBk1tmbKEcVceFsoQ0MbLMMsPlt8nyDKbGmNJ1Ts8qZv39UBCQKljuNawOt93OSDKlsb
         MhaW6emM4iUFtfwb3JMX/Yu8djNQm6d4saaZ00XA4qYA+uvaNNrsNgqBw3hfseJrwdP+
         8cFPSVVsSmX3KTfQ67vCa1+9XJ7JCpWA9sgrGiUwtQLD14TWr11HpGkDYVFkaDj3Mrgq
         CUEw==
X-Forwarded-Encrypted: i=1; AL+hErGbWdRzM9XoAJZk4e3T7ELCaVZGHkY46uhBQgY4YifQU4J/FyTtNtmF1bUwg/gooso2X/BMz+9LGIYdgQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGFJehutskmnCZHdIhsKlPT7up/iOjxvG1NX9RzpphBTqwqgpjk
	gfZI0YYVA7hC0X1D0iuqpg5BcYX4ZGlotZSZNWW6YfUP+010QOH9cUf/ZdwCPbZySDr1q9PAhMr
	gO8fhE4E=
X-Gm-Gg: AZFdTZciWt8Nir5mK4rCnh+TieyDd1nGSRdHfTmWIBiMDE1SST1HaY9Qez9iDTnbVM2
	k4N7U2lwOUKxKqxgfFaYD1uT7iZHrsZ/CtVnO4Npxz+Ogte9+m5Vu43x+Cvna7tyX813IGWoGP5
	y5AB5i/hLV7dloMflbeEunisYf8UaPzT+9xXdSM3jt6qT2NmIO0WfL4C3fk86OT1xsjd26Ng+us
	p7/KUqo98J1eMZpNYa0sooZ3FxDcwV4KyBjQcm4830vNixO21zK1kIiNnHq4wGARf9rA1Lo7fLg
	zuPe9lAgvs13lcBhzVYZJ+uzDaTrZRqhmK4/kdkyFRC0+WRYGRUpuiz0B+QWKa8iZlE/Z8GNLI9
	B7FukumKV5nQ/LiH5bwW3egB2WD21MCP09+lmEfzHyuq0kow/qwOZ2GH8QxEd6qbra/ObkbHiWz
	tgwqbGNqfa2avWTIS+w79E/XenLdZWfowyK9QClL8SplLuVH+ZDOGR3sj32u7CWp46VW5PaGpKy
	HWRQRsadDKFM6NY2kVnnBu6BKY1/C+mo4Y9pSnhG/VAGZthRsXSDKm/NR/PGd/rUriaqyo/wiDS
	svnPBlw+38jGOZ0Ng0VBFmemFK6nv78B6WWPwZAprdKxZ8OsTd5jRMUjHvU47Hi3pUKZXPg121d
	21lNfAZqgwBAwHUHdZfhYQeiCt2eogq75vtPW/g==
X-Received: by 2002:a05:600c:440f:b0:4bd:bb06:c608 with SMTP id 5b1f17b1804b1-4bdbb06ce77mr70967635e9.27.1797877399067;
        Mon, 21 Dec 2026 10:23:19 -0800 (PST)
Received: from localhost (p200300f65f125a08a1e0613b61f67ce7.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:a1e0:613b:61f6:7ce7])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46d19f1sm123091815e9.2.2026.12.21.10.23.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 10:23:18 -0800 (PST)
From: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>
Cc: Shenghao Ding <shenghao-ding@ti.com>,
	Kevin Lu <kevin-lu@ti.com>,
	Baojun Xu <baojun.xu@ti.com>,
	Sen Wang <sen@ti.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org
Subject: [PATCH 1/6] ASoC: pcm179x-spi: Explicitly use PCM1792A instead of 0 in device-id array
Date: Mon, 21 Dec 2026 19:22:54 +0100
Message-ID:  <e10d43136d3ce233723117735bcdaf5b42fa6e05.1797875522.git.u.kleine-koenig@baylibre.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797875522.git.u.kleine-koenig@baylibre.com>
References: <cover.1797875522.git.u.kleine-koenig@baylibre.com>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
X-Developer-Signature: v=1; a=openpgp-sha256; l=914; i=u.kleine-koenig@baylibre.com; h=from:subject:message-id; bh=4TgZURN10wizCJXTTvn8V3SklSSVh/BPf7+qDRQp2p8=; b=owEBbQGS/pANAwAKAY+A+1h9Ev5OAcsmYgBrKW6AXPSOjGoKKHOSxw5FvE/q/UuEDMFyEmq9x 9EHB+uKfxGJATMEAAEKAB0WIQQ/gaxpOnoeWYmt/tOPgPtYfRL+TgUCaylugAAKCRCPgPtYfRL+ TqmaB/9ZCTVtICX6AUsmA89WoK34BFMvBQz4LbMCZAZ4YBSJia8o4CiTy4HWB2EdUprQ+osM+kn D5qY21BTQGgY/LElylZBjDn5cWPrXyNaT6qdIoSGUctF0+I5OKjeb2+qBiNO8/rTlZvmRrvwoYh AST23T8VykiddLtr+3dw0O1vHV/0bPwRoNaQ/ryljMiRFpgXOsRDN1rHRG88eoYhIxyyPStUUQD CcQIS0G/BwATqRuvCVHbGKcqKreTD9FpV/rXlzYx4tdPYltMoUKAtcGbrZWrxqBvp2HPvRPxVCs 7OJcKXDYqzXXW4UkupERx3VdG7/sAOGekp+c9RdQ4svGP5jV
X-Developer-Key: i=u.kleine-koenig@baylibre.com; a=openpgp; fpr=0D2511F322BFAB1C1580266BE2DCDD9132669BD6
Content-Transfer-Encoding: 8bit

The .driver_data values are used in the driver and a zero is interpreted
as PCM1792A. Make this explicit in the assignment.

Signed-off-by: Uwe Kleine-König <u.kleine-koenig@baylibre.com>
---
 sound/soc/codecs/pcm179x-spi.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/sound/soc/codecs/pcm179x-spi.c b/sound/soc/codecs/pcm179x-spi.c
index c1b8a995f2ab..1ad2d7bf7805 100644
--- a/sound/soc/codecs/pcm179x-spi.c
+++ b/sound/soc/codecs/pcm179x-spi.c
@@ -38,10 +38,10 @@ static const struct of_device_id pcm179x_of_match[] __maybe_unused = {
 MODULE_DEVICE_TABLE(of, pcm179x_of_match);
 
 static const struct spi_device_id pcm179x_spi_ids[] = {
-	{ "pcm1792a", 0 },
+	{ "pcm1792a", PCM1792A },
 	{ "pcm1795", PCM1795 },
 	{ "pcm1796", PCM1796 },
-	{ "pcm179x", 0 },
+	{ "pcm179x", PCM1792A },
 	{ },
 };
 MODULE_DEVICE_TABLE(spi, pcm179x_spi_ids);
-- 
2.56.0.rc1

