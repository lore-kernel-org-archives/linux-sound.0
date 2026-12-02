Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796213850;
	b=RXMlrJVsqlyRd6qO44Oe+HdDnBGzkW/4CaS8PwHqUEZPCTksuA8lqisY4BeY8vaDWbJX
	 496BMBhx97McjhqPlC3r5L8WWg1nCFN/87HpXmmPlj4OboBc7xpyDcc64LKpGxdPmSq8Q
	 Ygwh3irjG22iqqFg0zTOxd2UPdWYjG0kyhuSBLDozP4JN4ifraZJY0rIZNRUny+sLkDah
	 aglbaVUrG74CORZSV+L3BCj7r0OG1ATbiTamYK2VV1PVkTLhCa5lOfsyo4sADW0gTwUED
	 NGb0O6rKS0UYSAM8iW68qompbrgQuW3rWGCOJwos9j0y2QdIZ9oZWaKbEoFwOxHvZFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796213850;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=49D7lcJLaNJQEXFggUr2JDUesCe6WwjBhzvnHLWNx6g=;
	b=CprrleiAGOUpEgQIVsL6MjNBJ+OOIXmJIQMOKwn546iq2k7ZwfEIy0dmteZrRyGSHbz+
	 6dM0Q3Gnplxg5+8LCv6ENpus7xyvhfW5PnM7fyygJ/fapoWTU8JU0VVZZ+Nv63tpMGgFP
	 TaSef2oNolKKFXtF1yp/r9jfMDQXnGIhsjnRssmCfHIxIjdzfdY4COMHHYSz83NoxwisR
	 pho3qW7uH4znqoPVCmKzi+HR5Cnqfqiaydsx933Afj1JE6VUIk+D6X9TWGnNlQUSk9pXH
	 5Mu4ZnfAPHIkYr+wFsGoLxyQXTHiM14/MQH1/Gz1LLUtzYt2OOA45IIt/bITr57W5qA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Opv5bCvh;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D0EF606A337
	for <linux-sound@vger.kernel.org>; Wed,  2 Dec 2026 12:17:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D0EF606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Opv5bCvh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=49
	D7lcJLaNJQEXFggUr2JDUesCe6WwjBhzvnHLWNx6g=; b=Opv5bCvhgFIcRpWcLw
	/JSAM6F0vI3gro408mZ9QQyLXeJstGunKkjXiDbikrrwdB0BuhqLvi+wx4b2qtPs
	nfihZo6IPeNjJgYRouTqy3VYxmktYwkopQLeeCqOJVU4XfK+1qxKuxYdGLk1vree
	ysykqI/ck3bZoC1/5DdF+dgeM=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wCnrxP5CxBrRYxuLw--.1126S2;
	Wed, 02 Dec 2026 20:15:55 +0800 (CST)
From: Haoxiang Li <haoxiang_li2024@163.com>
To: lgirdwood@gmail.com,
	peter.ujfalusi@linux.intel.com,
	yung-chuan.liao@linux.intel.com,
	daniel.baluta@nxp.com,
	kai.vehmanen@linux.intel.com,
	pierre-louis.bossart@linux.dev,
	Vijendar.Mukunda@amd.com,
	broonie@kernel.org,
	perex@perex.cz,
	tiwai@suse.com,
	chao.song@linux.intel.com,
	rander.wang@intel.com
Cc: linux-sound@vger.kernel.org,
	sound-open-firmware@alsa-project.org,
	Haoxiang Li <haoxiang_li2024@163.com>
Subject: [PATCH] ASoC: SOF: Free pin bindings on widget setup failure
Date: Wed,  2 Dec 2026 20:15:53 +0800
Message-Id: <20261202121553.104928-1-haoxiang_li2024@163.com>
X-Mailer: git-send-email 2.25.1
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
X-CM-TRANSID:_____wCnrxP5CxBrRYxuLw--.1126S2
X-Coremail-Antispam: 1Uf129KBjvdXoW7GFyxXrW7uw1rtw1Utry3twb_yoWfZwc_uw
	4v93s7Xr98Zw47Jw1qqr4Yva15W3WrWryrGryagwn8CrW5ZFsayr9Fyr93Wr1fWr43Gas5
	t3409F48u3s8WjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7sRN0PfDUUUUU==
X-CM-SenderInfo: xkdr5xpdqjszblsqjki6rwjhhfrp/xtbC7RvfTmsQC-vKLAAA3K

sof_widget_ready() can allocate input and output pin bindings before a
later parsing or widget setup failure. Its error paths free the widget
without freeing the bindings, causing memory leaks.

Release both pin binding arrays at the common error label.

Fixes: 3b3acedbd0f3 ("ASoC: SOF: Add support to parse pin binding array from topology")
Signed-off-by: Haoxiang Li <haoxiang_li2024@163.com>
---
 sound/soc/sof/topology.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/sound/soc/sof/topology.c b/sound/soc/sof/topology.c
index 4dcacafb9cdb..942f339d4ea1 100644
--- a/sound/soc/sof/topology.c
+++ b/sound/soc/sof/topology.c
@@ -1631,6 +1631,8 @@ free:
 	kfree(swidget->private);
 	kfree(swidget->tuples);
 widget_free:
+	sof_free_pin_binding(swidget, SOF_PIN_TYPE_INPUT);
+	sof_free_pin_binding(swidget, SOF_PIN_TYPE_OUTPUT);
 	kfree(swidget);
 	return ret;
 }
-- 
2.25.1

