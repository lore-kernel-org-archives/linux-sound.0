Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796375125;
	b=23xnHkSgnAHbCjt4ngA+Uc1nNAsW8Lx+jq4YTxphc/jsFNicxaNOv2CymbHwJ4sC6sNF
	 bpytvFtqYPG2SZ/F4RYbqMGB8Ukgw1OKWqOtE3XujXk0QZ81n8MeLjFs2ZOy/2698y9+p
	 sOM9ln7B185awLQcLbcBRTYszREFE6FJlykmNZTYmbxrl7vLdbcgw8DCfeGSH1icHITMR
	 kR0idYX6yYRcIYHxonfpUP7NVYM6UvktFBa5CtDenoBliwXlZ7+6gM1sOw7738PbOyMZo
	 1jU7aoeXR8nu1d/G5taqLMR5EOSy7Umme9a8I+meSyA8X7D996vm2luIN4iweJGt/ZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796375125;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5Din56Bd59oG4t85R7MamUMBlmctptNNQUe6rqkwsUQ=;
	b=EDkWXxYHRlrSk5HsYkSltTFoAraRImk0Em4LS7VQnzohyyoFyDaO3qulQs+22v0SRk/J
	 k6AS+Lth3R85R0pCVqJtfVlrrLgihNxgtxlfh1jotHJrmrJaTt/CPgluoOW0zGbiCTUJg
	 xh+nwdfY5Wwqk1GxmC1xpzlQOqnM6d8ZCh9x5GXvfHDI4iG01Rj1seWETwmXVF30Z3mhu
	 hDJBv8ALkhMrXzsL5ha5DBGUUXRbce+izxOPz1inAQOOZQYDLy8mR/q7jBAUtx/wzq9r0
	 Yi65TyodWMKkXiekt4XEIWmH33jR9JlwOakTMgzKJFzcs07dWFGu9vhOt4Nbkgp2GAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HQ9j8BZ3;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21E48606A682
	for <linux-sound@vger.kernel.org>; Fri,  4 Dec 2026 09:05:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21E48606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HQ9j8BZ3
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so1227998c88.1
        for <linux-sound@vger.kernel.org>; Fri, 04 Dec 2026 01:05:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796375124; x=1796979924; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5Din56Bd59oG4t85R7MamUMBlmctptNNQUe6rqkwsUQ=;
        b=HQ9j8BZ3Bna8J9GvHvQSfIC0MAsGpiAXLkEjEQwmiEnOFNfw7L+lh30sp/IN3YJwAz
         TL2uu7XnE4aCXUjvGzJ0bdeq8lSgGabSNce86UdHzKsw4+KmpLBkyrHiFEBUo6m4P28n
         AicmcDv9vy5wMdpQKuCLrQjcGrkcIp8/hW0cpQsDKWZL4E09xwa7hsv3YosuduZYSdOL
         D4HnV++2k0NY0Mb6h+z1LFpFfx+YoeJCpXG+n3OID1LIqzT4GqDGqrvhEntjZpOqY4DZ
         hnlp1F+dLiyoGct/OwsXaY5kgOxWGpc9rIAd1tVEI0jRRhy1G7WT6sksgwox4+dtcBKy
         xWPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796375124; x=1796979924;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5Din56Bd59oG4t85R7MamUMBlmctptNNQUe6rqkwsUQ=;
        b=q7u2+1fBBMUKvNmSJKR9Bsjav9J3u/8/rgk9/X52yMvMyume4blKw1aJ/D22iRsbs3
         wgH0pMEh3o33YyXNXPV5kitsGMTdkZRjaTz0TleRXSYc0W3gCQhu7m+aTt4NG4kvgKC/
         gr7afL6Gu7+qKtQz6Ma624aSL8Lkcze8nvoazQdC/lUUcpdcae9b723aDT9ejUyGlnar
         meRBHY5n5XwJfgROPm7mcsj/xjVaiQJkYJ/vjp2XZeNN5MT/gy+WPYK3nPzISWnoT6Ez
         bqvqJ2e4cPZ4+Tzq/tNcvSzNkmiWd1wmZRhYpxB227LDGQtdJ2EYbP0Eidb7hI4StgIv
         1+wA==
