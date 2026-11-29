Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.210
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795961438;
	b=vQpRqAsmhOJqqNj89bX/2RCkRBTDKVjBICF/SV2CNJUJuYbdtCu61mZwBgJhyX+jMkrg
	 RS6lmnecw+sPxcko/MvftwkwVWL0x+IuFLXoMguXY47HOKXDacVf2MX9rTb7ZzWqxXvAe
	 c3WLVS19MFAH1ivfXFXGkLc5duIqhhmXHBFXv+xr0YO8PhHYKeBU8riYyFWHcqM4i70bS
	 /BfADOCOkCe9OrULnsN57hdTjIy40HIz+qGia938WWo6RgcWoxUgX7ckHc32N+OFvumiw
	 Zld++V3UGHg9aI2BR68XeOdqOlY12ZP3ortmUx7OGew6fO9mn3znXAYc8kGtZo55DCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795961438;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:Date:Subject:To:Cc:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-OQ-MSGID;
	bh=nvDW9EeapUdBa4myeIan27hx3K/InD2E8lFP1NILGyU=;
	b=ddYbsES1u79A/vUUIWg9ndhpsdZVfsadVlfLJdpLDcZgEd9NcVapx7WO29FedsW8W43n
	 EXo3S1tSOeiY2WPxbUVeo1XiGLVGwpYms8kyMKgFHUU1IUS7TshbI5W4nKqeaxFTbBWGC
	 ilv8eSJVcsg8i/zbvXeusw2CSvSLUilM5fW5KtPPmqNC8XWaa4LjhLv/QluyJdCMj+uZW
	 dcAeoZ35Fy/pFsy64yV8fTrhbLZxUR3S7DKH83P2ouTzh8olkIDTCsspUcBQEkNV5pV+b
	 JYkHUG1v4YpXvGsBawe1mTVN2Ox2ZjNgRjS8HPTIUdpBxPKfYRjJPlM0Pbe02P3pJCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=xPYsKDmL;
	arc=none smtp.remote-ip=162.62.57.210
Received: from out162-62-57-210.mail.qq.com (out162-62-57-210.mail.qq.com [162.62.57.210])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38D0F606A31C;
	Sun, 29 Nov 2026 14:10:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38D0F606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=xPYsKDmL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1795961433; bh=nvDW9EeapUdBa4myeIan27hx3K/InD2E8lFP1NILGyU=;
	h=From:Date:Subject:To:Cc;
	b=xPYsKDmL/EIH6pBO2Tce8nBIHAvN1taYBFP9nNSNBVIx2EO6h9a9UQiicuuzzCJ5P
	 q7NDqiaiFpT++lDZ/JmsqICjbQIvmX73SewPhzXYFIbcF8biTFlMnCol20M5QOl2I4
	 KfoNe5c2dkAduw2tH8SFM2A2Lb6xs/qrjAzKlt98=
Received: from [127.0.1.1] ([5.195.0.150])
	by newxmesmtplogicsvrsza53-0.qq.com (NewEsmtp) with SMTP
	id 25D96625; Sun, 29 Nov 2026 22:09:29 +0800
X-QQ-mid: xmsmtpt1795961371tqenh17ed
Message-ID: <tencent_768BC420EF74999D8200877ECD2A1BEB0B09@qq.com>
X-QQ-XMAILINFO: NnYhxYSyuBnLMQ3RLqRSndX5k48VJAWP9q6fe2Lkvaz8O/mMq2sOXv2eKnK7xF
	 gnuucwpaaC9+YbI1ssXVpfIC0PBOroOFaHiYlIiTXa3kObmZ1OBdbfE8PGs0c7hR4+qT04UCU0dj
	 euOmq8mU6f10/NwB2UYCfSkfZNlyUdZh8UlMoZXQjwV5rA9lSwgQYCpmLnXwt0MNHSg/P8qjmHrp
	 ln1yhCE0tm5l9r+3QBym0Iq8y0V/qDz+jEV0EzXymA4OHWv1wb0//+wcWuZUsJ3wOoYUjn3Ldqjp
	 aas8olse24QcLfTOFN7c25j7a/lkKKkzJz/j9/nGBYRbHaiBqqrF5pa3t3RX3svj2Bk1nNbhjzwK
	 M5I1zLSxeaXgu6GY6MRdXDPz8vV26yc5FDsf9RHoFfEtGsJYkAMyPkVnGJMh8quDlNoKlVcEztbo
	 CWN/EWNu7Vi9rkCyCkA1fzBJu5PHi8Bo5Zg6/RMoM6dFkDE4sHF2RLbvnSP69h2NpHF6cPspQDEb
	 Jcu2kqczosDYlOnqTrxtZyliB7k8NZ4MCnYPkkA/S++CA8AGqzYIRe9FOKH9nR0cOScYKzafHEDb
	 foM7DNZWgqVbFAsn8gr7uvm0NLQonyN52awYDMHsfhIFYMo8LgqwsMvuI7Wghz/R+37MTx2MwIfp
	 ipZ2mK6ZzWfE57EScMXKsMIEDsu9LyPVTFvs2weJtNUG4rMpyz9SiopEW0mnjF/NKSuBmzz7ODZb
	 oJHan0wakvGHSSuinBF8rMnYAZlKGIL9/aWkGf5UKe6NBcwuB6tBp0wSAXh5pIC7pOlLwVzAMdbE
	 Q7VGalEbhGxW+xir4G3GZ2q0y8G9YsHpSlOT53INZOBDRCzXdjbovq4F7NGhj7XmgP4I+ADxJ5Y4
	 OnS4FVLyfBfa2HZeyvt9LRC8T2jGQJtZwJ1J/C05tDgP7N8yYP60wi0q7BzRsME+9S0mTNi9QOm7
	 7pYUFQDXZwPhIFK6jBIa8ybwn93F+p3BKnjHA6wDpVElu4OSNvdW2qAzDpkTKPPIusl4Q6LaD1K7
	 cWYfA65hsDJIeuaE5t/ctx6HgVsZLHqBFtaRZdXl3IyO/QJiblFBAtWE6q874xqDEYVGNqMQ==
