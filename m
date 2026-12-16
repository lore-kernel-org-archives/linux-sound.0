Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429493;
	b=yfJvxI+/EXJ7MwZ8dnn0YKPVh+Qw0ynqzFIwcme7TGNVUwAVRlJ4HT0SSDsVOBgXCA/f
	 YLWB1aV80+thjxFCW3iHiafLvKRUYHbgKBkytf8GMLkbH8nj5Af2BfmlCfsSRUACJQhHb
	 Ei1URV/S2LvD1UA+1a4uBnk0FSw7mrMkYlFXClslQaG0oZtT2dzNxECjq3eZLSwC9EWm+
	 HAOCNd5OGOgKzj2eJ7I15KzGRKRAPsA6YpSj5+a785O1ahAcBLOd2nRakDBoFH9uSznH+
	 nLmQf+lYM26REs9rorUJbFgU30YCTu+8J2vOLxH7cSOrBFvhBk80RjCPU7nYQs8LaGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429493;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=43hGFrQ6DpZFqEpLbVET407TvabyliOXugiwREWdjTw=;
	b=tk6Jm55eCkiHyq31fon1GtV6tyiEooWElAE1P5qrKlIrWVfjaUTb1cJ2uTLoygRRlxLh
	 h4kLhdAKyL+G7OFpIssiz+Fi6C5tRLY/kLNEqRluNYk7pb7wtOYyuNh/HW5OOaU4jBRBz
	 gRk286m0kUc6+v7vJq7924UmHVH1CDDPQTdpIvs2xvLvWvWPaAJg+GuZPKyB/TeP63tS6
	 YPusk2h0me9Z+FH9YcsMjGG00awYzmcERfrg4Z1pdahdlKyz1dadjUTwk1vorZEkf7Ol1
	 Mg6eqO22A8Jqu2hhji2v6JVMns6Emg96AvIUOlLfBB2U3YxmK3BuOj8iB/7hXw7uEZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QApWZgfx;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="IZcE/+wX";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3017606A332
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 13:58:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3017606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QApWZgfx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IZcE/+wX
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbFFS3909887
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 13:58:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=43hGFrQ6DpZFqEpLbVET407TvabyliOXugi
	wREWdjTw=; b=QApWZgfxmfOiRE4yiKXMa7BssKHSM03199wmi40aDPeYLrgmOwN
	LLKDEJHmQUwThFszyn6jpHzrrYq4PDlPzNxfLfsndbODMdvFaJ0SnGOt6zesJYg2
	FGSrD3rAtRoiFfe9EYNK++vBwf1/LfniHytNp6rDC2aFVNnJooKHxPhDJUQNv+3t
	s5ckpB3Col0ZN9bBpuhDcFWmDxEZ3BX+Js9sDiT3+Pseqzho/SGA7TpXEjFYwJkj
	J3IIVPSbbjnnkodv1t8NBOsqffikzcsWq2vg26XXizDTy0KlHHJ3fG1WdZN3roEg
	NqHqtZeg/YBj0fYnP67t/xi3orHJ1HBqovQ==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkgmh3131-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 13:58:11 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b620482f7dso22887c88.0
        for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 05:58:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797429491; x=1798034291; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=43hGFrQ6DpZFqEpLbVET407TvabyliOXugiwREWdjTw=;
        b=IZcE/+wX0eHwun9nBz0ifgvV+qyvx9gk7nbZc9nbEANsasepmA0yKOrRq66TJA9A65
         S3hCCF7t0Z5touZOWTCPeBn8p2+IkmFfqzoyMj8h2U64/k8HNnUqJWct9YijJ5I6Szis
         2VmYEyGz/Qk/BucfxE6A5CUD2VdYZ4NLGp6a1zDSeUPneBKm/ctYmNfuM3OHH0RghesA
         AW54xMWpV7Tg7LSsD4X5ueORC3OL/Kuj3XNI+Pp+2tjtrdo/YnU0ONWiT8V1Jv9gvExQ
         YyhTy8/f1xbaoTus7KYCOgq1rTdmSUw3J2JX2ykPxDzJExo8kaVeyoEmQj3MXmqa0Qh8
         1JYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797429491; x=1798034291;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=43hGFrQ6DpZFqEpLbVET407TvabyliOXugiwREWdjTw=;
        b=EIZnR89f5FPSWRZX+CGQwCNVL7Ti92IHW0/x+bVofWB4d8mYCgRmKO0JI91MXV9Hu5
         HQ973ztfLeTWzF5wVZNty/fuGHJcqgKypEkaQzkUC5wSsB/0YTdJTz9v+TYbqPb5xSs4
         mAk8npq8JC1gW8oh8xEA9c9Od0PELRSFbXr7BcAZRalGis5lxBUlf4op7puoL/+dJqwH
         xtyhoML0dn9mkGsT17JKlkfMyvEyUU656+n/IQ2GA83oorzqidGG4MVeBE8vdqvXiVnC
         a/LG5c2GnucoK7ZmJ78+qGxHEpCUqYVgVjmcflPv2cNMVbpovnsjBt0G0JXuayc/DXDD
         qnIQ==
