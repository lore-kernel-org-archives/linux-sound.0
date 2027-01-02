Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.251.234.61
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798896708;
	b=1EpyxXbAFx3RqFVyqFoNJdf0K5GLMl+kVMITyHDjw0mjToCXP8xVpmu1IFFxf7GZJqsI
	 JmOVuIFnFDE4m64ZMO8LNAr8rzU5X72upKcAyhvVGsNGjmyEfcn+1kEv0GHq5sox8fOv3
	 nzugygpZ9azL/uixAgVG5YTkGnKFApLFg/KTDOrhbVdWzm3DEuaks9y3QOkyf3fKOn2+B
	 H7Hu2PZD5jKZI6rMSCb4Mwrtx35jmhE2AOYrv5UjCYHUCNLbus/9yYo76qZhZCrX8bVol
	 /m0w2RSA+wIy+Zy7nABb9eDjQvOzZlJR7Wsl/K2xfe+8OYCHO04xgh3w12VQ5djEe+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798896708;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:X-Mailer:From:To:Cc:
	 Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:
	 Content-Type:Feedback-ID:X-SES-Outgoing;
	bh=vCdZ6lhCmUuq2Xbj9+YrAcDR7LC4iS33WuTgoCi/q30=;
	b=YVSS5S9G2cVCv+5SLOzDEDSYTEtpLtTUiyTk2kIM6rda9nmnA51skOOXXULpowVlekIR
	 42LX7jOfwtfhVdXkZ7keQcCz54ZfC69okk3RFvdMqO5OTZXgZre/ixxffMcJu6TOKtxh/
	 Vul52zUY9SR8YY6yT9kFfzAPdvixZ/qjnzG/OmI/i+Yl3/i4sOLUTkkZTSiaScdEupSsc
	 8u3W+ZrFP4Ew6rpFlKvWHmIMiOlA2Vz/F2kesIjgDSMqetVh3/8Cjg8yFWopO7a/edKGn
	 GKqAwsc2KC53GWjD4rZfGmWKgUduAaIlOdM5khXYIaFndamFJ7ckCi5z7NNaZhq+zVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fqwqf.xyz;
	spf=pass smtp.mailfrom=send.fqwqf.xyz;
	dkim=pass header.d=fqwqf.xyz header.i=@fqwqf.xyz header.a=rsa-sha256 header.s=resend header.b=HahleuCL;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=Fbay4JQv;
	arc=none smtp.remote-ip=23.251.234.61
Received: from e234-61.smtp-out.ap-northeast-1.amazonses.com (e234-61.smtp-out.ap-northeast-1.amazonses.com [23.251.234.61])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17F47606A31F;
	Sat,  2 Jan 2027 13:31:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17F47606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fqwqf.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=send.fqwqf.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=fqwqf.xyz header.i=@fqwqf.xyz header.a=rsa-sha256 header.s=resend header.b=HahleuCL;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=Fbay4JQv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple; s=resend;
	d=fqwqf.xyz; t=1798896706;
	h=From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=fNyZTWkrnozCl2JbLAWMxTEeRtmbNs6m/nH209Sialc=;
	b=HahleuCLLpJ33owzxTVaPVP5HJRGwNbd139Paw8tDI7qvjxfBIGhV6vf4tzmTIG8
	fvr5NVKaFahVBboHitTb9Ax4/8KEHE+N5W66vYJy2KRlYeKVIGjJZcyMU28/jpzAk5W
	MY1Sg8jjzAZyS+/wQ9hNkF5m2M8hqwWiDSK9Bc84=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=zh4gjftm6etwoq6afzugpky45synznly; d=amazonses.com; t=1798896706;
	h=From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=fNyZTWkrnozCl2JbLAWMxTEeRtmbNs6m/nH209Sialc=;
	b=Fbay4JQv+sft1NMh0T/h6saef3MErdsGz26b7qcgJXOFVOJnDo+zKWVpuf/63Tf4
	jebs4xC5CA4xNi9MCyePjrm0527stP4ODxjmxITxZOD1D+nnSub8eeY/BQt0XuVtA9A
	80Zh0CW2u+vy8ceTQ9YUtFl206CeUVaFGKN7+WfE=
X-Mailer: git-send-email 2.53.0
From: Jizhou Tong <fqwqf@fqwqf.xyz>
To: vkoul@kernel.org, yung-chuan.liao@linux.intel.com
Cc: pierre-louis.bossart@linux.dev, rf@opensource.cirrus.com, 
	1298662399@qq.com, ckeepax@opensource.cirrus.com, srini@kernel.org, 
	linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v2] soundwire: protect the slave IRQ mapping during alert
 dispatch
