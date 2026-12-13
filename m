Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797198271;
	b=YRXdiiwaFw1qpt5JqjBngMujHfWrMnDBsSqbs5jROv7ULPJ9jtZEK55XDX3bw/WdDYnc
	 Kjz5KB9yAenJ+l/tZ3BZTeo0LviuiWjcaW2IAobH9udcr1W9vBF+nJUB4fK5AIsyLY0+9
	 0oqatqfc3usuBrcRBM1vLBr//WJcyYK1F5usm6ts0CFnBD51E82jJQjbkkAREc2zPY4wG
	 y+WJOzMZFO7KTktVmZyKXMe/0aCq+m01T7TXC7zruqq7exGoN0Zor4S6JIUh+cOYjFdm2
	 3Upn5IyY/qoZZLkhhON97XHSjHuq3H7s6fh+SYcIb82XPPXtowxGlx5O2VLmJPBAtRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797198271;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=0agYWYL4YDZ8C9E7LDfl7KcZFbNl9+fRfLy8tAvsP40=;
	b=xwYlz/Bc0+g7dM4E7R/2eVo1BG7hxNm0Svek8QYF/vE4bcL0ikgjQMrX9e4zRYMGmObI
	 dflPhXQ2F3jbD85cm6n4O6Ouk3s1SCReCSrbq35PGvozhVUuHr8WVztSy94K5rsaCbFjJ
	 yLC1mD9OX9oNzPAHc8G1OJLt3dHY+MzKcPdVidNj2CKeVa+QTdnyHqCNu03SxNQonWwKA
	 84rcSPQAtNnWpeBwrEFv/kEajM9zXPI6dSzfud4r9NNHZPJbTYgrhFeloYO4Wx5FSdtdR
	 x5Ky+T8efjEM/Z7wC8MoYVdIiqVNIzoqccbQ5bsj8FFkIdCxQngjA2MIH+u3B/X4mww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=S791a7EQ;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5D81606A695;
	Sun, 13 Dec 2026 21:44:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5D81606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=S791a7EQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=0a
	gYWYL4YDZ8C9E7LDfl7KcZFbNl9+fRfLy8tAvsP40=; b=S791a7EQywvNmCpYsW
	/dy5QCpjRTUNe5RlYqOJUMIwlQzjIkwpssh/HesbrMxI/3Qnw6GO8BcR00fhjNLo
	pHidXbq0EQUBGVBiSn8rSMRQHKoHAPQ80vhBJDgMjaPay4bDWlMkOEc+5dazLSwa
	VwDaaVovoFrZnbSwo6C+qKKSQ=
Received: from localhost (unknown [])
	by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id _____wD356KjER9rIuYyOg--.41383S2;
	Mon, 14 Dec 2026 05:44:04 +0800 (CST)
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
Subject: [PATCH] ASoC: qcom: q6apm/q6prm: publish driver data with release semantics
Date: Mon, 14 Dec 2026 05:44:02 +0800
Message-ID: <20261213214402.18351-1-zy349931@163.com>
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
X-CM-TRANSID:_____wD356KjER9rIuYyOg--.41383S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxWrW5tFWxWry7Zr4DKr1xZrb_yoW5Ww1xpr
	WDua90vrykAFWfZ347tF48ua4Sgws7Aa9xJr10k3yakw15Grs5Z3srJry2vFWYkrWDKFZ7
	GFyY9ryFkrykJ3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pi6VbDUUUUU=
X-CM-SenderInfo: t21tkmqztrqiywtou0bp/xtbC6gQQFWsfEaSSEAAA3o

The GPR callback can run as soon as the service is registered, and the
APR core now installs it before the driver's probe runs so that a reply
to a command sent from probe is not dropped.  The callback reads the
driver data with dev_get_drvdata(), while probe stores it with
dev_set_drvdata() after initialising the structures it points to; both
are plain accesses, so on weakly ordered CPUs the store can become
visible before the initialisation.

Publish the driver data with smp_store_release() and load it with
smp_load_acquire() in the callback of both drivers.

Signed-off-by: Yong Zhang <zy349931@163.com>
---
 sound/soc/qcom/qdsp6/q6apm.c | 10 ++++++++--
 sound/soc/qcom/qdsp6/q6prm.c |  9 +++++++--
 2 files changed, 15 insertions(+), 4 deletions(-)

diff --git a/sound/soc/qcom/qdsp6/q6apm.c b/sound/soc/qcom/qdsp6/q6apm.c
index 4cb597d73..bf95796aa 100644
--- a/sound/soc/qcom/qdsp6/q6apm.c
+++ b/sound/soc/qcom/qdsp6/q6apm.c
@@ -903,7 +903,12 @@ static int apm_probe(gpr_device_t *gdev)
 
 	idr_init(&apm->modules_idr);
 
-	dev_set_drvdata(dev, apm);
+	/*
+	 * Publish the driver data before the state query below can be
+	 * answered; the callback pairs with this through
+	 * smp_load_acquire().
+	 */
+	smp_store_release(&dev->driver_data, apm);
 	g_apm = apm;
 
 	q6apm_get_apm_state(apm);
@@ -941,7 +946,8 @@ static int apm_callback(const struct gpr_resp_pkt *data, void *priv, int op)
 {
 	gpr_device_t *gdev = priv;
 	struct audioreach_graph_info *info;
-	struct q6apm *apm = dev_get_drvdata(&gdev->dev);
+	/* Pairs with the release store in apm_probe(). */
+	struct q6apm *apm = smp_load_acquire(&gdev->dev.driver_data);
 	struct apm_cmd_rsp_shared_mem_map_regions *rsp;
 	struct device *dev = &gdev->dev;
 	struct gpr_ibasic_rsp_result_t *result;
diff --git a/sound/soc/qcom/qdsp6/q6prm.c b/sound/soc/qcom/qdsp6/q6prm.c
index 73b5a96e8..b58496c34 100644
--- a/sound/soc/qcom/qdsp6/q6prm.c
+++ b/sound/soc/qcom/qdsp6/q6prm.c
@@ -190,7 +190,8 @@ EXPORT_SYMBOL_GPL(q6prm_set_lpass_clock);
 static int prm_callback(const struct gpr_resp_pkt *data, void *priv, int op)
 {
 	gpr_device_t *gdev = priv;
-	struct q6prm *prm = dev_get_drvdata(&gdev->dev);
+	/* Pairs with the release store in prm_probe(). */
+	struct q6prm *prm = smp_load_acquire(&gdev->dev.driver_data);
 	const struct gpr_ibasic_rsp_result_t *result;
 	const struct gpr_hdr *hdr = &data->hdr;
 
@@ -225,7 +226,11 @@ static int prm_probe(gpr_device_t *gdev)
 	cc->gdev = gdev;
 	mutex_init(&cc->lock);
 	init_waitqueue_head(&cc->wait);
-	dev_set_drvdata(dev, cc);
+	/*
+	 * Publish the driver data with release semantics; the callback
+	 * pairs with this through smp_load_acquire().
+	 */
+	smp_store_release(&dev->driver_data, cc);
 
 	if (!q6apm_is_adsp_ready())
 		return -EPROBE_DEFER;
-- 
2.56.1

