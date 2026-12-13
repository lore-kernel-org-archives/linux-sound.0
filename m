Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797204005;
	b=4W4d04xyZ1jyI1d7uZOadgrgiMEyIk7IddSo3UyOPCqYQObk3bX4Uk6Iis99x2pRA4KW
	 hja4PA9pW63pntwCeiDFdGV2Y/iwjn9EyPDQCSBlDaRWmKIf/xg0BBEROvVhx2t/erXf9
	 26T2pGfdsOzyZOLjoIsIvxHIt6anMCbO8wAIqwpFlcikCtMKTXXY1YiXbKBa5yQh7quBL
	 ua8EePUgxr02tS09uR8TzfrCDO1ARBp8jYsDLSorFby4t6EdEPoHR1q9euOoErnt0hutb
	 ewQ1y5nW0BIKQY95FdgBNmePx9YJ2O4lmbZ+641py9tWPQNCYKcaSaBq4iVHV3uxE0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797204005;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=qOvDGrv67SmpmL69RBl6DxYrV7j71jxpCL1hEnO1AQ4=;
	b=QtksFD5zmCY8mh0wjYoE7Rp1mXCUJkMGcRNpd+JJYlC64QxH3DeiQWGEFoeKO6edc1gO
	 l/5LDePglmHyxLZ72Bag6eQ0L7nHJUF3Xk7VbKHi7wKNcKPlw6gPPJAwV+ilrx/OS+dQZ
	 CPThJJsCztMgDyL5OuFB8IawxvZvwRnN9T3q1UIQn75wjzoaweZTiFWyjMHcsv0+20ZSg
	 YJ2iBDYX09PN4BThfdzfZYSRjbaEhLV2oKeGzjcwaVgd18g+KeyCYKaagtWtsM+23NEVC
	 yD05/zUh2HQqqfsGbhFWyOO+MYO84F+5LrTJSzyjxWhgeJR3T3uJgafe+bkoTud4gSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Uswdi2xF;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37AA0606A31D;
	Sun, 13 Dec 2026 23:20:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37AA0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Uswdi2xF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=qO
	vDGrv67SmpmL69RBl6DxYrV7j71jxpCL1hEnO1AQ4=; b=Uswdi2xFOkHoFeIHC2
	4AxJnA5vej4BeH3TnCIRuV7boKqX+/dXplxk9X2a3Rgqxk7TN9E8HRaHYmbpXjEo
	6SZKrUlT9h+iqjg2it8TN8cTx9Re28yF5nq/k73MDrDWzVQzXOfrB0CHnMxRk0Oh
	TLbQDWxjh/wz73n/zw8IH9cdc=
Received: from localhost (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgA3SCcKKB9r5tAvLw--.53320S4;
	Mon, 14 Dec 2026 07:19:40 +0800 (CST)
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
Subject: [PATCH v5 2/2] ASoC: qcom: q6apm: install the callback once the driver data is ready
Date: Mon, 14 Dec 2026 07:19:37 +0800
Message-ID: <20261213231937.8635-3-zy349931@163.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213231937.8635-1-zy349931@163.com>
References: <20261213231937.8635-1-zy349931@163.com>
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
X-CM-TRANSID:PigvCgA3SCcKKB9r5tAvLw--.53320S4
X-Coremail-Antispam: 1Uf129KBjvJXoW7Ary8ur47ZryrZr17tFy8AFb_yoW5JFy3pr
	s8WF9Ig3yDZFWxZw12qF4Uua4SkrWftFZxGr10kw1S93W5GF4rGr9rA342kFW3AFWkKF47
	uw15Kr15Kw4DJaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zE1xRDUUUUU=
X-CM-SenderInfo: t21tkmqztrqiywtou0bp/xtbC6QyvtGsfKAwJ7gAA3J

q6apm sends APM_CMD_GET_SPF_STATE from its probe and waits for the reply.
Install the service callback once the driver data is in place, so that
the reply is handled instead of being dropped.

The callback is published with release semantics through
gpr_set_callback(), which pairs with the acquire load in the GPR receive
path.  Publish the q6apm pointer only after that, also with release
semantics, so a concurrent q6apm_is_adsp_ready() cannot observe the
driver before its callback is installed.

Fixes: 5477518b8a0e ("ASoC: qdsp6: audioreach: add q6apm support")
Signed-off-by: Yong Zhang <zy349931@163.com>
---
 sound/soc/qcom/qdsp6/q6apm.c | 24 ++++++++++++++++++++----
 1 file changed, 20 insertions(+), 4 deletions(-)

diff --git a/sound/soc/qcom/qdsp6/q6apm.c b/sound/soc/qcom/qdsp6/q6apm.c
index 4cb597d73..64b03f595 100644
--- a/sound/soc/qcom/qdsp6/q6apm.c
+++ b/sound/soc/qcom/qdsp6/q6apm.c
@@ -29,6 +29,8 @@ struct apm_graph_mgmt_cmd {
 
 static struct q6apm *g_apm;
 
+static int apm_callback(const struct gpr_resp_pkt *data, void *priv, int op);
+
 int q6apm_send_cmd_sync(struct q6apm *apm, struct gpr_pkt *pkt,
 			uint32_t rsp_opcode)
 {
@@ -156,8 +158,11 @@ static int q6apm_get_apm_state(struct q6apm *apm)
 
 bool q6apm_is_adsp_ready(void)
 {
-	if (g_apm)
-		return q6apm_get_apm_state(g_apm);
+	/* Pairs with the release store in apm_probe(). */
+	struct q6apm *apm = smp_load_acquire(&g_apm);
+
+	if (apm)
+		return q6apm_get_apm_state(apm);
 
 	return false;
 }
@@ -904,7 +909,17 @@ static int apm_probe(gpr_device_t *gdev)
 	idr_init(&apm->modules_idr);
 
 	dev_set_drvdata(dev, apm);
-	g_apm = apm;
+
+	/*
+	 * Install the callback once the driver data is in place: the state
+	 * query below is answered asynchronously and the reply is handled by
+	 * apm_callback().  Publish the driver with release semantics, so a
+	 * concurrent q6apm_is_adsp_ready() cannot observe it before the
+	 * callback is installed.
+	 */
+	gpr_set_callback(gdev, apm_callback);
+	/* Publish the driver only once its callback is installed. */
+	smp_store_release(&g_apm, apm);
 
 	q6apm_get_apm_state(apm);
 
@@ -923,7 +938,8 @@ static int apm_probe(gpr_device_t *gdev)
 
 static void apm_remove(gpr_device_t *gdev)
 {
-	g_apm = NULL;
+	/* Pairs with the acquire load in q6apm_is_adsp_ready(). */
+	smp_store_release(&g_apm, NULL);
 	of_platform_depopulate(&gdev->dev);
 	snd_soc_unregister_component(&gdev->dev);
 }
-- 
2.56.1

