Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798828980;
	b=dkIMUFlLuP0W3+UOz2MimBxqOGEwms/H0O2FJF6GWbUChk5tF5es/19V2D+3Yn57QjfO
	 Nh1NCJflN0f0sAwaEmkWfHvAA6pkZDcSnwiwa3nuNgfJbIUC2Rqx8W5fpM8Z0OJ7Ld/Wr
	 iS5fN4uCzQJYesq5qY6IS7mtcXBqAcmPU4EIvF9XLN+DjzsmE9gECk7Ma9qFHP4VlUd5U
	 29oEPFlEvkAQgmAEBIh2PwVPpT2x3uae5D9elH1E9QXBHec7fmyAmw7gfCSSbPkasXk9L
	 ByUsr1vCW9HI8LzoekGSpqWtrWWTX54rBv5egTzgBCc415OngawmX6+JS6EfD1L/r9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798828980;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CPnGYnbnDo5LRW0MguYMdrGQJ0VYx7FpthjQeTNZDa4=;
	b=E1Egm5mXuGJvAIRCGZv5pIrBM39bsYZ/GIZPJDwlTH52stJXFV3a4NKqSRMu7g44q/dn
	 RCWeB424pFjZaVT+gvPK2YW96EuF2ibuzK4C0EG4EQt5w46oNCRvRx/KHYPq0/LAnG0tS
	 vZEKx6TRhuVcdZnHYHeKeCVysOuGFEw3tZSLOn33o5K3+OHfqjSCwIYWkBowjumUUsaEe
	 DuMWsTBLhrd1TRA2G+GW/MgSF3e07pdNamxiRIpJ0K7uVXR7af7d3K57crqSBY3j2mJCm
	 c0RpmQsTXsUhqVGY91Bom46I8rysnvbZRzUZny/yfLmBj+tHM1LABfnENItjSXvlZAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fZyfVNhp;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94161606A31F
	for <linux-sound@vger.kernel.org>; Fri,  1 Jan 2027 18:43:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94161606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fZyfVNhp
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so79899215e9.2
        for <linux-sound@vger.kernel.org>; Fri, 01 Jan 2027 10:42:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798828978; x=1799433778; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CPnGYnbnDo5LRW0MguYMdrGQJ0VYx7FpthjQeTNZDa4=;
        b=fZyfVNhpG3dTpmlud1fXAVyXNBVdsukjhPbGT7c4UvWAKZ39S6X2TNYMT9qoamRCEV
         nrTEP+KdCCA/FYtGgeHBsiuV2cd0nCKxwUipcQO49fPBjH0mYg56vU692/fVGfEPqh/P
         CQtKpaolIKNwGZgu1r9lkBwvV4hea6XLvwFlI+v+nk9dDm0UCAF2OCLN6BWBIF3+Mn2n
         /5sUqTSStRH3QG81DC9Jiq7ziT10qAnKTCfnSybLhGz/NKexePBYBpKxYQyI89vE4wzu
         +OJEYNE3u+U09xVaUJ8yf2KIRSqtHSa1tS1uHoIeHhs4LZPCckcSU/OHH5LYfzPkMHfW
         o6Qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798828978; x=1799433778;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CPnGYnbnDo5LRW0MguYMdrGQJ0VYx7FpthjQeTNZDa4=;
        b=tjLo9zyWgt94qkwdoXu+tEV9+ybc7K823qtX00DA64QZeO+ymU8Sh8ynyLTpZ4PkDA
         dhfJbrfM6CKW6ILMS4REMBsoY4PQApAkO7ZrRoJq1Cz0+sw/uXTwZIAeqUu+mqocj7ip
         KXREKO7kQ70QQ0aWdFPNwxkfPUSo29yb8/t4cgaNP/He6c/ytf2dQY0IqvJVrH6BjK4b
         D8enf5NruluPDuyEBpAUy5Nb9hfSRfWzmuKux6gix+uBHzfrMom7fcAsACwdFoqEZgp8
         mAcafw47xmuh84Q6VPTDKAxfPqbSX0Sn2Ku419K30bxEik5L784xQek74wCvV9BEh5+z
         GIjw==
