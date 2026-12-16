Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.224
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797385687;
	b=MggMfJqsv2xz0KLhWwvzk39kou8Eh0Uva/NgZPOrvnRd+CBjwKo3GBUtSjEX6X13Hum9
	 q4eFdPzL3BuuZq0T2Lb8RBKHjHKCTcLYqBJao4bwKWpNN8l4IpMiLJEmHXkV4C7anQfII
	 onw0/LYP/bMCtRkVZx+qsrMZx8j34/eMp+QnBz+7P5T1q5aDYnA26I+aAxv+wNU1emdJ9
	 PE9meQaKmSOizwLzzA8RnkvwhHZ44FS0go57CMJnbRMR3eShcDYykpcR0iCmpjVzxk9vL
	 fCHfOb2EistCs7bt+RAf90PXv6JFX6ZtfbWWr1t5pKRlXiCZolSTnicoQe7OqKSY01w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797385687;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Received:From:
	 To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=QNtgaXrN/2AbGW8YQT1lFTAnVjETgTPF3HtqkJBIxsE=;
	b=K04SO/8y2jLvRYKWH9YF17NbC5uK56mQQymNlMOeXgaNtYvkb4CXhqLz22QIA84rjZdN
	 B762nTspBcL4QqDDW1n/Op/QZDGkENSuj4fGj+pDD8rW3XHaxXT4EVVVqBg5gu/yEooNa
	 AwgdCViGLn1M0sltE1vpzd4bDzn+Yokxr2Mi75tDVew492Z9gWwbFYoP3Ttdn+dQhv+7T
	 hAXcMkGxwSVl+XB28/cqIuKAhfKkyR17Q6Je8OLN9x2XKqyiygGf3NrqtzzhIYhVsU+oL
	 wp8/mZTHZplW1GMAsgd492etqlUSSAMy49DfoQ73d4ePuUNGuEflM4haRSjRwpeYgUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=b5NmWqYY;
	arc=none smtp.remote-ip=113.46.200.224
Received: from canpmsgout09.his.huawei.com (canpmsgout09.his.huawei.com [113.46.200.224])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5984F606A31D;
	Wed, 16 Dec 2026 01:48:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5984F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=b5NmWqYY
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=QNtgaXrN/2AbGW8YQT1lFTAnVjETgTPF3HtqkJBIxsE=;
	b=b5NmWqYYLJ8NuJex0YgxCNWsXnQUCPcUhmmoVK5TNNouIBrq/G985gyBVHz/lkfm/t06ZlsGQ
	x8QsC98vabb9bg8cgMTKIBkSAIgTJkxDCAu9v35UY2vucZLkS42ki0vlzxDtcuQLA6hLbgR9x4M
	S9WkFD4pC64otVIYxv2d7gQ=
Received: from mail.maildlp.com (unknown [172.19.162.92])
	by canpmsgout09.his.huawei.com (SkyGuard) with ESMTPS id 4jpxbF2Z5Gz1cySV;
	Wed, 16 Dec 2026 09:46:17 +0800 (CST)
Received: from dggpemr500015.china.huawei.com (unknown [7.185.36.12])
	by mail.maildlp.com (Postfix) with ESMTPS id EA9B640565;
	Wed, 16 Dec 2026 09:47:55 +0800 (CST)
Received: from kwepemq500012.china.huawei.com (7.202.195.6) by
 dggpemr500015.china.huawei.com (7.185.36.12) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 16 Dec 2026 09:47:55 +0800
Received: from huawei.com (100.85.136.162) by kwepemq500012.china.huawei.com
 (7.202.195.6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 16 Dec
 2026 09:47:54 +0800
From: Lei Wang <wanglei249@huawei.com>
To: <perex@perex.cz>, <tiwai@suse.com>
CC: <linux-sound@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
	<sunyiqi2@huawei.com>, <luoxiaoxing@huawei.com>, Lei Wang
	<wanglei249@huawei.com>
Subject: [PATCH] sound: oss: dmasound: reject zero sample rate
Date: Wed, 16 Dec 2026 09:47:43 +0800
Message-ID: <20261216014743.1878293-1-wanglei249@huawei.com>
X-Mailer: git-send-email 2.34.1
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
Content-Type: text/plain
X-ClientProxiedBy: kwepems500002.china.huawei.com (7.221.188.17) To
 kwepemq500012.china.huawei.com (7.202.195.6)

sound_set_speed() accepts zero and stores it as the software sample
rate.  sq_setup() uses that rate as a divisor when computing the block
size for user-configured fragments, causing a divide-by-zero fault.

Treat zero like a negative rate and return the current sample rate
without updating it.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Reported-by: Yiqi Sun <sunyiqi2@huawei.com>
Signed-off-by: Lei Wang <wanglei249@huawei.com>
---
 sound/oss/dmasound/dmasound_core.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/sound/oss/dmasound/dmasound_core.c b/sound/oss/dmasound/dmasound_core.c
index e80f730d0..c4918f00a 100644
--- a/sound/oss/dmasound/dmasound_core.c
+++ b/sound/oss/dmasound/dmasound_core.c
@@ -234,7 +234,7 @@ static inline int sound_set_format(int format)
 
 static int sound_set_speed(int speed)
 {
-	if (speed < 0)
+	if (speed <= 0)
 		return dmasound.soft.speed;
 
 	/* trap out-of-range speed settings.
-- 
2.34.1

