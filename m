Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797182320;
	b=3AND5SPiNbTG75Zh7Ges0eMGYpFQ6raaD3KPuQ1KSCajevK9SY1+c7oi/VKUXUfktkd2
	 KleWXqw34K3pWo3dLE9sHq9WcFRSqayXuk3SFYnfthUNsIi6VvugAFGV1sZvSyEqBMYqj
	 mpoLQ087uVcaevkLQJLpkZh7L1FGOxo9ftS2jLm6ieCTkwCgC63b7sOB/DnGGxpJfiyF5
	 BKOwL7TVN3T8nBUXYAwPqVsPO/BsKOZs44XRzzj0rFZuJwj1I05xgeFzLn2Pmbz1vH49L
	 C3+Ay59hpR151YNvf9Wy/epF96X6n/oBeHpcG8oggyIPfJJMks9a9KfX1ifHRY8uyRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797182320;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=bGZ8ozM3UdRfFAbWOKcWxxEsrzOSXeNLJtl/EMRddRk=;
	b=KcXmBAm+7FQtEs+mQnBQbknt/7mw3VVVGLdXBlasHl+oZNPf42pFe8SoKWRfuPdUs2mB
	 QJook4Xw2zyFVECfOm/5YVN+BU6c1mz/z0s0oMaGPYQa02L9qUTGKECZW0+Y516pcowyA
	 DG2Q8LcnvJNZ3JtUOyERJ7mbnKxGnsmJb+qnOggCKSxK7hwM16uEW89cLLL34uI3nSrdf
	 viUD19NNSosl2O3FGqKcJCjhQZYicWTIma7D9tZyQHyXv1YvkoFHeJKr/1QnFOlB/18Ik
	 HL9zVhqoOC94uaoyLdAPDUm2xCJIBWpC/KsmWcZrA+HOM4AXWtKOd1jMvZXqaOfqRKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=DFZ2vz78;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19BC4606A32D;
	Sun, 13 Dec 2026 17:18:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19BC4606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=DFZ2vz78
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=bG
	Z8ozM3UdRfFAbWOKcWxxEsrzOSXeNLJtl/EMRddRk=; b=DFZ2vz78D/YO/H2KYU
	8QasL7hX4IsK1asnPX7Rq40W6qoYjQOTwTo/mkjMmKM27FsfLTDY3A2bZPwNhsgJ
	dIUHUtV7SddwpBsk7aWxJosv+nmcMoYKTjU4KQi0TokBRUfsPhter02SX02Ll1Ly
	1o16WFTL7S1XOtGDJ5pYjt59o=
