Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797170893;
	b=xQ7Nz1btGZeBo6Mw71gUvTcKYPvjTf513mz6MQvpI0d0oHdCFftpn6cNkPE8Z1tN1NmU
	 c257DYsSJxd26ZrA6sS0BSNjALXeRObc4S7zbB/jsViCkD2Z55lbfs6lE4wOoSu4JPCT9
	 b2yK+QMTf8ytciMmG3zFciAtDgqHPeTPc7ERF8/kkWcGAbQHN6IeyvbTpX6OU6ivuYp74
	 rpzzmbWiK/gl2VvxPywKEt5pZi1ufEh+5P0WVt0qksOOfyGe4gpGEiM3o7k5Ky7ERBk0A
	 8iMe/HYleLPaXQyS4wP40muyzr0Dqq3Fb5EGafjvdFWBTsfOsWeH1GK6homNi27HwzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797170893;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=X42jxbjH1GtB3eogAMFr5kYSu+kQXOR7jxAqW6kpVos=;
	b=3H1peuHIn1ZXZ2newTeBNqLRo2w7I5DlradmucpcXfNyMVLV0RoygFAX7JHioc/Kx/9b
	 il298nu8Io9iMJ9X1Cjs/6EEAFmxGKhS5Qawajc2bFeaWnXPV9uKQcgKgDhtxQ/5X2TB7
	 sXjDiOiaOWp4v9n2UMZUPqn1VUmFjSGQmE4JutIi5tMTHQNO4Y2ESpM3DLCXwKdktfmVK
	 ccTqu2+XVns0VZXhRyJaMzIAhrid2r+6kFMUWZIrpGxRDR7fxav1VoCrozVqvmu3qzV5T
	 x4jkPGgnTwslzt9AUmH3iDg6M/iESvGMdblq2lzJ8nxzpnhelQUuZxPWQLYAQ7Jjn+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=l94lgpeN;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CCD5606A31D;
	Sun, 13 Dec 2026 14:08:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CCD5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=l94lgpeN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=X4
	2jxbjH1GtB3eogAMFr5kYSu+kQXOR7jxAqW6kpVos=; b=l94lgpeN9rUZ8roMHA
	PXOcVQECCnQDsLZAtqdr7PoJPla3U9H/pYzPROBlrPl7QxhIIol00TMN2/tCtqdt
	1PRlrLnM0QVPXf1s2Tzose7bl4cDDEk1bAA3ygSdHU5a5zlYixeYM/RJNYK7BWdr
	uoV3LTr/YuYvWoh5XX8Jlt5Ac=
Received: from localhost (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wD3Vxqiph5rVxqiOg--.63854S2;
	Sun, 13 Dec 2026 22:07:31 +0800 (CST)
From: Yong Zhang <zy349931@163.com>
To: broonie@kernel.org,
	srini@kernel.org
Cc: lgirdwood@gmail.com,
	perex@perex.cz,
	tiwai@suse.com,
	linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yong Zhang <zy349931@163.com>
Subject: [PATCH] ASoC: codecs: wcd938x: quiet impedance ramp errors
Date: Sun, 13 Dec 2026 22:07:29 +0800
Message-ID: <20261213140729.11981-1-zy349931@163.com>
X-Mailer: git-send-email 2.56.1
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
X-CM-TRANSID:_____wD3Vxqiph5rVxqiOg--.63854S2
X-Coremail-Antispam: 1Uf129KBjvdXoWrtry3Zw15uw4xKw1Dtw18Krg_yoWkurcEga
	y09ayjvryftry2qryqvF4YvFs5WrWfCr48ArnIqF1qk34UAa1rJrWqqrZ3uF13XrWxAa43
	Xr1Yqw47Ary0gjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7sRuHq2PUUUUU==
X-CM-SenderInfo: t21tkmqztrqiywtou0bp/xtbC6gM0OWsepqOJjAAA3R

The ramp error is expected when nothing is plugged into the headset
jack: c1 or x1 stays zero because the impedance is floating.  It fired
four times on every boot of the Xiaomi Pad 6S Pro and is not actionable,
so log it with dev_dbg(), like the downstream Qualcomm driver does.

This change was developed with AI assistance: the analysis, initial patch
text and the device testing were done with an AI coding assistant, and the
submitter reviewed the result and takes responsibility for it.

Signed-off-by: Yong Zhang <zy349931@163.com>
---
 sound/soc/codecs/wcd938x.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/sound/soc/codecs/wcd938x.c b/sound/soc/codecs/wcd938x.c
index 1c4833584..8a863a27c 100644
--- a/sound/soc/codecs/wcd938x.c
+++ b/sound/soc/codecs/wcd938x.c
@@ -2091,7 +2091,7 @@ static void wcd938x_mbhc_get_result_params(struct snd_soc_component *component,
 		usleep_range(5000, 5050);
 
 	if (!c1 || !x1) {
-		dev_err(component->dev, "Impedance detect ramp error, c1=%d, x1=0x%x\n",
+		dev_dbg(component->dev, "Impedance detect ramp error, c1=%d, x1=0x%x\n",
 			c1, x1);
 		goto ramp_down;
 	}
-- 
2.56.1