Message-ID: <010601a2d69963ca-89969192-325d-4e17-939d-8db62fe2f3ec-000000@ap-northeast-1.amazonses.com>
Content-Transfer-Encoding: quoted-printable
Date: Sat, 2 Jan 2027 13:31:46 +0000
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Feedback-ID: :1.ap-northeast-1.6BGMgStFQE7EJYq5syaCRzdneEHVt/+DAaGDrqUmDs9QLO4/SllUBZ3fHvnZ8rcAX/3IjUyTRgi5JFZsWrikFHwlPJqCkqEMlxDFM4JXh+ycxH/J5Tudg5bGdz6h4331g1L1EFsGR8kuYNfGLsrxz4Nym4YXoPcZxeVkrHry4Zx21n8vEVLEjc7s+OCM8PU9:1.ap-northeast-1.DTXDV/V9GPBWozcllKo8innbNB2qs2O/3F8XZSzd9ZM=:AmazonSES
X-SES-Outgoing: 2027.01.02-23.251.234.61

sdw_handle_slave_alerts() dispatches domain IRQs outside sdw_dev_lock.
An alert thread can read slave->irq, be preempted, and resume after
unbind has disposed of the mapping. If the number has been reused,
handle_nested_irq() can then dispatch to an unrelated device.

Masking the peripheral stops new alerts, but the manager may already
have sampled the status. free_irq() waits for running handlers and
cannot cover the gap before handle_nested_irq() looks up the IRQ.

Use a per-slave rwsem to keep the mapping valid across the lookup and
the nested handler, which can sleep. Publish the IRQ under the write
lock. On release, drain readers and clear the number before disposing
of the mapping. This keeps sdw_dev_lock out of the nested handler.

Fixes: ccb7bb13c00b ("soundwire: Move handle_nested_irq outside of =
sdw_dev_lock")
Signed-off-by: Jizhou Tong <fqwqf@fqwqf.xyz>
---
This applies on top of Jiawen Liu's probe error handling patch:
https://lore.kernel.org/all/tencent_768BC420EF74999D8200877ECD2A1BEB0B09@qq=
.com/

Changes since the RFC:
- Leave probe failure handling to Jiawen's =
patch. This change only
  synchronizes mapping publication, dispatch and =
teardown.
- Point Fixes at the change that moved dispatch outside =
sdw_dev_lock.
- Charles reviewed and tested the combined RFC. Given the =
split and
  new prerequisite, I have left those tags off pending =
confirmation.

RFC: https://lore.kernel.org/all/010601a20218c3b5-523b454f-b=
8b0-4259-9b20-524c1d435465-000000@ap-northeast-1.amazonses.com/

A userspace test paused dispatch after evaluating the IRQ argument.
With the prerequisite alone, teardown disposed of the mapping before
lookup. With this patch, teardown waited for dispatch to finish.

Built soundwire-bus.o with ARCH=3Darm64 W=3D1. In a four-vCPU arm64 KVM
guest with PROVE_LOCKING and DEBUG_ATOMIC_SLEEP, a simulated peripheral
ran three rounds of 200 bind/unbind cycles under concurrent alerts.
The nested handler took sdw_dev_lock and slept. Lockdep stayed enabled
and reported no warnings. I haven't reproduced this on a physical codec.

I used OpenAI Codex to split the RFC, draft the message and run the tests.

 drivers/soundwire/bus.c       |  4 ++--
 drivers/soundwire/irq.c       | =
22 ++++++++++++++++++++--
 drivers/soundwire/irq.h       |  5 +++++
 drivers/soundwire/slave.c     |  1 +
 include/linux/soundwire/sdw.h |  3 =
+++
 5 files changed, 31 insertions(+), 4 deletions(-)

diff --git a/drivers/soundwire/bus.c b/drivers/soundwire/bus.c
index 15c66effbf4f448f77903da29780d7f036eb4750..7ad57800689fb720aee65c05464=
94ef76318024f 100644
--- a/drivers/soundwire/bus.c
+++ =
b/drivers/soundwire/bus.c
@@ -1781,8 +1781,8 @@ static int =
sdw_handle_slave_alerts(struct sdw_slave *slave)
=20
 		/* Update the Slave driver */
 		if (slave_notify) {
-			if (slave->prop.use_domain_irq && slave->irq)
-				=
handle_nested_irq(slave->irq);
+			if (slave->prop.use_domain_irq)
+				sdw_irq_handle(slave);
=20
 			mutex_lock(&slave->sdw_dev_lock);
=20
diff --git a/drivers/soundwire/irq.c b/drivers/soundwire/irq.c
index 9618c10ddaccade0bbc25fd459183eb8b6f150b8..9214c544887b00c6ff95c922953=
20357d9b7b340 100644
--- a/drivers/soundwire/irq.c
+++ =
b/drivers/soundwire/irq.c
@@ -2,10 +2,13 @@
 // Copyright (C) 2023 Cirrus =
Logic, Inc. and
 //                    Cirrus Logic International =
Semiconductor Ltd.
=20
+#include <linux/cleanup.h>
 #include <linux/device.=
h>
 #include <linux/fwnode.h>
+#include <linux/interrupt.h>
 #include <linux/irq.h>
 #include <linux/irqdomain.h>
+#include <linux/rwsem.h>
 #include <linux/soundwire/sdw.h>
 #include "irq.h"
=20
@@ -49,9 +52,15 @@ void sdw_irq_delete(struct sdw_bus=
 *bus)
 static void sdw_irq_dispose_mapping(void *data)
 {
 	struct sdw_slave *slave =3D data;
+	unsigned int irq;
+
+	/* Drain nested handlers and prevent new dispatches before disposal. */
+	scoped_guard(rwsem_write, &slave->irq_lock) {
+		irq =3D slave->irq;
+		slave->irq =3D 0;
+	}
=20
-	irq_dispose_mapping(slave->irq);
-	slave->irq =3D 0;
+	irq_dispose_mapping(irq);
 }
=20
 int sdw_irq_create_mapping(struct sdw_slave *slave)
@@ -71,7 +80,16 @@ int sdw_irq_create_mapping(struct sdw_slave *slave)
 		return ret;
 	}
=20
+	guard(rwsem_write)(&slave->irq_lock);
 	slave->irq =3D irq;
=20
 	return 0;
 }
