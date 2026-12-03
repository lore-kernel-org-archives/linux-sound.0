Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796317733;
	b=ydt8bV3qAv35clccmYLkr0nAH1SRhWJ6cC6lnX8X+N4OV2prx/6amlvHYtbaei/vS43a
	 orKfqMrxQBlQ8XFHFWjx5ln+aX+/2p7vnOGIs9iOYqMbi3S9ow8cWeamXNcvB3ZHCR50Q
	 IWQYgbt+Hw76heuswkrQ5gIilcpXOSPl61ON97brqEJDamEdXdKFLuDw0EvF05md6hBOC
	 HaJxDUDQuStlzDRslI+scDVgllOEqm7fyBngMNqCOZnMF3L0JdA0ObtQ2IUH5HyRmi5oF
	 6/eD14BM1xPlQJrq0d+bqay4FKyf45nztq/R6/TM+seOHNdXI+1tZkQNzV+nVXTLtnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796317733;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dGMCy79H3FoJd1t2diZUyHpcwgnfTmQGaBJ6Qtun++w=;
	b=S+e5NyyRi/xPLGSUM4tG4Wt9InCC/92NY9b2mYBlGz+rbBWgR5GoQR3RAoLdSTs3Elhf
	 8JSEr/u169wd4frE/7syVOlYErpNGrAunc+lGyTIqW27/Ezm9R6VytrYutrGrD+b5kTT+
	 lQG/xPWLSNUEjexk9ScAmhNdRAXED6W36NbGMK0V0s+zeiVIGZOMfXa2Z6J5mv1eQXe5p
	 CSJF/OCBAF9az/dzXP+UmndTe0+NwbiAG65ZKWpQDcn43CI+LAsOSgQfsZrkLV3j6hz0a
	 YolrTTOwwAJSgFbYpcFKbcqmHL7wqYrIjeZum9Qyewbe/924UZFr7qnh1wMJKcRz46w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=05P06dUt;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7763606A32C
	for <linux-sound@vger.kernel.org>; Thu,  3 Dec 2026 17:08:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7763606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=05P06dUt
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-14394530ec6so10823909c88.1
        for <linux-sound@vger.kernel.org>; Thu, 03 Dec 2026 09:08:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796317732; x=1796922532; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dGMCy79H3FoJd1t2diZUyHpcwgnfTmQGaBJ6Qtun++w=;
        b=05P06dUta/YvUo8h6bxL8eYn/5v7axqY/UVWY+FTLpi9GEjAtn71kEl4gIqzvKOStD
         jCoisR1F4m38beIcLGnvbApMVmFLHcIU5zVkNkcClCFKzrE9bDlY05EVcjGHxWH1OLM3
         gxu07sjw0lifcAHO4AYGJFhTCa+m75C6MQi6XkY3uEVzT+dTl1ZAmzTFcUzzrjufHn03
         AAm/HD0/4cfr9JxyzFHZgkPQc5pPxV1FjsflDxOxhkrgoyDqjc9rL/Dcldk0vtRW34y1
         c7DWUvbvWlhRHXjEtWNvm1RrbDSi3lIv7+D+WoScLDLba9BQ8Oiw3vp0aXIoadCen1yZ
         dvmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796317732; x=1796922532;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dGMCy79H3FoJd1t2diZUyHpcwgnfTmQGaBJ6Qtun++w=;
        b=Jaa8RtKXMiBxGHhRuNFTTjUrwskabjFhzydx2XAO1F7YPtHZ88qxDf8EBGMKHNXenO
         BykPuXTztZOhPqrI6vFNn/NgQ92nYq4Dg+6gEKcbcU+jBI8wzhUGCoZWgqdoy17FLLwo
         iqAPGhmY9jd8IZYAAT5RadJgrC+okrXywVO4ITbmuWz/XzEiCNi/GSRju9fCMIQ/Be0O
         +jZNzoLXPXEsSqG241SHIJEGJv0TDzR+mANHPzKtYeiE4IsLTrKOVxqUE6qoqvAvtceP
         6ytcvzStewOgEkZ3Tok1M5TX1CAmrgzIuNCdavM1Wgo8g3aC3xKvsKMc5oDPvI6wst0n
         o6Mg==
X-Gm-Message-State: APuU4Z/NbK3pJjl3lyER3mlnNymUGO6g76GfgFnJOxr8SW5aqHZMjsdz
	7yJS/pJ6OlZ88KZCerxz5yytIwEdrRikeUrfJA0woRhhuTpQD2WFyORM
