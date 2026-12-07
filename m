Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796633193;
	b=gqCVRcyA3s0vTTCN1jdJFj/8u34Y+k2qAvdc8h9RBoxx11t+gi4/MYNwKungeOsvfEQ6
	 E+ilf7jZpANwCQ5UKS5hymur0UHFafe0T1ZQ2y5DXxATU02xs1iJkwckfPDtPEAV7vwUt
	 3Q07Dh7DWUFmB36Wc/KD1W9DubZ9z8WInBklSP/mNxsA2Tfv0cQNdzU6k9xYIoTUTkykg
	 oVqQkAu56rXwIMOYwYnZDhPEL7ndqHDh/td5oTiWd1JeZPVtAVIbM0RbMxfEK1r91w1Ln
	 FA+LYFl2/AEbL8fefnH51AdTbIpDesdazmQ+uUk9Tssfti7z7une9bHAG2WEvi0/mxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796633193;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mqGaITuom9YHN37HDDA/IgbhzzcV73FYYjl7XQL+Hy0=;
	b=yK1JunTc743usfuE757fPy/UW+1rGt0XICuz1p07QN1xv0/Ay5bQfEhwpSS1/9tSdCm2
	 E5Ou/e8VeK6UPfx0s66+Qbp5Hdw2gXgrcWyxm/7kAhq1rFeuGiXxZTNJ2xHfK+1OgAZlR
	 2BUna8CCo08pRXV13HzQ7IpznCi4Go+0czV6+16uHvEH/Q9D1mfgDtCWCUOIia0Ck+9Aq
	 Fd5nNVPUeEj1o6p9JFts/0CQQdsREaezCyRgXYR7ECmSYYoZ4Wrl7d8ERW6dA8sEMGKjh
	 JbDVpL+piTKboC5fKBw2oMMdG+cK6EYajnPPmPYkUKQQmKw+1WrYFGN1HTkDRpYp+2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="vPb/srjN";
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41A04606A31D
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 08:46:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41A04606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vPb/srjN
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-ce14e1622d4so289624a12.1
        for <linux-sound@vger.kernel.org>; Mon, 07 Dec 2026 00:46:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796633192; x=1797237992; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mqGaITuom9YHN37HDDA/IgbhzzcV73FYYjl7XQL+Hy0=;
        b=vPb/srjN1tONg4dUPAW20kr4dAqYlvMpl47HN2CGM+JUnwvU1Tv4cbe01+bhJtDog/
         2kozR4ePU3FYk1r0K/F9pDAdH3uYNeJIan6tAVxqMol2nzvHPeWubWsosDBlNPXe67ij
         aisf0DHoCF/V1SWgsTi4K7AqRLc71TChkEJd9pSXAIrNCBGeBWtwtnLFbvx64FFbXwnL
         ih87EEQhisjQgKRzcIcSITKFtjkncFwvvSpKNlRzGqORzyRy7nWkzs/pZHHhqr/9WNVy
         1DveQd3bdfR+vvAJ641ZgD0DJq++TwCOAZOfvcWNK+LeJ7xmjbD6Bw1Ev1/LVsjGPKgp
         rivA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796633192; x=1797237992;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mqGaITuom9YHN37HDDA/IgbhzzcV73FYYjl7XQL+Hy0=;
        b=kIxTtnlpnon3M6UH0mtcNxesT21Km5/lS9SxxLrhxlivUV+NwT6KQymrhvGa2V7Wnj
         rgrAKY9ioq6H3JjYj3+lwmc+61YWe70dMoOgnQtmDM07GNYcxVCvJIBABoPxJb1QPOB2
         HMjYU2y0kwU3iBlVfO174MaJdfisJhcFRhtSd7XmO3IEztEMTKFflmM4mi/6uT+rzoFh
         MhBuJ2YURTWxGqq0fjtJIBSmw4rXKb/0HOLrU6h5jdfQcECIV7J3lvhxjCEpr9jiVUgU
         hqSjhRcGQ8oIDxB773QfuzR9XJlmzGK+LWQnbpwn6OuXPVNinfz+NchXoYntsT/ihPk+
         XJug==
X-Forwarded-Encrypted: i=1; AL+hErEW+QAGnmBdmiqUjg4xNPQVUXEGzoQib9UcytMdDp76AW9xt5lRtAkRDMBCnMWlMN76X93V2HUpyWmMVw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHigs7lJ0ZdXG4k3qZwtZN2A19egH/9Wc6cZDFzK06Vrlf0yZ7M
	Ef0q+lMki09ArBPEHMSaDE5ebPVZJKZATuk5TV/5vs8HZ4QCcWlHcLQ=