+
+void sdw_irq_handle(struct =
sdw_slave *slave)
+{
+	guard(rwsem_read)(&slave->irq_lock);
+
+	if (slave->irq)
+		handle_nested_irq(slave->irq);
+}
diff --git a/drivers/soundwire/irq.h b/drivers/soundwire/irq.h
index 224c5aad22817a69adfec3d56ff30d49995d8a23..4af8258438f6e1e34548a8fd875=
99e2ae6076c1e 100644
--- a/drivers/soundwire/irq.h
+++ =
b/drivers/soundwire/irq.h
@@ -16,6 +16,7 @@ int sdw_irq_create(struct =
sdw_bus *bus,
 		   struct fwnode_handle *fwnode);
 void =
sdw_irq_delete(struct sdw_bus *bus);
 int sdw_irq_create_mapping(struct =
sdw_slave *slave);
+void sdw_irq_handle(struct sdw_slave *slave);
=20
 #else /* CONFIG_IRQ_DOMAIN */
=20
@@ -34,6 +35,10 @@ static inline int =
sdw_irq_create_mapping(struct sdw_slave *slave)
 	return 0;
 }
=20
+static inline void sdw_irq_handle(struct sdw_slave *slave)
+{
+}
+
 #endif /* CONFIG_IRQ_DOMAIN */
=20
 #endif /* __SDW_IRQ_H */
diff --git a/drivers/soundwire/slave.c b/drivers/soundwire/slave.c
index a7d2938b031d0f2d32986e93ffb2bd85e7d73520..ffe21bb04ff70e71af681b26cc4=
75ea65c188c68 100644
--- a/drivers/soundwire/slave.c
+++ b/drivers/soundwire/slave.c
@@ -65,6 +65,7 @@ int sdw_slave_add(struct =
sdw_bus *bus,
 	slave->probed =3D false;
 	slave->first_interrupt_done =3D =
false;
 	mutex_init(&slave->sdw_dev_lock);
+	init_rwsem(&slave->irq_lock);
=20
 	for (i =3D 0; i < SDW_MAX_PORTS; i++)
 		init_completion(&slave->port=
_ready[i]);
diff --git a/include/linux/soundwire/sdw.h =
b/include/linux/soundwire/sdw.h
index 77abd98ea92b82b4aa98d59b4180a6eae61d6=
9f9..1c8e6e0b8fb90d09e99857c2ce76d426183bbfd9 100644
--- a/include/linux/soundwire/sdw.h
+++ b/include/linux/soundwire/sdw.h
@@ -15,6 +15,7 @@
 #include <linux/lockdep_types.h>
 #include <linux/device-id/sdw.h>
 #include <linux/mutex.h>
+#include <linux/rwsem.h>
 #include <linux/types.h>
 #include <sound/sdca.h>
=20
@@ -645,6 +646,7 @@ struct sdw_slave_ops {
  * @id: MIPI device ID
  * @dev: Linux device
  * @index: internal ID for =
this slave
+ * @irq_lock: protects the IRQ mapping during nested interrupt =
handling
  * @irq: IRQ number
  * @status: Status reported by the Slave
  * @bus: Bus handle
@@ -678,6 +680,7 @@ struct sdw_slave {
 	struct sdw_slave_id id;
 	struct device dev;
 	int index;
+	struct rw_semaphore irq_lock;
 	int irq;
 	enum sdw_slave_status status;
 	struct sdw_bus *bus;

base-commit: 98540d5e5c12be07ea1ea735db8e9f76a9eb5b=
51
prerequisite-patch-id: b8f387d62e1bfb0f61f54049ed867fb5611e9616
