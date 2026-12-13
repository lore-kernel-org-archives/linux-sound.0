Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797170893;
	b=fUrcASKwr94on9znNJlytTO9NTtIflYF5LdzYS/iV3nRWsBLJI94sYYizYHaHB+Vdb3i
	 6EKp132o/gLUnutBw92pQbhjVjImImyGLKWqZS3Z4k254hr81/r1ZCucdK+mdwIpiN6sX
	 uQojVx6JN90TfptGHBffX+N2VAHgwc32p0agI/UW5iROOy3thNwgHxjQleKlXNd9f7v1v
	 LpWTTIJWZfuTvQfmIaqJr/zM1C/h9fjcClV8DdrHKpwi0GWj0Q9nHK8PuAc6KhWAuw9A8
	 TrKBb/VE0EJYV6HROnCJxD6zu63Rg+AIv36sty45XyzaFcUcajnKVCSkCyfuPtO1n/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797170893;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=NfmO7S1qIGyh2ExX2MFK4QU5QUw3SxvwSkoawLCArrA=;
	b=a8x8XpBzS78MaqNXsFL4DpE55F5ogEz8TXqCW6nY6Hspdu5O6UMlPpGEs6o817xufyUd
	 gu2Z6fJh7nHCzeOjFodu6gZ/9s826cA3BF+UO0D1ej2NNwOkaSDgnTMDjRIRrEjzJQepN
	 HVzpSUpNnnL4P/EALbK3JSwBSC2qpPtqOUZYUu2WDz6kmh7v1X8v/vIw3qaMspLG4Sdts
	 EWTOPm6a+B7ObYYSl9CHtoRArNHMb/75mdR2MFSEDqqTQI1V8hOTKZylNNbHiXbGnmGOa
	 0V8/mmZE3n/ip3jWWIqTl0jIVCYzpKXZVsQ27wUsQ2wvuweaUQNpaSRIoT9Yb5l7UTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=mUrTUfHu;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0043A606A327;
	Sun, 13 Dec 2026 14:08:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0043A606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=mUrTUfHu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Nf
	mO7S1qIGyh2ExX2MFK4QU5QUw3SxvwSkoawLCArrA=; b=mUrTUfHuGAAV181Bc9
	A7D1I05W+ZmBMLVsdcTcL6tzz5YIs/XjXKa9Hq42Oq2Mgoa76cS/5vgvjarjr2Ee
	iuuMEHh66WTNOb+i84+t3dDNJ2bou7WeZ/hyFdgsfCJx+Dk9SF+aP+UaA4yBsoMT
	ZNzdITBTERFw4q9po/Y3370Rk=
Received: from localhost (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wD3t8msph5r4euvOA--.21989S2;
	Sun, 13 Dec 2026 22:07:41 +0800 (CST)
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
Subject: [PATCH] ASoC: qcom: q6apm: don't log an expected SPF state timeout
Date: Sun, 13 Dec 2026 22:07:39 +0800
Message-ID: <20261213140740.12421-1-zy349931@163.com>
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
X-CM-TRANSID:_____wD3t8msph5r4euvOA--.21989S2
X-Coremail-Antispam: 1Uf129KBjvJXoW3JF1kuF1xKr18CFyktF4Utwb_yoW7ZF4rpa
	92ga90qr4kZayS9ry7KrWUCFWftryxtFsrAr1kZay0kwnxJrn8Gw1UAw1jk3Wa9rZxKF4f
	GFWqvFn8Cw1DJaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pE5l1hUUUUU=
X-CM-SenderInfo: t21tkmqztrqiywtou0bp/xtbC6g03PGsepq2K7gAA32

APM_CMD_GET_SPF_STATE doubles as a DSP readiness check: q6prm_probe()
and apm_probe() send it while the audio DSP may still be booting.  A
timeout is a valid answer and the caller defers and retries.  It
currently prints an error on every boot:

  qcom-apm gprsvc:service:2:1: CMD timeout for [1001021] opcode

Add a silent_timeout argument to audioreach_send_cmd_sync() and use it
for the SPF state query, so that only unexpected timeouts are logged as
errors.  The five second wait is unchanged; a short delay before the
query was tried and did not help because the DSP was not ready yet.

Tested on the Xiaomi Pad 6S Pro (sm8550): the message is gone and audio
playback and capture still work.

This change was developed with AI assistance: the analysis, initial patch
text and the device testing were done with an AI coding assistant, and the
submitter reviewed the result and takes responsibility for it.

Signed-off-by: Yong Zhang <zy349931@163.com>
---
 sound/soc/qcom/qdsp6/audioreach.c | 11 ++++++++---
 sound/soc/qcom/qdsp6/audioreach.h |  3 ++-
 sound/soc/qcom/qdsp6/q6apm.c      | 19 +++++++++++++++++--
 sound/soc/qcom/qdsp6/q6prm.c      |  2 +-
 4 files changed, 28 insertions(+), 7 deletions(-)

diff --git a/sound/soc/qcom/qdsp6/audioreach.c b/sound/soc/qcom/qdsp6/audioreach.c
index b682a6a7e..3395025b5 100644
--- a/sound/soc/qcom/qdsp6/audioreach.c
+++ b/sound/soc/qcom/qdsp6/audioreach.c
@@ -593,7 +593,8 @@ EXPORT_SYMBOL_GPL(audioreach_alloc_graph_pkt);
 int audioreach_send_cmd_sync(struct device *dev, gpr_device_t *gdev,
 			     struct gpr_ibasic_rsp_result_t *result, struct mutex *cmd_lock,
 			     gpr_port_t *port, wait_queue_head_t *cmd_wait,
-			     struct gpr_pkt *pkt, uint32_t rsp_opcode)
+			     struct gpr_pkt *pkt, uint32_t rsp_opcode,
+			     bool silent_timeout)
 {
 
 	struct gpr_hdr *hdr = &pkt->hdr;
@@ -620,7 +621,10 @@ int audioreach_send_cmd_sync(struct device *dev, gpr_device_t *gdev,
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
@@ -643,7 +647,8 @@ int audioreach_graph_send_cmd_sync(struct q6apm_graph *graph, struct gpr_pkt *pk
 	pkt->hdr.dest_domain = audioreach_gpr_dest_domain(graph->apm->gdev);
 
 	return audioreach_send_cmd_sync(graph->dev, NULL,  &graph->result, &graph->lock,
-					graph->port, &graph->cmd_wait, pkt, rsp_opcode);
+					graph->port, &graph->cmd_wait, pkt, rsp_opcode,
+					false);
 }
 EXPORT_SYMBOL_GPL(audioreach_graph_send_cmd_sync);
 
diff --git a/sound/soc/qcom/qdsp6/audioreach.h b/sound/soc/qcom/qdsp6/audioreach.h
index 587f14ce7..27de164ee 100644
--- a/sound/soc/qcom/qdsp6/audioreach.h
+++ b/sound/soc/qcom/qdsp6/audioreach.h
@@ -1029,7 +1029,8 @@ int audioreach_send_cmd_sync(struct device *dev, gpr_device_t *gdev,
 			     struct gpr_ibasic_rsp_result_t *result,
 			     struct mutex *cmd_lock, gpr_port_t *port,
 			     wait_queue_head_t *cmd_wait,
-			     struct gpr_pkt *pkt, uint32_t rsp_opcode);
+			     struct gpr_pkt *pkt, uint32_t rsp_opcode,
+			     bool silent_timeout);
 int audioreach_graph_send_cmd_sync(struct q6apm_graph *graph,
 				   struct gpr_pkt *pkt,
 				   uint32_t rsp_opcode);