X-Gm-Gg: AZFdTZcvtOpHFDdmnNo9006ZSBlf6KfBzy/vEnlrwPUnxiZeFHumrAzH1jbetJ6/Wrf
	+CFw6DNh/E3hcS6Qyo0d6Efu0kdmurTBLMvcHFp8awPNt7PgAPOFWOONzfnAzarOuryHO4ZQL1g
	fQsfU1eigI/BNzc8xx0TCWBgiU7+SK5aUgrChu6mQKSIxH0CXyRQA9T+lEzYfYfnWNGPezrJVGA
	ymcNLWc7t3+6L7irMgzxzb1eRpOwmcHJ/VxTWaTfQW/MUQJ3P2vaG/2QbHcXBShZDKO+6k2wrgb
	uRwCsQYVQo/+O0G9Q7Kc0gE4kPaeKu3LcOlCtcIJsAmWpck5p60LG8fEmBnTzbUJu85xA+YsFg6
	JkXL1qmFc02m1E2Sytgo5NLxOdj1Bb2uX1Lg0fqOL334efBnyE4An6gGfWQf7zD0vr5NKsv0RcX
	SyY3GgSJwN5J7eJ0p3mA47ZIFMnnPyq8l5gxn6vmUmf1W552qDIiVYaW5fhROZ5B4elIUscuw68
	xIeaPEnl25+oVOJik4YP3QnJiD0yEt3cqWrxf9vcW7BNeuvAdHFLoXf0295d0YqrQKYyT46F9oM
	U6wLGUrXbQ70l+kPXeRqUCFHT9MGn9a8fxZ6PUNKrVsJH5m7Bc/Hsg9OtafoJl/e1enP
X-Received: by 2002:a17:90b:4488:b0:3b4:fa3:36de with SMTP id 98e67ed59e1d1-3b5e063a901mr9442701a91.51.1796633192431;
        Mon, 07 Dec 2026 00:46:32 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:54f0:ba43:f96b:efc9])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc37998sm16103674a91.10.2026.12.07.00.46.29
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 07 Dec 2026 00:46:32 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>
Cc: Yige Jiang <yigejiang86@gmail.com>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] Revert "ASoC: cpcap: use the platform OF node setter"
Date: Mon,  7 Dec 2026 16:46:24 +0800
Message-ID: <20261204-cpcap-revert-7c77abb58d64-yigejiang86@gmail.com>
X-Mailer: git-send-email 2.50.1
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

This reverts commit df67373b0eec5a614b4139974e53f6b61181b47d.

This is the fw_devlink problem Mark raised on the as3722 version of the
change. The cpcap-codec MFD cell is registered without a firmware node,
so the fwnode set from probe() never gets fwnode->dev, and the
audio-codec node's supplier links (the PMIC, and VAUDIO on the Tegra 20
Motorola boards) are never resolved. Every probe after the first then
fails with -EPROBE_DEFER: the codec cannot be rebound, and a first
probe that defers never succeeds. Reproduced in QEMU.

The reference the commit fixed is on a base DT node that is never
freed, so reverting has no observable cost.

Link: https://lore.kernel.org/r/179406780591.3424803.16395424488807885604.b4-review@b4
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
 sound/soc/codecs/cpcap.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/sound/soc/codecs/cpcap.c b/sound/soc/codecs/cpcap.c
index 6a11fcea6e6e..d3348fee0aaa 100644
--- a/sound/soc/codecs/cpcap.c
+++ b/sound/soc/codecs/cpcap.c
@@ -1754,14 +1754,14 @@ static const struct snd_soc_component_driver soc_codec_dev_cpcap = {
 
 static int cpcap_codec_probe(struct platform_device *pdev)
 {
-	struct device_node *codec_node __free(device_node) =
+	struct device_node *codec_node =
 		of_get_child_by_name(pdev->dev.parent->of_node, "audio-codec");
 	struct cpcap_audio *cpcap;
 
 	if (!codec_node)
 		return -ENODEV;
 
-	platform_device_set_of_node(pdev, codec_node);
+	pdev->dev.of_node = codec_node;
 
 	cpcap = devm_kzalloc_obj(&pdev->dev, *cpcap);
 	if (!cpcap)

base-commit: 072ee043228e0ccfbc3f92764f416eaf870179e9
-- 
2.50.1 (Apple Git-155)