X-Gm-Gg: AZFdTZd9e1u1nVvRGj2m9T8qU8Hga8af+o8VVRpe/Hqu65VASv21s3QRKBj+QpRG5Qy
	ScF15fxby6BN7dDlX8D8tUyaMQcqF7Dd9uZgDd3cpchgIsgQY3aJvRiCsCY08vPRMqBF/qTCHKn
	VO7RSVJClvkIZkrVa4ZXY5BD9fAfw2lNWkMkz3WMD1ki+XGRaVwxcbiFyUglaXCMQCym+wERoP5
	p2/PTy7IYJ/XK8mtDT9J735SSQA6B2siZJFjBQaGfff43ct4iXwPQuM4E0wxghHkdvNoiMssvU1
	aebdrlFCN2vTpSY+9FjJGwbM+a4kkC8S6TcEXflW0+866QOqCII6PERjS3tMu9D2nfXDKyskgAc
	XydWh/IyuRf8+Rh5V7Qmti/P0/n3GHiTuTiIJLOQkNdPbFp90lBQa3+bBJ3Odj5e5AqHUFqYH69
	Z5Ws9k/1gaokB34mTN71q7e0Aabav1hYLcnmfkYtjNIhVLw8onldoVzW/1jCdBEC7pe/01+t7tk
	7GhMctnAO8m3p5hsi6dOJL5wjxGFUlpS//olreRKmxRzaA9WTYaBEZIBsKFoEdPxoYoGWuDY+h0
	1HSoqhpnhfQHFdjoIorAt/xPmPRSyl6fqlkCrxMboVzmcVQ4eQEP
X-Received: by 2002:a05:701a:c9ce:20b0:1b5:d170:5b2a with SMTP id a92af1059eb24-1b5d170790dmr1411642c88.39.1796317731816;
        Thu, 03 Dec 2026 09:08:51 -0800 (PST)
Received: from localhost.localdomain ([103.149.158.169])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5567ff27bsm123486453c88.6.2026.12.03.09.08.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 09:08:51 -0800 (PST)
From: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
To: perex@perex.cz,
	tiwai@suse.de,
	lgirdwood@gmail.com,
	broonie@kernel.org
Cc: linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Sreeraj S Kurup <sreekuttan2156239@gmail.com>
Subject: [PATCH 2/3] ALSA: hda: hdmi_chmap: Update HDMI channel map codec read callers
Date: Thu,  3 Dec 2026 17:05:01 +0000
Message-ID: <20261203170741.3873-3-sreekuttan2156239@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261203170741.3873-1-sreekuttan2156239@gmail.com>
References: <20261203170741.3873-1-sreekuttan2156239@gmail.com>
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

Update callers of snd_hdac_codec_read() in hdmi_chmap.c to use
the new status and output parameter interface.

Check the return status before using the codec response, and
propagate read errors from the channel mapping helper functions.

Also avoid updating the converter channel count when reading the
current channel count fails.

Signed-off-by: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
---
 sound/hda/core/hdmi_chmap.c | 30 +++++++++++++++++++++++++-----
 1 file changed, 25 insertions(+), 5 deletions(-)

diff --git a/sound/hda/core/hdmi_chmap.c b/sound/hda/core/hdmi_chmap.c
index c897fc443467..e9e599154ef1 100644
--- a/sound/hda/core/hdmi_chmap.c
+++ b/sound/hda/core/hdmi_chmap.c
@@ -190,21 +190,41 @@ static int hdmi_pin_set_slot_channel(struct hdac_device *codec,
 static int hdmi_pin_get_slot_channel(struct hdac_device *codec,
 			hda_nid_t pin_nid, int asp_slot)
 {
-	return (snd_hdac_codec_read(codec, pin_nid, 0,
+	unsigned int res;
+	int err;
+
+	err = snd_hdac_codec_read(codec, pin_nid, 0,
 				   AC_VERB_GET_HDMI_CHAN_SLOT,
-				   asp_slot) & 0xf0) >> 4;
+				   asp_slot, &res);
+	if (err < 0)
+		return err;
+
+	return (res & 0xf0) >> 4;
 }
 
 static int hdmi_get_channel_count(struct hdac_device *codec, hda_nid_t cvt_nid)
 {
-	return 1 + snd_hdac_codec_read(codec, cvt_nid, 0,
-					AC_VERB_GET_CVT_CHAN_COUNT, 0);
+	unsigned int res;
+	int err;
+
+	err = snd_hdac_codec_read(codec, cvt_nid, 0,
+					AC_VERB_GET_CVT_CHAN_COUNT, 0, &res);
+	if (err < 0)
+		return err;
+
+	return 1 + res;
 }
 
 static void hdmi_set_channel_count(struct hdac_device *codec,
 				   hda_nid_t cvt_nid, int chs)
 {
-	if (chs != hdmi_get_channel_count(codec, cvt_nid))
+	int current;
+
+	current = hdmi_get_channel_count(codec, cvt_nid);
+	if (current < 0)
+		return;
+
+	if (chs != current)
 		snd_hdac_codec_write(codec, cvt_nid, 0,
 				    AC_VERB_SET_CVT_CHAN_COUNT, chs - 1);
 }
-- 
2.55.0