diff --git a/sound/soc/qcom/qdsp6/q6apm.c b/sound/soc/qcom/qdsp6/q6apm.c
index 4cb597d73..01755227e 100644
--- a/sound/soc/qcom/qdsp6/q6apm.c
+++ b/sound/soc/qcom/qdsp6/q6apm.c
@@ -37,7 +37,18 @@ int q6apm_send_cmd_sync(struct q6apm *apm, struct gpr_pkt *pkt,
 	pkt->hdr.dest_domain = audioreach_gpr_dest_domain(gdev);
 
 	return audioreach_send_cmd_sync(&gdev->dev, gdev, &apm->result, &apm->lock,
-					NULL, &apm->wait, pkt, rsp_opcode);
+					NULL, &apm->wait, pkt, rsp_opcode, false);
+}
+
+static int q6apm_send_cmd_sync_may_timeout(struct q6apm *apm, struct gpr_pkt *pkt,
+					   uint32_t rsp_opcode)
+{
+	gpr_device_t *gdev = apm->gdev;
+
+	pkt->hdr.dest_domain = audioreach_gpr_dest_domain(gdev);
+
+	return audioreach_send_cmd_sync(&gdev->dev, gdev, &apm->result, &apm->lock,
+					NULL, &apm->wait, pkt, rsp_opcode, true);
 }
 
 static struct audioreach_graph *q6apm_get_audioreach_graph(struct q6apm *apm, uint32_t graph_id)
@@ -149,7 +160,11 @@ static int q6apm_get_apm_state(struct q6apm *apm)
 	if (IS_ERR(pkt))
 		return PTR_ERR(pkt);
 
-	q6apm_send_cmd_sync(apm, pkt, APM_CMD_RSP_GET_SPF_STATE);
+	/*
+	 * This query doubles as a DSP readiness check: the DSP may still be
+	 * booting when it is sent, and a timeout is an expected answer.
+	 */
+	q6apm_send_cmd_sync_may_timeout(apm, pkt, APM_CMD_RSP_GET_SPF_STATE);
 
 	return apm->state;
 }
diff --git a/sound/soc/qcom/qdsp6/q6prm.c b/sound/soc/qcom/qdsp6/q6prm.c
index 73b5a96e8..e25d72429 100644
--- a/sound/soc/qcom/qdsp6/q6prm.c
+++ b/sound/soc/qcom/qdsp6/q6prm.c
@@ -60,7 +60,7 @@ static int q6prm_send_cmd_sync(struct q6prm *prm, struct gpr_pkt *pkt, uint32_t
 	pkt->hdr.dest_domain = audioreach_gpr_dest_domain(prm->gdev);
 
 	return audioreach_send_cmd_sync(prm->dev, prm->gdev, &prm->result, &prm->lock,
-					NULL, &prm->wait, pkt, rsp_opcode);
+					NULL, &prm->wait, pkt, rsp_opcode, false);
 }
 
 static int q6prm_set_hw_core_req(struct device *dev, uint32_t hw_block_id, bool enable)
-- 
2.56.1