X-Forwarded-Encrypted: i=1; AL+hErE0eluFs3yqbk6ouoByB8SfUM6cDY2HiGs0xQePKGQ1BM/kp3pZ6o8i1KL3QMswpI3cza6N6NODQ5zHTQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHi4v5YgVylhMhkHo07U5KGocw8T9gn10NTFaTwz2QVZfAh8wA7
	SLHAZMRZSDv9tUJq727jyQsCuzZstsOcyzEztmZcutZAEK4hStfDq68=
X-Gm-Gg: AZFdTZe7Ymenxb72iqYt9qFaXrMdnrOPNAScQ9qm8sQuqlUSbbKPhvV9hOyEpI8pvH7
	mqfyz2d+audhA/cAd5lWLnWdKl079C4EZ6J9GCvAuh5LpJKZVLCPnzCOyJ4gumrycCMCnGkA7zG
	Zd7Rq1SbomeJUaId0+9XVI7uCBiKBjuo9pmJiAftQRgsFwu7P3FADps+V8+AMb8ZFY3ddnArMMs
	wlaGK6W1HuBT45hXNXOeSIdbHu5ZXG7iyg296HV7Jo/+Dfc3tJqTbP5AqAPoUtttszPZr6q4Dwh
	PMvx2FH30mutMpbtY9brFf3DQPERF9zQ2Mau3uv+YXgJr3GmJqJ1GWGqBYPYA4m04E57tZZIc41
	IdYJNPiL06yhhwtVZPScQ+a187rYRKJcHxOBBDz3ChGR4Ye2mLtVhWHvWq3e3RTdoDxeETqS2kb
	8m/Dk7eHA6g0Ru6IphW1r0r6y1bz5GXlBydNEwc7A6KSyXTnP5AeyiC1c7sWgjMVsQ9p98XPz1A
	X4Gqqx211UWC+7DO4Hm661EwRm1c7sH7fUOtQ7muaPhQQj4mJPG669dBAMZijNWGmBF4c9+uPZ/
	H64LFUgPj7vT+/M2VGT8j8trIyWXX7fOI0kdJjwWVhZs7AYwlGgfje7Myh3SBE9AarvAWh7343d
	IGKrbpyAovdjfZ+/cFA==
X-Received: by 2002:a05:600c:470a:b0:4bb:6687:5386 with SMTP id 5b1f17b1804b1-4bdcf8ce2f8mr518777155e9.19.1798828978490;
        Fri, 01 Jan 2027 10:42:58 -0800 (PST)
Received: from book4-edge.fritz.box ([185.217.229.208])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f96d9sm1331873765e9.8.2027.01.01.10.42.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 10:42:58 -0800 (PST)
From: Nicola Nicodemo <nicola084@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>,
	Vinod Koul <vkoul@kernel.org>,
	Bard Liao <yung-chuan.liao@linux.intel.com>
Cc: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
	linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	Nicola Nicodemo <nicola084@gmail.com>
Subject: [PATCH 2/2] soundwire: qcom: defer slave status handling to a workqueue
Date: Fri,  1 Jan 2027 19:42:39 +0100
Message-ID: <20270101184239.41819-3-nicola084@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20270101184239.41819-1-nicola084@gmail.com>
References: <20270101184239.41819-1-nicola084@gmail.com>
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

Calling sdw_handle_slave_status() synchronously from
swrm_runtime_resume() or the threaded IRQ handler causes a runtime-PM
self-deadlock whenever a peripheral reports SDW_SLAVE_ALERT (as
wcd9380-codec does):

- From swrm_runtime_resume() (when clock_stop_not_supported is set),
  sdw_handle_slave_alerts() calls pm_runtime_get_sync(&slave->dev)
  while the parent controller is still in RPM_RESUMING, deadlocking on
  its own runtime resume and leaving ASoC/userspace wedged in D state.
- From qcom_swrm_irq_handler(), calling sdw_handle_slave_alerts()
  inside the threaded IRQ handler deadlocks with
  synchronize_irq(ctrl->irq) in swrm_runtime_suspend() if the
  controller is concurrently runtime-suspending.

Defer sdw_handle_slave_status() to a dedicated status_work work_struct
(as cadence_master and amd_manager do) that reads SWRM_MCP_SLV_STATUS
into a local array under pm_runtime_get_sync(ctrl->dev).  Mask
SLAVE_PEND_IRQ in the IRQ handler until status_work handles and clears
the alert, mark the controller active before qcom_swrm_init(), and call
disable_work_sync(&ctrl->status_work) in the remove and probe error
paths.