X-QQ-XMRINFO: MSVp+SPm3vtSI1QTLgDHQqIV1w2oNKDqfg==
From: Jiawen Liu <1298662399@qq.com>
Date: Sun, 29 Nov 2026 16:48:47 +0400
Subject: [PATCH] soundwire: fail slave probe if IRQ cleanup cannot be
 registered
To: Vinod Koul <vkoul@kernel.org>, Bard Liao <yung-chuan.liao@linux.intel.com>
Cc: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
 linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org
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
Content-Transfer-Encoding: 8bit
X-OQ-MSGID: <f4a429d190a1edecd7e4.1.20261129140931358339@1298662399.qq.com>

sdw_irq_create_mapping() publishes the new virtual IRQ in slave->irq
before registering its devres cleanup action. If action registration
fails, the reset helper disposes the mapping but the cached IRQ remains
nonzero, so the peripheral driver probe receives an invalid IRQ number.

Keep the mapping local until cleanup registration succeeds, clear the
cached IRQ when the mapping is disposed, and return registration failures
to the bus probe path before invoking the peripheral driver.

Fixes: a5fef9baa87f ("soundwire: bus: Move irq mapping cleanup into devres")
Signed-off-by: Jiawen Liu <1298662399@qq.com>
---
 drivers/soundwire/bus_type.c |  4 +++-
 drivers/soundwire/irq.c      | 22 ++++++++++++++++++----
 drivers/soundwire/irq.h      |  5 +++--
 3 files changed, 24 insertions(+), 7 deletions(-)

diff --git a/drivers/soundwire/bus_type.c b/drivers/soundwire/bus_type.c
index fea15107cd9b9..f832065745981 100644
--- a/drivers/soundwire/bus_type.c
+++ b/drivers/soundwire/bus_type.c
@@ -116,7 +116,9 @@ static int sdw_bus_probe(struct device *dev)
 		return ret;
 
 	/* Create IRQ mapping now so the driver can get it in probe() */
-	sdw_irq_create_mapping(slave);
+	ret = sdw_irq_create_mapping(slave);
+	if (ret)
+		return ret;
 
 	ret = drv->probe(slave, id);
 	if (ret)
diff --git a/drivers/soundwire/irq.c b/drivers/soundwire/irq.c
index f18be37efef8e..9618c10ddacca 100644
--- a/drivers/soundwire/irq.c
+++ b/drivers/soundwire/irq.c
@@ -51,13 +51,27 @@ static void sdw_irq_dispose_mapping(void *data)
 	struct sdw_slave *slave = data;
 
 	irq_dispose_mapping(slave->irq);
+	slave->irq = 0;
 }
 
-void sdw_irq_create_mapping(struct sdw_slave *slave)
+int sdw_irq_create_mapping(struct sdw_slave *slave)
 {
-	slave->irq = irq_create_mapping(slave->bus->domain, slave->index);
-	if (!slave->irq)
+	unsigned int irq;
+	int ret;
+
+	irq = irq_create_mapping(slave->bus->domain, slave->index);
+	if (!irq) {
 		dev_warn(&slave->dev, "Failed to map IRQ\n");
+		return 0;
+	}
+
+	ret = devm_add_action(&slave->dev, sdw_irq_dispose_mapping, slave);
+	if (ret) {
+		irq_dispose_mapping(irq);
+		return ret;
+	}
+
+	slave->irq = irq;
 
-	devm_add_action_or_reset(&slave->dev, sdw_irq_dispose_mapping, slave);
+	return 0;
 }
diff --git a/drivers/soundwire/irq.h b/drivers/soundwire/irq.h
index 86e2318409dab..224c5aad22817 100644
--- a/drivers/soundwire/irq.h
+++ b/drivers/soundwire/irq.h
@@ -15,7 +15,7 @@
 int sdw_irq_create(struct sdw_bus *bus,
 		   struct fwnode_handle *fwnode);
 void sdw_irq_delete(struct sdw_bus *bus);
-void sdw_irq_create_mapping(struct sdw_slave *slave);
+int sdw_irq_create_mapping(struct sdw_slave *slave);
 
 #else /* CONFIG_IRQ_DOMAIN */
 
@@ -29,8 +29,9 @@ static inline void sdw_irq_delete(struct sdw_bus *bus)
 {
 }
 
-static inline void sdw_irq_create_mapping(struct sdw_slave *slave)
+static inline int sdw_irq_create_mapping(struct sdw_slave *slave)
 {
+	return 0;
 }
 
 #endif /* CONFIG_IRQ_DOMAIN */
-- 
2.34.1

