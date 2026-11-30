Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796068524;
	b=s6PQ8ezl5owx5hL54XbWLEjGzVnLy/zhFdIsG9BnFsFKvIL6l3YiksXJSiLRkTQK825n
	 LRzlEtJMzezuXLzeZlC1JGocY2Tb8ZSoj6cNDK4qt0DIzFdTg4XHzrPzZt0j4Hhq5Rwfu
	 Zxk84Rlidcz+KYNBrgWnqUsQHuogd4W5gM/cqVS88FGAgTqEML4nI9xJf01lxjZJ7EnK7
	 4cQYajL8COoWC19hCLGXTcbJzmiGTYwo6L1xFNonlcGEJ/I3ZDqLzQW0uDDsrbVDRudvi
	 kVKjDVStDOFZmJCOoEARPZy97xnKmUcJsrYixd0e4bpK93YIQZr3Rz4YVHcrPSrdROQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796068524;
	h=DMARC-Filter:X-Pm-Submission-Id:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=JG8Yqqd1S30hhkRA9mGge47Wmgoak7mkfu8uLJLPcFE=;
	b=atr8TTTHU3GgRo4nTpxV4n7yz2HJfL1c3ItrfkLfU01zG4rMhjNGxDwpqrhOEvBX9b+a
	 Y/Nb9zA0kClrJISx0Jo11YfrPCd4uV9jnEL4MW2CL59+0u/g1fZYo79yqiCshPIz2aOQU
	 M8MxS41XpGyi8mxVlLDfdwAMLik4Z0k89oCvhMIdJTCKS2eHGBvXs5+UK+6WX3w2/rmiw
	 zJhom3Vri1j4PNgHoZaglM550NQgRF6R6KVAd6WpcgyeAZdOFErwOPdECJSyL//EbmSMQ
	 /52Gebc6hsK0tqykuM7Ygj46JlqT6hZaSlb2eUlfsCKpupMP6moKy5k3NCVZ2las0pQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=phorex.org;
	spf=pass smtp.mailfrom=phorex.org;
	arc=none smtp.remote-ip=79.135.106.112
Received: from mail-106112.protonmail.ch (mail-106112.protonmail.ch [79.135.106.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFA2F606A334;
	Mon, 30 Nov 2026 19:55:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFA2F606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=phorex.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=phorex.org
X-Pm-Submission-Id: 4jdZW81wlqz1DFF9
From: Luke Macken <luke@phorex.org>
To: srini@kernel.org,
	vkoul@kernel.org,
	yung-chuan.liao@linux.intel.com
Cc: pierre-louis.bossart@linux.dev,
	okerixx@gmail.com,
	gopi.kanala@oss.qualcomm.com,
	linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Luke Macken <luke@phorex.org>
Subject: [PATCH v2] soundwire: qcom: wait for the link to stop before gating the clock
Date: Mon, 30 Nov 2026 12:55:10 -0700
Message-ID: <20261130195511.1713480-1-luke@phorex.org>
X-Mailer: git-send-email 2.43.0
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

swrm_runtime_suspend() gates hclk after sdw_bus_clk_stop() returns
without checking that the frame generator has stopped. On the ThinkPad
T14s Gen 7 (v3.1.0 controller) hclk comes from the LPASS WSA macro, and
gating it turns off the macro's SoundWire clock. A trace shows that the
frame generator can still be enabled when sdw_bus_clk_stop() returns.

On this laptop the speakers sometimes stay silent when playback starts
after a runtime suspend. A failure may leave one or both of these in
the log:

  qcom-soundwire 6c80000.soundwire: qcom_swrm_irq_handler: SWR bus clsh detected
  wsa884x-codec sdw:1:0:0217:0204:00:1: Parity error detected

Qualcomm's downstream driver sleeps 100 us after ClockStopNow, then on
newer controllers polls the link status until the frame generator has
stopped [1]. Do the same. If the poll times out, warn and gate the clock
anyway.

Before this change playback was silent in 34 out of 120 tries, each
after a runtime suspend. With it, playback was never silent and neither
message appeared.

Link: https://git.codelinaro.org/clo/la/platform/vendor/opensource/audio-kernel/-/blob/5adf8aa04e8f4d987a398c8be3e3d3cfd2feb9f9/soc/swr-mstr-ctrl.c#L2886-2895 # [1]
Fixes: 74e79da9fd46 ("soundwire: qcom: add runtime pm support")
Assisted-by: LLM
Signed-off-by: Luke Macken <luke@phorex.org>
---
Changes in v2:
- Shorter commit log and notes, no code change.

Tested on v7.4-rc4 with commit 6c067677192f ("soundwire: qcom: disable
the interrupt before gating the clock"), the 7.5 queues (soundwire/next,
sound, Qualcomm), two pending submissions for this driver and
out-of-tree patches for this laptop.

v1: https://lore.kernel.org/r/20261129202258.2613829-1-luke@phorex.org

 drivers/soundwire/qcom.c | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)

diff --git a/drivers/soundwire/qcom.c b/drivers/soundwire/qcom.c
index a4cb628971..8f3dbb9b16 100644
--- a/drivers/soundwire/qcom.c
+++ b/drivers/soundwire/qcom.c
@@ -915,6 +915,30 @@ static irqreturn_t qcom_swrm_irq_handler(int irq, void *dev_id)
 	return ret;
 }
 
+static void swrm_wait_for_frame_gen_disabled(struct qcom_swrm_ctrl *ctrl)
+{
+	int retry = SWRM_LINK_STATUS_RETRY_CNT;
+	u32 comp_sts;
+
+	/*
+	 * Downstream only checks the link status from v1.6 on, where HCLK
+	 * and MCLK are decoupled.
+	 */
+	if (ctrl->version <= SWRM_VERSION_1_5_1)
+		return;
+
+	do {
+		ctrl->reg_read(ctrl, ctrl->reg_layout[SWRM_REG_FRAME_GEN_ENABLED],
+			       &comp_sts);
+		if (!(comp_sts & SWRM_FRM_GEN_ENABLED))
+			return;
+
+		usleep_range(500, 510);
+	} while (retry--);
+
+	dev_warn_ratelimited(ctrl->dev, "link failed to disconnect\n");
+}
+
 static bool swrm_wait_for_frame_gen_enabled(struct qcom_swrm_ctrl *ctrl)
 {
 	int retry = SWRM_LINK_STATUS_RETRY_CNT;
@@ -1886,6 +1910,10 @@ static int __maybe_unused swrm_runtime_suspend(struct device *dev)
 			dev_err(dev, "bus clock stop failed %d", ret);
 			return ret;
 		}
+
+		/* Let the link stop before its clock is gated */
+		usleep_range(100, 105);
+		swrm_wait_for_frame_gen_disabled(ctrl);
 	}
 
 	disable_irq(ctrl->irq);

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.43.0