Received: from localhost (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgAH0JJO0x5rZxGWLg--.37806S2;
	Mon, 14 Dec 2026 01:18:06 +0800 (CST)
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
Subject: [PATCH v2] ASoC: qcom: q6apm: don't log an expected SPF state timeout
Date: Mon, 14 Dec 2026 01:18:05 +0800
Message-ID: <20261213171805.27296-1-zy349931@163.com>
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
X-CM-TRANSID:PygvCgAH0JJO0x5rZxGWLg--.37806S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxKF4xury3ZFy5WF1rJF1fZwb_yoWxXF18pa
	9Fga98ZrWkWayS9ryfWFWUCr43tr1xtwsrJr1v9ay0kwnIqrn8Gw1UAw1jk3W3ur9xKr4f
	WFyqqFn8Cw1DJaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0z_AwI9UUUUU=
X-CM-SenderInfo: t21tkmqztrqiywtou0bp/xtbC6g9qb2se008fbQAA37

APM_CMD_GET_SPF_STATE is also used as a DSP readiness check.  prm_probe()
sends it and defers when the DSP is not ready; apm_probe() calls it as
well but ignores the result.  While the DSP is still booting the query
times out, which is expected and not actionable, but it is logged as an
error on every boot:

  qcom-apm gprsvc:service:2:1: CMD timeout for [1001021] opcode

Add audioreach_send_cmd_sync_may_timeout(), which logs the timeout at
debug level, and use it for the SPF state query.  The existing helper and
all other call sites are unchanged.  The five second wait is kept; a
delay before the query was tried and did not help.

Tested on the Xiaomi Pad 6S Pro (sm8550): the message is gone and audio
playback and capture still work.

This change was developed with AI assistance: the analysis, initial patch
text and the device testing were done with an AI coding assistant, and the
submitter reviewed the result and takes responsibility for it.

Signed-off-by: Yong Zhang <zy349931@163.com>
---
 sound/soc/qcom/qdsp6/audioreach.c | 35 ++++++++++++++++++++++++++-----
 sound/soc/qcom/qdsp6/audioreach.h |  5 +++++
 sound/soc/qcom/qdsp6/q6apm.c      | 22 ++++++++++++++++---
 3 files changed, 54 insertions(+), 8 deletions(-)

diff --git a/sound/soc/qcom/qdsp6/audioreach.c b/sound/soc/qcom/qdsp6/audioreach.c
index b682a6a7e..8ca36201f 100644
--- a/sound/soc/qcom/qdsp6/audioreach.c
+++ b/sound/soc/qcom/qdsp6/audioreach.c
@@ -590,10 +590,12 @@ void *audioreach_alloc_graph_pkt(struct q6apm *apm,
 }
 EXPORT_SYMBOL_GPL(audioreach_alloc_graph_pkt);
 
-int audioreach_send_cmd_sync(struct device *dev, gpr_device_t *gdev,
-			     struct gpr_ibasic_rsp_result_t *result, struct mutex *cmd_lock,
-			     gpr_port_t *port, wait_queue_head_t *cmd_wait,
-			     struct gpr_pkt *pkt, uint32_t rsp_opcode)
+static int audioreach_send_cmd_sync_common(struct device *dev, gpr_device_t *gdev,
+					   struct gpr_ibasic_rsp_result_t *result,
+					   struct mutex *cmd_lock, gpr_port_t *port,
+					   wait_queue_head_t *cmd_wait,
+					   struct gpr_pkt *pkt, uint32_t rsp_opcode,
+					   bool silent_timeout)
 {
 
 	struct gpr_hdr *hdr = &pkt->hdr;
@@ -620,7 +622,10 @@ int audioreach_send_cmd_sync(struct device *dev, gpr_device_t *gdev,
 		rc = wait_event_timeout(*cmd_wait, (result->opcode == hdr->opcode), 5 * HZ);
 
 	if (!rc) {
-		dev_err(dev, "CMD timeout for [%x] opcode\n", hdr->opcode);
+		if (silent_timeout)
+			dev_dbg(dev, "CMD timeout for [%x] opcode\n", hdr->opcode);
+		else
+			dev_err(dev, "CMD timeout for [%x] opcode\n", hdr->opcode);
 		rc = -ETIMEDOUT;
 	} else if (result->status > 0) {
 		dev_err(dev, "DSP returned error[%x] %x\n", hdr->opcode, result->status);
@@ -634,8 +639,28 @@ int audioreach_send_cmd_sync(struct device *dev, gpr_device_t *gdev,
 	mutex_unlock(cmd_lock);
 	return rc;
 }
+
+int audioreach_send_cmd_sync(struct device *dev, gpr_device_t *gdev,
+			     struct gpr_ibasic_rsp_result_t *result, struct mutex *cmd_lock,
+			     gpr_port_t *port, wait_queue_head_t *cmd_wait,
+			     struct gpr_pkt *pkt, uint32_t rsp_opcode)
+{
+	return audioreach_send_cmd_sync_common(dev, gdev, result, cmd_lock, port,
+					       cmd_wait, pkt, rsp_opcode, false);
+}
 EXPORT_SYMBOL_GPL(audioreach_send_cmd_sync);
 
+int audioreach_send_cmd_sync_may_timeout(struct device *dev, gpr_device_t *gdev,
+					 struct gpr_ibasic_rsp_result_t *result,
+					 struct mutex *cmd_lock, gpr_port_t *port,
+					 wait_queue_head_t *cmd_wait,
+					 struct gpr_pkt *pkt, uint32_t rsp_opcode)
+{
+	return audioreach_send_cmd_sync_common(dev, gdev, result, cmd_lock, port,
+					       cmd_wait, pkt, rsp_opcode, true);
+}
+EXPORT_SYMBOL_GPL(audioreach_send_cmd_sync_may_timeout);
+
 int audioreach_graph_send_cmd_sync(struct q6apm_graph *graph, struct gpr_pkt *pkt,
 				   uint32_t rsp_opcode)
 {
diff --git a/sound/soc/qcom/qdsp6/audioreach.h b/sound/soc/qcom/qdsp6/audioreach.h
index 587f14ce7..4e3415d0b 100644
--- a/sound/soc/qcom/qdsp6/audioreach.h
+++ b/sound/soc/qcom/qdsp6/audioreach.h
@@ -1030,6 +1030,11 @@ int audioreach_send_cmd_sync(struct device *dev, gpr_device_t *gdev,
 			     struct mutex *cmd_lock, gpr_port_t *port,
 			     wait_queue_head_t *cmd_wait,
 			     struct gpr_pkt *pkt, uint32_t rsp_opcode);
+int audioreach_send_cmd_sync_may_timeout(struct device *dev, gpr_device_t *gdev,
+					 struct gpr_ibasic_rsp_result_t *result,
+					 struct mutex *cmd_lock, gpr_port_t *port,
+					 wait_queue_head_t *cmd_wait,
+					 struct gpr_pkt *pkt, uint32_t rsp_opcode);
 int audioreach_graph_send_cmd_sync(struct q6apm_graph *graph,
 				   struct gpr_pkt *pkt,
 				   uint32_t rsp_opcode);
diff --git a/sound/soc/qcom/qdsp6/q6apm.c b/sound/soc/qcom/qdsp6/q6apm.c
index 4cb597d73..e8a042781 100644
--- a/sound/soc/qcom/qdsp6/q6apm.c
+++ b/sound/soc/qcom/qdsp6/q6apm.c
@@ -29,17 +29,29 @@ struct apm_graph_mgmt_cmd {
 
 static struct q6apm *g_apm;
 
-int q6apm_send_cmd_sync(struct q6apm *apm, struct gpr_pkt *pkt,
-			uint32_t rsp_opcode)
+static int q6apm_send_cmd_sync_common(struct q6apm *apm, struct gpr_pkt *pkt,
+				      u32 rsp_opcode, bool may_timeout)
 {
 	gpr_device_t *gdev = apm->gdev;
 
 	pkt->hdr.dest_domain = audioreach_gpr_dest_domain(gdev);
 
+	if (may_timeout)
+		return audioreach_send_cmd_sync_may_timeout(&gdev->dev, gdev,
+							   &apm->result, &apm->lock,
+							   NULL, &apm->wait, pkt,
+							   rsp_opcode);
+
 	return audioreach_send_cmd_sync(&gdev->dev, gdev, &apm->result, &apm->lock,
 					NULL, &apm->wait, pkt, rsp_opcode);
 }
 
+int q6apm_send_cmd_sync(struct q6apm *apm, struct gpr_pkt *pkt,
+			uint32_t rsp_opcode)
+{
+	return q6apm_send_cmd_sync_common(apm, pkt, rsp_opcode, false);
+}
+
 static struct audioreach_graph *q6apm_get_audioreach_graph(struct q6apm *apm, uint32_t graph_id)
 {
 	struct audioreach_graph_info *info;
@@ -149,7 +161,11 @@ static int q6apm_get_apm_state(struct q6apm *apm)
 	if (IS_ERR(pkt))
 		return PTR_ERR(pkt);
 
-	q6apm_send_cmd_sync(apm, pkt, APM_CMD_RSP_GET_SPF_STATE);
+	/*
+	 * This query also serves as a DSP readiness check, and the DSP may
+	 * still be booting when it is sent; a timeout here is expected.
+	 */
+	q6apm_send_cmd_sync_common(apm, pkt, APM_CMD_RSP_GET_SPF_STATE, true);
 
 	return apm->state;
 }
-- 
2.56.1