X-Forwarded-Encrypted: i=1; AL+hErFjtFu8RPuyK0ASrPOOAzgr1c66nD0CDUcXO1tbJalq4Lp4+OdjUnbfJ8V4hSM+4Bv4B2UFk5AFVKl8KA==@vger.kernel.org
X-Gm-Message-State: AB4q+uH39Na4mRUiLFEnR9wX+Iiok5Sd8mhe+OWhNoAS7R5Dtw/9K4Z3
	Fb3Oj/e8Xj0Vrn2CpIfBY6Dt5sTIW1YdLLkv5hozXLO9AeBsSoiDZ/7Nd0lorJnVTXaay2/Np4I
	8kjwpe1OdrLhydvXAcZnMrLudsv3TcziKm8cRLHbGc+Anlw/UGHotWt0YvSKXu6zI6g==
X-Gm-Gg: AZFdTZeBfddgj5JoRyntneKzY53V6wdJZWbgB80gRyVHpLIAjs/mCBvzP5wF97A6lOz
	6sb6Jtf4PMNVKf+H3zvdLHh75jYvblz+i+Lx6nk3FrCkzHs3HLVZ/vOV3K1EZliljirs6plE7PB
	3B8gCqotl7cp4PKmKB0TER5vPAH62ecF41mnXccIinCmRSLwgqog8ljidhGLpy5LTl2RgZIeGmi
	ZTjzRPNt1BsE1RdRgK0xUwScst1QBEr36J5zkPaiIgD0Tdtmtnt1PhRc787Awu5ZTIrdFOCalJt
	Qd4TJxtSQnPTze2MPR6ExCHoAJvC0JAke0/BEOVKk7RC0qec9bRXceGlkjfHqdDwZodZFFtUdUz
	v2G2j5/pgZEBHT/twkAy4Gp5ogIzN+SLSHIkxINtKakmwNk8f6965+OgQTZVeXYckztGRmzQWe5
	VTqoy7yvnIQd6vrXXeoJC2OIK01BQNy6/bveX3f7ExTzo=
X-Received: by 2002:a05:701a:cc4d:20b0:1b5:1a15:5d18 with SMTP id a92af1059eb24-1bad1f3e45dmr45450c88.14.1797429491017;
        Wed, 16 Dec 2026 05:58:11 -0800 (PST)
X-Received: by 2002:a05:701a:cc4d:20b0:1b5:1a15:5d18 with SMTP id a92af1059eb24-1bad1f3e45dmr45421c88.14.1797429490277;
        Wed, 16 Dec 2026 05:58:10 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78409a9f3sm10978103c88.2.2026.12.16.05.58.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:58:09 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>,
        Bard Liao <yung-chuan.liao@linux.intel.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH] soundwire: qcom: Stop accessing the controller while the audio DSP is down
Date: Wed, 16 Dec 2026 21:58:02 +0800
Message-ID: <20261216135802.243329-1-shengchao.guo@oss.qualcomm.com>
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
X-Proofpoint-GUID: xh11HPryGUSz4SJe_FSAwziGRKDBMfUt
X-Authority-Analysis: v=2.4 cv=Y+1tIReN c=1 sm=1 tr=0 ts=6b2298f4 cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=dvXjZY3JtQTGjwqSai0A:9 a=vr4QvYf-bLy2KjpDp97w:22
X-Proofpoint-ORIG-GUID: xh11HPryGUSz4SJe_FSAwziGRKDBMfUt
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1NSBTYWx0ZWRfX6rPU1eORMQsT
 YoEJFoRAXCIrEcSZ3VciLgeMINR+QVUd3iQ4jtT70kcx5G9CNNw5grrHaRfzTQDQozVb1idrMVB
 5cgtpsw9nXTt4hEhUhYHvzjl4q1GIAQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1NSBTYWx0ZWRfX8bKmnEGFspTd
 SS1Sgl+j8HSgAklul+DXQcAlfq+suifrn83O3/Wfp14wYXJO89H/syuzm8v2qdaKlb15kBuZINi
 1tV9xsYlDaLiTmfSCYilVI757qe0ue+yhO5igC7DtYpmyId+VWwdBP5/mRFKbiFuS8gGm8SL/HA
 3UdVkQeDa7THExhFns2YeO4EVWq84rX1bgbrKYHncnH/ZtA6KQuIj2HjnW6gSNzCRI4/sQCqwca
 IdFZ/APabkE0pkPJ1t19LniuicW/pVqLNJXeQx/NI6daZ7CqXfM4KESTfCeBNfeS0NU9ZmqH/Hh
 zf66XkmCa7H6QpSzuQUzegj4CkoFG7Er2dexJ3N/DHOqPmiyFSKDxg8cu7NHPXSD4WB+/ix7skM
 N+h7+AH2I8M/Rl/8ZNptP7xSltiuYPD7NGR69Q7evUi/Tbym/05RrE1eR0ROnTrhWt2KiKN7c0D
 MHBybRpJfm8il/ul+6Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 adultscore=0 priorityscore=1501 phishscore=0
 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160055

