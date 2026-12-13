Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797201991;
	b=txp1ngoET8KYyttoVXpQbWfldiSP3I1mf1oZUZRfqNKjX/Xoc6DO+mwaWmonKrf3TZyT
	 2KJvXMkwz/5w/5WDvY85kQHwmQv2qLYf6+BZ0bZzNRK5exP6j11ftok1+t5hyT1UNO5ru
	 imzyB95Ag/UsPPMG1pipEHh1TiUXZZh2wzHhOYAyghCIOxBQ9uM1BjDS1YqBzL+tjvVI+
	 du6dDMs8I58/SowmhsgKMc35A653IKB0nYxqxMTAjXuymPK+YsF0qSzqoK6IyOLncSEKH
	 hOVAQzr37L6LgFfOir/vJeKD3s/BBn6cU3Rusacb+lqJFJgRxvMg92zUwzDbXyt4NBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797201991;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=/Wu2skF5d7crjgLedi7oRb1xwGCpA43T7S+RrsNHxF4=;
	b=XUXl9IjQJzKBvy2dEjzjAUcsXzCmQa+mXy+n9wUrHEpM3mef2ckyX0+oj/+INcKqN8wI
	 vUOlE8RU00sd6aypLMIq1Dy18F3wQfAcpwDdHtVdEBmG3SK3rHOessxfBnnJFUbsi7by5
	 lDqqYjtdDplpP3KIk5+AJ2X6M1LIgJ/RvU1vuCS7CaAiKsPBSTGUdD14f5AsWq97OdB9c
	 rynxLCHG+6HE1FyMMfAxp3oijgOKovfJlXFE9dDK1CyKcqoyegpZufoMRQ2FuM/Egihdp
	 Z4COgBXOuGNQW9vTfGii1MbVNtACLjmPPZZnMWwUBXcgc61n5pBVr2acCUCaADLZoSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=l3jB3khG;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 412E1606A31D;
	Sun, 13 Dec 2026 22:46:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 412E1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=l3jB3khG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=/W
	u2skF5d7crjgLedi7oRb1xwGCpA43T7S+RrsNHxF4=; b=l3jB3khGLXM6JOkeYS
	tCz+Ku0XA5F+Mt2nUUH4kPXB2BNyEjU52JuNSytCKxH/7WkkfJbdrRJUGpFRir7V
	LVYFTPoSz6iU859nyrcXOib8OzwGGTnXfzTdNcsW9JSkVYt2U8yct2M60mBNr87W
	3F8SHDwSr8rDDXdlaff6vAEzw=
Received: from localhost (unknown [])
	by gzga-smtp-mtada-g0-0 (Coremail) with SMTP id _____wD3H1gsIB9rK57WPQ--.31484S3;
	Mon, 14 Dec 2026 06:46:05 +0800 (CST)
From: Yong Zhang <zy349931@163.com>
To: andersson@kernel.org,
	broonie@kernel.org,
	srini@kernel.org
Cc: lgirdwood@gmail.com,
	perex@perex.cz,
	tiwai@suse.com,
	linux-arm-msm@vger.kernel.org,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yong Zhang <zy349931@163.com>
Subject: [PATCH v4 1/2] soc: qcom: apr: add a helper to publish the service callback
Date: Mon, 14 Dec 2026 06:46:02 +0800
Message-ID: <20261213224603.25387-2-zy349931@163.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213224603.25387-1-zy349931@163.com>
References: <20261213224603.25387-1-zy349931@163.com>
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
X-CM-TRANSID:_____wD3H1gsIB9rK57WPQ--.31484S3
X-Coremail-Antispam: 1Uf129KBjvJXoWxZF1fJFW8Gw15KF1rGr48Zwb_yoWrXrW3pF
	4UuFy3CrykXr47CwnxJr4UC3W5trs3JayUJryxG3WY9w15GF18tr9FyFyj9rWUA395AFsF
	y393tFy7C3srGw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pN_MVQUUUUU=
X-CM-SenderInfo: t21tkmqztrqiywtou0bp/xtbC6Q61umsfIC4p3wAA3k

The service callback is installed only after the driver's probe returns,
so a driver that sends a command from its probe and waits for the reply
never gets it: the reply is dropped while the service has no callback.
q6apm does exactly that with APM_CMD_GET_SPF_STATE at every boot and
waits for the full five second timeout.