Fixes: 74e79da9fd46 ("soundwire: qcom: add runtime pm support")
Signed-off-by: Nicola Nicodemo <nicola084@gmail.com>
---

Note: root-cause analysis and patch drafting were assisted by an AI
coding agent under my direction; I reviewed the changes and tested them
on Samsung Galaxy Book4 Edge 14" (X1E80100) hardware and compile-tested
against mainline 4282ca8931bb (W=1).
 drivers/soundwire/qcom.c | 77 +++++++++++++++++++++++++++++++++++++---
 1 file changed, 72 insertions(+), 5 deletions(-)

diff --git a/drivers/soundwire/qcom.c b/drivers/soundwire/qcom.c
index 4ff7004..c704565 100644
--- a/drivers/soundwire/qcom.c
+++ b/drivers/soundwire/qcom.c
@@ -17,6 +17,7 @@
 #include <linux/slab.h>
 #include <linux/pm_wakeirq.h>
 #include <linux/slimbus.h>
+#include <linux/workqueue.h>
 #include <linux/soundwire/sdw.h>
 #include <linux/soundwire/sdw_registers.h>
 #include <sound/pcm_params.h>
@@ -236,6 +237,7 @@ struct qcom_swrm_ctrl {
 	struct mutex port_lock;
 	/* Interrupt mask and broadcast completion lock */
 	struct mutex intr_lock;
+	struct work_struct status_work;
 	struct clk *hclk;
 	int irq;
 	u32 ee;
@@ -834,6 +836,66 @@ static void qcom_swrm_complete_broadcast(struct qcom_swrm_ctrl *ctrl)
 	}
 }
 
+static void qcom_swrm_update_intr_mask(struct qcom_swrm_ctrl *ctrl,
+				       u32 clear, u32 set)
+{
+	guard(mutex)(&ctrl->intr_lock);
+
+	ctrl->intr_mask = (ctrl->intr_mask & ~clear) | set;
+	if (ctrl->version < SWRM_VERSION_2_0_0)
+		ctrl->reg_write(ctrl,
+				ctrl->reg_layout[SWRM_REG_INTERRUPT_MASK_ADDR],
+				ctrl->intr_mask);
+	ctrl->reg_write(ctrl, ctrl->reg_layout[SWRM_REG_INTERRUPT_CPU_EN],
+			ctrl->intr_mask);
+}
+
+static void qcom_swrm_read_slave_status(struct qcom_swrm_ctrl *ctrl,
+					enum sdw_slave_status status[])
+{
+	u32 val;
+	int i;
+
+	ctrl->reg_read(ctrl, SWRM_MCP_SLV_STATUS, &val);
+	status[0] = SDW_SLAVE_UNATTACHED;
+
+	for (i = 1; i <= SDW_MAX_DEVICES; i++)
+		status[i] = (val >> (i * SWRM_MCP_SLV_STATUS_SZ)) &
+			    SWRM_MCP_SLV_STATUS_MASK;
+}
+
+static void qcom_swrm_status_work(struct work_struct *work)
+{
+	struct qcom_swrm_ctrl *ctrl =
+		container_of(work, struct qcom_swrm_ctrl, status_work);
+	enum sdw_slave_status status[SDW_MAX_DEVICES + 1];
+	int ret;
+
+	ret = pm_runtime_get_sync(ctrl->dev);
+	if (ret < 0 && (ret != -EACCES || pm_runtime_status_suspended(ctrl->dev))) {
+		if (ret != -EACCES)
+			dev_err_ratelimited(ctrl->dev,
+					    "pm_runtime_get_sync failed in %s, ret %d\n",
+					    __func__, ret);
+		pm_runtime_put_noidle(ctrl->dev);
+		return;
+	}
+
+	qcom_swrm_read_slave_status(ctrl, status);
+	sdw_handle_slave_status(&ctrl->bus, status);
+
+	/*
+	 * Clear any slave alert latched while status handling ran, then
+	 * unmask SLAVE_PEND_IRQ so subsequent alerts are delivered.
+	 */
+	ctrl->reg_write(ctrl, ctrl->reg_layout[SWRM_REG_INTERRUPT_CLEAR],
+			SWRM_INTERRUPT_STATUS_SLAVE_PEND_IRQ);
+	qcom_swrm_update_intr_mask(ctrl, 0, SWRM_INTERRUPT_STATUS_SLAVE_PEND_IRQ);
+
+	pm_runtime_mark_last_busy(ctrl->dev);
+	pm_runtime_put_autosuspend(ctrl->dev);
+}
+
 static irqreturn_t qcom_swrm_irq_handler(int irq, void *dev_id)
 {
 	struct qcom_swrm_ctrl *ctrl = dev_id;
@@ -864,7 +926,9 @@ static irqreturn_t qcom_swrm_irq_handler(int irq, void *dev_id)
 					dev_err_ratelimited(ctrl->dev,
 					    "no slave alert found.spurious interrupt\n");
 				} else {
-					sdw_handle_slave_status(&ctrl->bus, ctrl->status);
+					qcom_swrm_update_intr_mask(ctrl,
+						SWRM_INTERRUPT_STATUS_SLAVE_PEND_IRQ, 0);
+					schedule_work(&ctrl->status_work);
 				}
 
 				break;