The SoundWire controllers in the LPASS can't be accessed while the
audio DSP is down. On the Lenovo Yoga Slim 7x, stopping the ADSP
through the remoteproc sysfs interface while audio is playing triggers
a hard reset of the machine about 10 seconds later, when the controller
runtime suspends and reads its command FIFO status. Stopping the ADSP
while audio is idle is fine, as nothing accesses the controllers then.

A controller that is active across the restart also never recovers its
link: it isn't resumed afterwards, so nothing resets it, and all its
transfers fail.

Register for the LPASS SSR notifications. Before the DSP shuts down,
while it is still running, stop accessing the controller and take a
runtime PM reference so that it doesn't suspend. If it is active, also
disable its interrupt and turn off hclk then. Once the DSP is up again,
suspend the controller without accessing it. Its next resume enables
hclk, which fails until the LPASS clock votes are restored, then marks
the peripherals unattached, since they lost sync with the bus or were
reset with it, and resets and enumerates the bus.

Also fail the resume when hclk can't be enabled, instead of accessing a
controller that has no clock.

The SSR notifier is provided by QCOM_RPROC_COMMON, so depend on it
when it is enabled.

Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 drivers/soundwire/Kconfig |   1 +
 drivers/soundwire/qcom.c  | 164 +++++++++++++++++++++++++++++++++++++-
 2 files changed, 162 insertions(+), 3 deletions(-)

diff --git a/drivers/soundwire/Kconfig b/drivers/soundwire/Kconfig
index 196a7daaabdb..96d6a393a7c0 100644
--- a/drivers/soundwire/Kconfig
+++ b/drivers/soundwire/Kconfig
@@ -51,6 +51,7 @@ config SOUNDWIRE_QCOM
 	tristate "Qualcomm SoundWire Master driver"
 	imply SLIMBUS
 	depends on SND_SOC
+	depends on QCOM_RPROC_COMMON || !QCOM_RPROC_COMMON
 	help
 	  SoundWire Qualcomm Master driver.
 	  If you have an Qualcomm platform which has a SoundWire Master then
diff --git a/drivers/soundwire/qcom.c b/drivers/soundwire/qcom.c
index c57e6bec30d9..e897c9cf7814 100644
--- a/drivers/soundwire/qcom.c
+++ b/drivers/soundwire/qcom.c
@@ -16,6 +16,7 @@
 #include <linux/reset.h>
 #include <linux/slab.h>
 #include <linux/pm_wakeirq.h>
+#include <linux/remoteproc/qcom_rproc.h>
 #include <linux/slimbus.h>
 #include <linux/soundwire/sdw.h>
 #include <linux/soundwire/sdw_registers.h>
