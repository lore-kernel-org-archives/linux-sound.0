Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796413945;
	b=mC9pZEj7yjTQEYLo1Zg5b4RTp/y3v0To4f1vLo+Hk2teVwCeu1wZDdlbMozWghYfgiBU
	 Fx5nHF4S+b/paHwxkPuotMzAeXUyyUusm3yvBEtqhA/Kea+LnALHGaee7hvPKXeW/Kmhl
	 mVCBJCUtnUV8fpSwi+gA+lxl5AEwCDJtFba/G2nED86naGqWVMOqSxmhdmN37CouN3p76
	 39DedGoh1/JjDqNbQ0tdSPTCrXiNXNgydnEIMISItuNjCr+yPrc9WFK8R1F75aOSpcf42
	 nU/XDxvjTdGFeQb4ZM7eNUus9qIdu0eJq0V+KYqElLY8TZadumPJ9/qvsb0oAs2EQxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796413945;
	h=DMARC-Filter:X-Pm-Submission-Id:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=sFb19Cv0feFv2pihIamvM5WaJ8Rw7J5UeiOtO0WtZ8U=;
	b=hdi31S4KWBDZ02IVnV8knchGRUmXtpflzERXRKyYIWNKHJm1T0vQS6lSBSBy5jycaD4W
	 LBbh72BI5Zyvj4HI3T1+VJ7ELPc5sH/pw2lsLl8zWMWIvOJ0rFFwmvF7vlBzOAtHQ1aVO
	 rBAZgonQHNCHGKMErla2waNyawNPbqFoiXYAyLrf8U3EFszJu5wUUL3aqfCgVE0bPixhI
	 Wvy+oGo4vtSNpS1pnzWNUtghgCdFdOXKDl1GmsNrEjvOKUwPYaxM/jhy5LIG33H2OMpL+
	 T5C5X78FtzzHDSfIwiGP5TFr8QJ/JW/7zVWUO+/+ozaN5hWm5e5q1JOjBeu0PS5uHpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=phorex.org;
	spf=pass smtp.mailfrom=phorex.org;
	arc=none smtp.remote-ip=185.70.43.170
Received: from mail-43170.protonmail.ch (mail-43170.protonmail.ch [185.70.43.170])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53F91606A330
	for <linux-sound@vger.kernel.org>; Fri,  4 Dec 2026 19:52:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53F91606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=phorex.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=phorex.org
X-Pm-Submission-Id: 4jh2Fr2mJBz1DDLV
From: Luke Macken <luke@phorex.org>
To: srini@kernel.org,
	vkoul@kernel.org,
	yung-chuan.liao@linux.intel.com
Cc: pierre-louis.bossart@linux.dev,
	okerixx@gmail.com,
	gopi.kanala@oss.qualcomm.com,
	konrad.dybcio@oss.qualcomm.com,
	linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Luke Macken <luke@phorex.org>
Subject: [PATCH v3] soundwire: qcom: wait for the link to stop before gating the clock
Date: Fri,  4 Dec 2026 12:52:10 -0700
Message-ID: <20261204195210.3952887-1-luke@phorex.org>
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
Changes in v3:
- Skip the poll below v1.6.0 instead of up to v1.5.1 (Konrad)
- Link to v2: https://lore.kernel.org/r/20261130195511.1713480-1-luke@phorex.org

Changes in v2:
- Shorter commit log and notes, no code change
- Link to v1: https://lore.kernel.org/r/20261129202258.2613829-1-luke@phorex.org

 drivers/soundwire/qcom.c | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/drivers/soundwire/qcom.c b/drivers/soundwire/qcom.c
index a4cb628971..50eda38e1d 100644
--- a/drivers/soundwire/qcom.c
+++ b/drivers/soundwire/qcom.c
@@ -31,6 +31,7 @@
 #define SWRM_FRM_GEN_ENABLED					BIT(0)
 #define SWRM_VERSION_1_3_0					0x01030000
 #define SWRM_VERSION_1_5_1					0x01050001
+#define SWRM_VERSION_1_6_0					0x01060000
 #define SWRM_VERSION_1_7_0					0x01070000
 #define SWRM_VERSION_2_0_0					0x02000000
 #define SWRM_VERSION_3_1_0					0x03010000
@@ -915,6 +916,30 @@ static irqreturn_t qcom_swrm_irq_handler(int irq, void *dev_id)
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
+	if (ctrl->version < SWRM_VERSION_1_6_0)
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
@@ -1886,6 +1911,10 @@ static int __maybe_unused swrm_runtime_suspend(struct device *dev)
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