@@ -878,7 +942,7 @@ static irqreturn_t qcom_swrm_irq_handler(int irq, void *dev_id)
 				} else {
 					qcom_swrm_get_device_status(ctrl);
 					qcom_swrm_enumerate(&ctrl->bus);
-					sdw_handle_slave_status(&ctrl->bus, ctrl->status);
+					schedule_work(&ctrl->status_work);
 				}
 				break;
 			case SWRM_INTERRUPT_STATUS_MASTER_CLASH_DET:
@@ -2003,6 +2067,7 @@ static int qcom_swrm_probe(struct platform_device *pdev)
 	dev_set_drvdata(&pdev->dev, ctrl);
 	mutex_init(&ctrl->port_lock);
 	mutex_init(&ctrl->intr_lock);
+	INIT_WORK(&ctrl->status_work, qcom_swrm_status_work);
 	init_completion(&ctrl->broadcast);
 	init_completion(&ctrl->enumeration);
 
@@ -2095,6 +2160,7 @@ static int qcom_swrm_probe(struct platform_device *pdev)
 		goto err_clk;
 	}
 
+	pm_runtime_set_active(dev);
 	qcom_swrm_init(ctrl);
 
 	if (ctrl->mm_role == QCOM_SWRM_MM_PRIMARY && ctrl->peer_ctrl) {
@@ -2118,7 +2184,6 @@ static int qcom_swrm_probe(struct platform_device *pdev)
 	pm_runtime_set_autosuspend_delay(dev, 3000);
 	pm_runtime_use_autosuspend(dev);
 	pm_runtime_mark_last_busy(dev);
-	pm_runtime_set_active(dev);
 	pm_runtime_enable(dev);
 
 #ifdef CONFIG_DEBUG_FS
@@ -2135,6 +2200,7 @@ err_master_add:
 	if (ctrl->wake_irq > 0 &&
 	    !irqd_irq_disabled(irq_get_irq_data(ctrl->wake_irq)))
 		disable_irq(ctrl->wake_irq);
+	disable_work_sync(&ctrl->status_work);
 	sdw_bus_master_delete(&ctrl->bus);
 err_clk:
 	/* tear down cross-link + mask peer IRQs before devres frees us */
@@ -2149,6 +2215,7 @@ err_clk:
 		ctrl->peer_ctrl = NULL;
 	}
 	clk_disable_unprepare(ctrl->hclk);
+	pm_runtime_set_suspended(dev);
 err_init:
 	return ret;
 }
@@ -2170,6 +2237,7 @@ static void qcom_swrm_remove(struct platform_device *pdev)
 	if (ctrl->wake_irq > 0 &&
 	    !irqd_irq_disabled(irq_get_irq_data(ctrl->wake_irq)))
 		disable_irq(ctrl->wake_irq);
+	disable_work_sync(&ctrl->status_work);
 	/* delete bus before dropping peer_ctrl; in-flight ops deref it */
 	sdw_bus_master_delete(&ctrl->bus);
 
@@ -2233,8 +2301,7 @@ static int __maybe_unused swrm_runtime_resume(struct device *dev)
 		/* wait for hw enumeration to complete */
 		wait_for_completion_timeout(&ctrl->enumeration,
 					    msecs_to_jiffies(TIMEOUT_MS));
-		qcom_swrm_get_device_status(ctrl);
-		sdw_handle_slave_status(&ctrl->bus, ctrl->status);
+		schedule_work(&ctrl->status_work);
 	} else {
 		reset_control_reset(ctrl->audio_cgcr);
 
-- 
2.56.1