X-Forwarded-Encrypted: i=1; AL+hErEfQbdLnsoFyoZAdyMiLUlNLAj+RJLqdyPTSxN53hV9VKs4+tkcVlJB8SMrKAmmZEQNZh9paXJVU1TY8w==@vger.kernel.org
X-Gm-Message-State: APuU4Z/O4yZ3PgfbDxqOFOPPIWNxmGEo8/VdaTrlUH0HEowvlUjKuFzz
	tz7TzyQ6SCp7LHqq1PvpGjTGEBiS7crb0ycM00EDqeoYr7Z+xwrr4HsH
X-Gm-Gg: AZFdTZdzmNZnmKIfeQREIWhczr7KIP8j20iK4B3u+a+mwje2X1IhxtfMwpSqdCkDm1j
	PxerU+1UdEqRrQcYvCIRweAiNWwb6FKNj4ulqGCgOsRQH15qb2VWmdEk/SL3wpRCQQWnNhoWqi2
	BUtuFUuDxQK35Q4489D6RIgKL1K+j14prDKWHRr4NJeCnbqzA/cP/GYT+8qZFxvPhEmRTGVgmBm
	yUjv9shydRlkoA03AUNipi8e7LyeCFJylKagAAJXU70wuvCQe38S70uPIgMRmIbZCw/kTVBPkRk
	6Ri/6orSnjB45icxm4S+ytg9mrhAm6zHu8YLo7rh0k8xgGrBSGhZLa5NyuT0zD5ehzuMlyh0ZyH
	S30I9rNYnS7dTRlEZgb0HwTuzBXequYFKx+7Y53nQG3iaIiJHvT6Ss09Cah2L57Rp2kmNftl1pz
	FogjM7b34ljqWV4ChvVdspgZDSCduQfiJeb3tW+1I/cyDVhnx/Xa2RD3FFRmESmsN2d2/DodsVz
	IA0lzJz3K4N76KX2hK7HjuHd+0pHzFf7GQEtVony6nuZZt/PObgslainc0Nrbi2X3BwONCTlupk
	RZiVeLBymA+TlHBj+s/tRBTgdwa5H7ctL/X1Xa5+Nnize5sjFHR9
X-Received: by 2002:a05:693c:830d:b0:386:c4bd:7ff0 with SMTP id 5a478bee46e88-3875212957fmr1453635eec.13.1796375123986;
        Fri, 04 Dec 2026 01:05:23 -0800 (PST)
Received: from localhost.localdomain ([103.149.158.169])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c602sm8639193eec.7.2026.12.04.01.05.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 01:05:23 -0800 (PST)
From: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
To: sreekuttan2156239@gmail.com,
	perex@perex.cz,
	tiwai@suse.de
Cc: linux-kernel@vger.kernel.org,
	linux-sound@vger.kernel.org
Subject: [PATCH v2] ALSA: hda: Reset jack_detect on failure
Date: Fri,  4 Dec 2026 09:03:00 +0000
Message-ID: <20261204090300.3099-1-sreekuttan2156239@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261204074922.2913-1-sreekuttan2156239@gmail.com>
References: <20261204074922.2913-1-sreekuttan2156239@gmail.com>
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

Reset jack_detect to 0 when enabling jack
detection fails.

This allows a later call to try enabling
jack detection again.

Fixes: 01a61e12b460 ("ALSA: hda - Create jack-detection kcontrols")
Signed-off-by: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
---
v2:
 - Add Fixes Trailer.

 sound/hda/common/jack.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/sound/hda/common/jack.c b/sound/hda/common/jack.c
index 6b8aa1a6c008..9fda0bdd97e9 100644
--- a/sound/hda/common/jack.c
+++ b/sound/hda/common/jack.c
@@ -364,8 +364,10 @@ snd_hda_jack_detect_enable_callback_mst(struct hda_codec *codec, hda_nid_t nid,
 	err = snd_hda_codec_write_cache(codec, nid, 0,
 					 AC_VERB_SET_UNSOLICITED_ENABLE,
 					 AC_USRSP_EN | jack->tag);
-	if (err < 0)
+	if (err < 0) {
+		jack->jack_detect = 0;
 		return ERR_PTR(err);
+	}
 	return callback;
 }
 EXPORT_SYMBOL_GPL(snd_hda_jack_detect_enable_callback_mst);
-- 
2.55.0