Let drivers install their callback once their data is in place.  Add
gpr_set_callback(), which publishes the callback with release semantics,
and pair it with an acquire load in gpr_do_rx_callback().

Drivers that do not need an early callback keep the existing behaviour:
after a successful probe the core installs the driver's callback if the
driver has not done so already.

If the probe fails, drop the callback, drain the receive workqueue and
clear the driver data, so that a reply racing with the teardown cannot
dereference freed memory and a later probe cannot observe stale data.

Tested on the Xiaomi Pad 6S Pro (sm8550): the reply is delivered while
the driver is probing, so most boots no longer wait for the timeout.

Fixes: ec1471a898cc ("soc: qcom: apr: Add GPR support")
Signed-off-by: Yong Zhang <zy349931@163.com>
---
 drivers/soc/qcom/apr.c       | 24 ++++++++++++++++++++----
 include/linux/soc/qcom/apr.h | 14 ++++++++++++++
 2 files changed, 34 insertions(+), 4 deletions(-)

diff --git a/drivers/soc/qcom/apr.c b/drivers/soc/qcom/apr.c
index 028e57bfa..32f60eeb5 100644
--- a/drivers/soc/qcom/apr.c
+++ b/drivers/soc/qcom/apr.c
@@ -263,6 +263,7 @@ static int gpr_do_rx_callback(struct packet_router *gpr, struct apr_rx_buf *abuf
 {
 	uint16_t hdr_size, ver;
 	struct pkt_router_svc *svc = NULL;
+	gpr_port_cb callback;
 	struct gpr_resp_pkt resp;
 	struct gpr_hdr *hdr;
 	unsigned long flags;
@@ -306,8 +307,10 @@ static int gpr_do_rx_callback(struct packet_router *gpr, struct apr_rx_buf *abuf
 		return -EINVAL;
 	}
 
-	if (svc->callback)
-		svc->callback(&resp, svc->priv, 0);
+	/* Pairs with the release store in gpr_set_callback(). */
+	callback = smp_load_acquire(&svc->callback);
+	if (callback)
+		callback(&resp, svc->priv, 0);
 
 	return 0;
 }
@@ -342,11 +345,24 @@ static int apr_device_probe(struct device *dev)
 {
 	struct apr_device *adev = to_apr_device(dev);
 	struct apr_driver *adrv = to_apr_driver(dev->driver);
+	struct packet_router *apr = dev_get_drvdata(dev->parent);
 	int ret;
 
 	ret = adrv->probe(adev);
-	if (!ret)
-		adev->svc.callback = adrv->gpr_callback;
+	if (ret) {
+		/*
+		 * The driver may have installed its callback before it failed.
+		 * Drop it and drain the receive workqueue before devres frees
+		 * the driver data, and make sure the stale driver data cannot
+		 * be observed on a re-probe.
+		 */
+		WRITE_ONCE(adev->svc.callback, NULL);
+		flush_workqueue(apr->rxwq);
+		dev_set_drvdata(dev, NULL);
+	} else if (!READ_ONCE(adev->svc.callback)) {
+		/* Drivers that need replies while probing install it earlier. */
+		WRITE_ONCE(adev->svc.callback, adrv->gpr_callback);
+	}
 
 	return ret;
 }
diff --git a/include/linux/soc/qcom/apr.h b/include/linux/soc/qcom/apr.h
index 2e4231092..ebafab242 100644
--- a/include/linux/soc/qcom/apr.h
+++ b/include/linux/soc/qcom/apr.h
@@ -149,6 +149,20 @@ struct apr_device {
 
 typedef struct apr_device gpr_device_t;
 
+/**
+ * gpr_set_callback() - install the service callback
+ * @gdev: the GPR device
+ * @cb: the callback, or NULL to remove it
+ *
+ * Publishers use release semantics, so everything the driver set up
+ * before this call is visible to the callback.
+ */
+static inline void gpr_set_callback(gpr_device_t *gdev, gpr_port_cb cb)
+{
+	/* Pairs with the acquire load in gpr_do_rx_callback(). */
+	smp_store_release(&gdev->svc.callback, cb);
+}
+
 #define to_apr_device(d) container_of(d, struct apr_device, dev)
 #define svc_to_apr_device(d) container_of(d, struct apr_device, svc)
 
-- 
2.56.1