@@ -253,6 +254,16 @@ struct qcom_swrm_ctrl {
 	u32 slave_status;
 	u32 wr_fifo_depth;
 	bool clock_stop_not_supported;
+	/* The audio DSP is down: an access to the controller resets the SoC */
+	bool dsp_down;
+	/* The audio DSP restarted: reset and enumerate the bus on resume */
+	bool dsp_restarted;
+	/* Runtime PM reference held while the audio DSP is down */
+	bool dsp_down_pm_ref;
+	/* hclk and the IRQ were released while active, before the DSP stopped */
+	bool hclk_released;
+	struct notifier_block ssr_nb;
+	void *ssr_cookie;
 	bool sleep_forced;
 	/* Per-Slave SCP_ADDRPAGE1/2 shadow; -1 = unknown. */
 	s16 page1_cache[SDW_MAX_DEVICES + 1];
@@ -451,9 +462,18 @@ static int qcom_swrm_ahb_reg_write(struct qcom_swrm_ctrl *ctrl,
 	return SDW_CMD_OK;
 }
 
+/*
+ * The controller sits in the LPASS, which is unclocked while the audio DSP is
+ * down. Accessing it then resets the SoC, so don't.
+ */
 static int qcom_swrm_cpu_reg_read(struct qcom_swrm_ctrl *ctrl, int reg,
 				  u32 *val)
 {
+	if (READ_ONCE(ctrl->dsp_down)) {
+		*val = 0;
+		return SDW_CMD_FAIL;
+	}
+
 	*val = readl(ctrl->mmio + reg);
 	return SDW_CMD_OK;
 }
@@ -461,6 +481,9 @@ static int qcom_swrm_cpu_reg_read(struct qcom_swrm_ctrl *ctrl, int reg,
 static int qcom_swrm_cpu_reg_write(struct qcom_swrm_ctrl *ctrl, int reg,
 				   int val)
 {
+	if (READ_ONCE(ctrl->dsp_down))
+		return SDW_CMD_FAIL;
+
 	writel(val, ctrl->mmio + reg);
 	return SDW_CMD_OK;
 }
@@ -1862,6 +1885,69 @@ static int qcom_swrm_multi_master_setup(struct qcom_swrm_ctrl *ctrl)
 	return ret;
 }
 
+/*
+ * The audio DSP owns the LPASS clocks, so the controller can't be accessed
+ * from when the DSP starts going down until the clock votes are restored
+ * after it is back, which is later than QCOM_SSR_AFTER_POWERUP. Keep the
+ * controller from suspending meanwhile, as suspending accesses it, and reset
+ * the bus on the next resume, whose clock enable only succeeds once the votes
+ * are back.
+ */
+static int qcom_swrm_ssr_notify(struct notifier_block *nb,
+				unsigned long action, void *data)
+{
+	struct qcom_swrm_ctrl *ctrl = container_of(nb, struct qcom_swrm_ctrl,
+						   ssr_nb);
+
+	switch (action) {
+	case QCOM_SSR_BEFORE_SHUTDOWN:
+		if (ctrl->dsp_down_pm_ref)
+			break;
+
+		/* No transfer in flight from here on */
+		mutex_lock(&ctrl->bus.msg_lock);
+		WRITE_ONCE(ctrl->dsp_restarted, true);
+		WRITE_ONCE(ctrl->dsp_down, true);
+		mutex_unlock(&ctrl->bus.msg_lock);
+
+		if (pm_runtime_get_if_active(ctrl->dev) > 0) {
+			/*
+			 * The DSP is still running, so hclk can still be
+			 * turned off. Do it now, so that resuming after the
+			 * restart can only enable it, and access the
+			 * controller, once the LPASS clocks are back.
+			 */
+			disable_irq(ctrl->irq);
+			clk_disable_unprepare(ctrl->hclk);
+			ctrl->hclk_released = true;
+		} else {
+			pm_runtime_get_noresume(ctrl->dev);
+		}
+		ctrl->dsp_down_pm_ref = true;
+		dev_dbg(ctrl->dev, "audio DSP going down, controller disabled%s\n",
+			ctrl->hclk_released ? " while active" : "");
+		break;
+	case QCOM_SSR_AFTER_POWERUP:
+		if (!ctrl->dsp_down_pm_ref)
+			break;
+
+		ctrl->dsp_down_pm_ref = false;
+		pm_runtime_mark_last_busy(ctrl->dev);
+		/*
+		 * Suspend now, without accessing the controller, so that the
+		 * next user resumes it and resets the bus. If a peripheral is
+		 * still active, suspend once it isn't.
+		 */
+		if (pm_runtime_put_sync_suspend(ctrl->dev) < 0)
+			pm_request_autosuspend(ctrl->dev);
+		break;
+	default:
+		break;
+	}
+
+	return NOTIFY_OK;
+}
+
 static int qcom_swrm_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
@@ -2051,6 +2137,18 @@ static int qcom_swrm_probe(struct platform_device *pdev)
 	pm_runtime_set_active(dev);
 	pm_runtime_enable(dev);
 
+	/* Only an MMIO controller is in the LPASS */
+	if (ctrl->mmio) {
+		ctrl->ssr_nb.notifier_call = qcom_swrm_ssr_notify;
+		ctrl->ssr_cookie = qcom_register_ssr_notifier("lpass",
+							      &ctrl->ssr_nb);
+		if (IS_ERR(ctrl->ssr_cookie)) {
+			dev_warn(dev, "failed to register for audio DSP restarts: %ld\n",
+				 PTR_ERR(ctrl->ssr_cookie));
+			ctrl->ssr_cookie = NULL;
+		}
+	}
+
 #ifdef CONFIG_DEBUG_FS
 	ctrl->debugfs = debugfs_create_dir("qualcomm-sdw", ctrl->bus.debugfs);
 	debugfs_create_file("qualcomm-registers", 0400, ctrl->debugfs, ctrl,
@@ -2082,6 +2180,9 @@ static void qcom_swrm_remove(struct platform_device *pdev)
 {
 	struct qcom_swrm_ctrl *ctrl = dev_get_drvdata(&pdev->dev);
 
+	if (ctrl->ssr_cookie)
+		qcom_unregister_ssr_notifier(ctrl->ssr_cookie, &ctrl->ssr_nb);
+
 	if (ctrl->mm_role == QCOM_SWRM_MM_DEPENDENT) {
 		pm_runtime_disable(&pdev->dev);
 		if (!pm_runtime_status_suspended(&pdev->dev))
@@ -2161,15 +2262,53 @@ static int swrm_runtime_resume(struct device *dev)
 	int ret;
 
 	/* no bus of its own; the primary restarts the link */
-	if (ctrl->mm_role == QCOM_SWRM_MM_DEPENDENT)
-		return clk_prepare_enable(ctrl->hclk);
+	if (ctrl->mm_role == QCOM_SWRM_MM_DEPENDENT) {
+		ret = clk_prepare_enable(ctrl->hclk);
+		if (!ret) {
+			WRITE_ONCE(ctrl->dsp_restarted, false);
+			WRITE_ONCE(ctrl->dsp_down, false);
+		}
+		return ret;
+	}
 
 	if (ctrl->wake_irq > 0)
 		qcom_swrm_mask_wake_irq(ctrl);
 
-	clk_prepare_enable(ctrl->hclk);
+	/*
+	 * hclk can't be enabled without the LPASS clock votes, e.g. while the
+	 * audio DSP is down, and the controller can't be accessed without it.
+	 */
+	ret = clk_prepare_enable(ctrl->hclk);
+	if (ret) {
+		dev_err_ratelimited(dev, "failed to enable hclk: %d\n", ret);
+		if (ctrl->wake_irq > 0)
+			qcom_swrm_unmask_wake_irq(ctrl);
+		return ret;
+	}
 	enable_irq(ctrl->irq);
 
+	if (READ_ONCE(ctrl->dsp_restarted)) {
+		WRITE_ONCE(ctrl->dsp_restarted, false);
+		WRITE_ONCE(ctrl->dsp_down, false);
+		dev_dbg(dev, "audio DSP restarted, resetting the bus\n");
+
+		/* The peripherals lost sync with the bus, or were reset with it */
+		sdw_clear_slave_status(&ctrl->bus,
+				       SDW_UNATTACH_REQUEST_MASTER_RESET);
+		reset_control_reset(ctrl->audio_cgcr);
+		swrm_restart_link(ctrl);
+
+		/* swrm_restart_link() only enumerates without clock stop */
+		if (!ctrl->clock_stop_not_supported) {
+			wait_for_completion_timeout(&ctrl->enumeration,
+						    msecs_to_jiffies(TIMEOUT_MS));
+			qcom_swrm_get_device_status(ctrl);
+			sdw_handle_slave_status(&ctrl->bus, ctrl->status);
+		}
+
+		return 0;
+	}
+
 	if (ctrl->clock_stop_not_supported) {
 		swrm_restart_link(ctrl);
 	} else {
@@ -2265,6 +2404,25 @@ static int swrm_runtime_suspend(struct device *dev)
 		return 0;
 	}
 
+	/*
+	 * After an audio DSP restart, the bus can't stop its clock and is
+	 * reset on resume anyway. Failing the suspend would leave the
+	 * controller active for good.
+	 */
+	if (READ_ONCE(ctrl->dsp_restarted)) {
+		if (ctrl->hclk_released) {
+			/* Released before the DSP stopped */
+			ctrl->hclk_released = false;
+		} else {
+			disable_irq(ctrl->irq);
+			clk_disable_unprepare(ctrl->hclk);
+		}
+		if (ctrl->wake_irq > 0)
+			qcom_swrm_unmask_wake_irq(ctrl);
+		dev_dbg(dev, "suspended after audio DSP restart\n");
+		return 0;
+	}
+
 	swrm_wait_for_wr_fifo_done(ctrl);
 	if (!ctrl->clock_stop_not_supported) {
 		/* Mask bus clash interrupt */
-- 
2.47.3

