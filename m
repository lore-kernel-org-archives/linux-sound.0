Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797247645;
	b=UGASJyY3HBUR1FqzeYm5vJnI8ytrJNozmD4nilYFfJk4mQ9x9bnwoE9AkID3zCtB8Jpn
	 k4Psvm5ZEmHipjAyJ6R9FViuiBgiUfmqqM7sRHSZ/iWGxPyB7zQrxDvGAzIrH/UUY64cH
	 qSKvvcNQuQWwFeH1fcgc4X9RmMX5lc9EIOtjzXqYJFfDgsQJNgN9m1l7ADe5hs8r3Rslz
	 aOtrn0NBhrxNsDdqamT5jwiBhtT9dHPRHeBvHrLMaqw4WgVnnGxMQWKQfGW4OgX+SfE32
	 Hwah0trZerT00Ps4EdJzXXN3yR8Yv5Uid2bkgNTDp5Z7DfTMyGN2xLB1lUkk68uqSVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797247645;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=4AfqUT5Fnhh/yf74zti7F0yiLYfmWlJqiD1yhuLrBUY=;
	b=Rzl7qR9wlKhz6DlX46zN45OTHFn1PWSsuTN9mPPGm8Z9I4s6YLkZrqUAVMWuMf/i2ZCX
	 wSTRRFu248moevytobs1YuE4TMOj4aJ6wXC9lT2zedJjXqCYiNyW9Lcq8Fr6605Bi51vN
	 dY4an3RL6+xd4E1cBFg+6ct0gK6cQR8qUeALdPUd4EaypoTEHontSEL33YxMxbhFzlGkJ
	 E79pFJwdmfokG0isJL6joaS3JNl+3ah4YLqf+Ns1H3wYZQNNdo5VNujFDMuWqBWuvDo2o
	 TCfxPC1wOAoh3UPUTzPmZw0geZeMqXfPtzsD91G0vqCA0sRtlU+B00MbYUhq7iScHeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Uae92kjZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KRdKuy4l;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70307606A330
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 11:27:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70307606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Uae92kjZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KRdKuy4l
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHI3F1197320
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 11:27:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=4AfqUT5Fnhh/yf74zti7F0
	yiLYfmWlJqiD1yhuLrBUY=; b=Uae92kjZLLsDPzDT1/Us7bRr9sn48T5PCLIaDv
	oVgeMC1936EQ9GUDe+Vis4MMhZcEUMrqHUN6EV3Z8DPJSlcKBQwC9CkE0zs4O9SV
	nSvyZAGLc2l2KVVIsztHFQTJPfAncGqLzQcPoswyP16CjkCgGl8tFU9BS/O2wAxN
	1r0s7Sf3C5M/IAfN1RCsh1I8LzNMMVFODChqctSll3mEUhcTliFV/XraKy1cPYCm
	vpPD9x2y90j892VcQAGxOrPWsYnBChiaYKY6ayj4YBWuPConh0FUib4x+eOXd2nd
	KvDq3tSfuC6Skeyv9NuM6JlyXNuIPxg2wvY92Z3ToeeadSmw==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf9f82gd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 11:27:20 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e0f756c8d0so1901866b3a.0
        for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 03:27:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797247639; x=1797852439; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=4AfqUT5Fnhh/yf74zti7F0yiLYfmWlJqiD1yhuLrBUY=;
        b=KRdKuy4lNsoI8dqQOwoPISZefsBWgOnUC/cWFB8YRyqPvT1EeLaHhRckchevb8k8b3
         QFQ7GV5n7wcDTEC63Pgmnr8Fgn8rywVl/mzq0+dSCvZqTuaVuL2sVAutas3gZpMb9JoJ
         WQSfimLszFSJtCjD/6sCMKjjYjs1/nwtHoQQo3jTPoddsnB6eUBlej353PLzAIgkotZ0
         X78pcSJ6+NKAmf2Qz3eSVGIYc3TUMl19fhB98V+9eP1iTlNvMlHrAzjTE7J9d8NkB8nc
         vnkPzdiF33RfkssXe1urfFgYhNMhGlUnUfgor+c3hbSYDGALC7wmGiUpvl9CuLlttHdR
         CIeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797247639; x=1797852439;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=4AfqUT5Fnhh/yf74zti7F0yiLYfmWlJqiD1yhuLrBUY=;
        b=QchVz80vT6xpsQc0Vem8n0oHHv5dpU+bE7LDoVhPas1WQ73doEUeXTzmvkH373JoD/
         MK2wm60ZYfN+lkxkgULofmKKcNJ/kGZZh0pDlbktJy45mBsQws+aA8+DYBYIfEcxturO
         /8yHYpHlwjip4rcNZN22pgYNOUuRC9+FNyU3WrLBsVrI2ZbHa0zEUTwBQIdc3VDYCXyP
         ckD0khPPuM9/nfrrJL8S6RjbwMP2nQA6nsv/V7w9CTJPgH2mmqXWP1TT/tvkmNGo7R0Q
         IbOCLWBz374H0B9B8aCGYQlR+KAgi7x2TkyXD06fKITnLiCG1DVzR6EJfrRHf0lzgE9V
         KfBg==
X-Forwarded-Encrypted: i=1; AL+hErFlrP239yOg0tlMMT2dvPw4hKqLsLbIs1EqizZ8ke/ox0Ac4Pbc8hhFDloU/obTumwCG7sATg+Y/lnZ2A==@vger.kernel.org
X-Gm-Message-State: AB4q+uHV3Q6DsuFUKAA8ES8J1yju8dffw+z/J42swdby1DmfC/2VZX+y
	uV0L4pvEqWP5Fy+wI5ALP8aRakEVPWbq9xDtOPsTUCVolmVBgXMNv+TiINn/jjApVjVEkd/+uMK
	uWVsxV+jiB0kEQfZIhGnuW4KrsF8hddHyLFhz2SQHcpDsjy4AbhQinVQi+pWeqSYBXw==
X-Gm-Gg: AZFdTZd7fMfX9Txar/0UIh5XpWBAsmoSdpU1glmvi8qjODbAlBVMVt6THVBGPhr9WdB
	Z0MEclu3ktNHnKF7IjVoAazcPFBulXxVWnFXf/bHSuzYwrz/DeXZxqAOUAMHKRvEPRcQzQ2oaKt
	5/zT5h3uBxBt8xNYYC6hIHlNUBCDYkIy5Yw3qh2Nru419DJUYG0VgRsp6r+r72yQO9gq7edjEhB
	X1TPT/+LLklP1c0JJlzfWjeYB1CUXkUf48Co8uOQwzshRdzx+hEYuiZw/tK/1G6jzUMLHduoC8U
	4eBj1pD270p4ToVxr7Ksx/lXHbJx51gx5ZGv+ILrrChwiITGrTcofPhIGeiyd0V0Pj1RJy/B14Z
	Zpk/lE1yyBi2oo7PMp/66klYUDS5hC/NZYHEGlaHB0lO2/DBuqSOJunpA7rN6HQer4kLngaZ35/
	jChPaP5qodMG+Y
X-Received: by 2002:a05:6a00:188b:b0:8e0:caa1:f44c with SMTP id d2e1a72fcca58-8e93f1db6f7mr4108546b3a.0.1797247639163;
        Mon, 14 Dec 2026 03:27:19 -0800 (PST)
X-Received: by 2002:a05:6a00:188b:b0:8e0:caa1:f44c with SMTP id d2e1a72fcca58-8e93f1db6f7mr4108517b3a.0.1797247638583;
        Mon, 14 Dec 2026 03:27:18 -0800 (PST)
Received: from hu-nandam-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea3f8149e0sm2916834b3a.0.2026.12.14.03.27.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:27:18 -0800 (PST)
From: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 16:57:00 +0530
Subject: [PATCH v2] soundwire: qcom: dispose IRQ mappings on controller
 unbind
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-b4-sdw-qcom-irqmap-v2-1-e536d60c78db@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAIPSH2sC/x3Myw5AMBBA0V9pZm2SKurxK2KBDmZBXwkS8e8ay
 7O494FIgSlCJx4IdHJkeySoTMC8jcdKyCYZlFQ6V3mBU4nRXOhnuyMHv48Oi8a0umq0XGoJKXS
 BFr7/aT+87weGv96UZAAAAA==
X-Change-ID: 20261213-b4-sdw-qcom-irqmap-38d965860f70
To: Srinivas Kandagatla <srini@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Bard Liao <yung-chuan.liao@linux.intel.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
Cc: linux-arm-msm@vger.kernel.org, linux-sound@vger.kernel.org,
        Ravi Hothi <ravi.hothi@oss.qualcomm.com>,
        Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
X-Mailer: b4 0.15.0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0NSBTYWx0ZWRfX+zMygCf+yJzN
 dCJk1X+y58NfDeO6JFzLhtfr0B3SlOKULTuorhkuefqcpaIJ1Wg1AcBJssmlRxKleQyNykybzOP
 wtXWbXKS0YV4l7MXdO//V5yONdCEDmbQGMklku+SgNXd2zKplZtsW5npVlum7+mPqbHu0OxotCq
 LhtUZzMG622d1YwVD8SB3qqDwg19cfhI0BofZ3rjHWiOEtyALG4pOjhn1CABrtFZsekHSK/92EN
 mnCJQtUD9nb8yZNhKX/lzHg5dbV6xhBGMzzx0IfxQa86fStHiou4hnTGxHgqxAwl3xIDfwfo+Wg
 pn5y1TkvIfJifCcar9rLzlgJYArjUHfAt4agmHlZugt4vpcGIBkng7dcJx4C/QBWO0Om7wVGC/2
 xmBJ055K3OCVuzplO+TJrLLe5dBybus+7muetXba4HtdjUn1Fs6HRzCeurug0ks72dXifauOXTP
 OjnX3qh13tJ2JtJdcfg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0NSBTYWx0ZWRfXyzdB2VflI146
 uEnNSUd9yFWNXCa5XYIuwCY+UFEOpqNr6hvqfOUJLQhUDZOvUDlLxYWFz2ZiqTj+m/CMXW1ZsBc
 YBkItLE1iNL6XAxn3zA69uWkbFvxMcE=
X-Proofpoint-ORIG-GUID: gSho4z6oRK0-ZmFblTVSkXYheKCLbcT7
X-Authority-Analysis: v=2.4 cv=Ds7Da2/+ c=1 sm=1 tr=0 ts=6b1fd298 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=I6HCaOIcj0fMFP5vUBYA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-GUID: gSho4z6oRK0-ZmFblTVSkXYheKCLbcT7
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 lowpriorityscore=0 impostorscore=0
 suspectscore=0 bulkscore=0 phishscore=0 adultscore=0 malwarescore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140045

of_irq_get() creates an irqdomain mapping that persists until it is
explicitly disposed; devm_request_threaded_irq() only manages the
interrupt handler, not that mapping.

During an ADSP restart, repeated controller remove/probe cycles leave
mappings from earlier controller instances behind, on both the
primary and wake IRQs.

Add a devm_add_action_or_reset() disposal action right after each
successful of_irq_get(), so a later probe failure or a normal
remove() disposes the mapping exactly once. This mirrors how the
SoundWire IRQ helper already releases a peripheral's mapping in
sdw_irq_dispose_mapping().

Also reject a 0 return from the primary of_irq_get(): of_irq_get()
returns irq_create_of_mapping(), which yields 0 when no mapping could
be created, and the code was treating that as a valid IRQ.

Fixes: 02efb49aa805 ("soundwire: qcom: add support for SoundWire controller")
Fixes: 04d46a7b3837 ("soundwire: qcom: add in-band wake up interrupt support")
Co-developed-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
---
v1 carried four patches. Three of them are dropped here, so this is a
single patch.

Changes in v2:
- Drop 1/4 ("don't touch registers when the iface clock is not live"),
  because the same fix is already on the list three times over, from
  Daniel Carter (v6, carrying Srinivas Kandagatla's Reviewed-by), Lee
  Jones and Jiawen Liu. The liveness predicate used in v1 was also not
  a sound one, since clk_get_parent() keeps returning the parent after
  clk_unregister() has swapped the clock over to clk_nodrv_ops, so it
  does not detect a departed provider.
- Drop 2/4 ("disable runtime PM on controller unbind"). The missing
  pm_runtime_disable() in qcom_swrm_remove() is a real and still
  unfixed bug, but three independent fixes for it were posted before
  v1, the earliest on 30 October, by Lee Jones, Jiawen Liu and Birk
  Skyum. Lee Jones' version is also the better one, because it holds a
  runtime PM reference across the bus teardown, which closes the
  asynchronous-suspend race without opening the window v1 opened,
  where the driver's debugfs register dump can still issue MMIO
  because pm_runtime_get_sync() now returns -EACCES and that is
  treated as success.
- Drop 4/4 ("reconcile a retained peripheral after controller
  re-probe"), because review found two real defects in it.
  swrm_reconcile_slaves() overwrites ctrl->slave_status, which makes
  the status interrupt handler's change detection skip a peripheral
  that attached while reconciliation was running, and it does not
  maintain ctrl->clock_stop_not_supported, which both runtime PM
  callbacks consume. It also programs a device number without checking
  whether another peripheral still holds it. Correcting those means
  changing code that the normal enumeration path shares, and the
  platform that exercised this patch, where the controller is unbound
  and re-probed across an audio DSP restart, is no longer available to
  me, so a reworked version cannot be tested. It will be sent
  separately once it can be.
- Add the two Fixes trailers for the remaining patch.
- Link to v1: https://lore.kernel.org/r/20261203-ak-gt-soundwire-qcom-mmrole-rework-v1-0-046ce68c8b0e@oss.qualcomm.com
---
 drivers/soundwire/qcom.c | 20 ++++++++++++++++++--
 1 file changed, 18 insertions(+), 2 deletions(-)

diff --git a/drivers/soundwire/qcom.c b/drivers/soundwire/qcom.c
index ad28a0fa345d..c13914703ba8 100644
--- a/drivers/soundwire/qcom.c
+++ b/drivers/soundwire/qcom.c
@@ -1825,6 +1825,12 @@ static int qcom_swrm_multi_master_setup(struct qcom_swrm_ctrl *ctrl)
 	return ret;
 }
 
+/* devm_request_threaded_irq() frees the handler, not this mapping. */
+static void qcom_swrm_dispose_irq_mapping(void *data)
+{
+	irq_dispose_mapping((unsigned long)data);
+}
+
 static int qcom_swrm_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
@@ -1879,11 +1885,16 @@ static int qcom_swrm_probe(struct platform_device *pdev)
 	}
 
 	ctrl->irq = of_irq_get(dev->of_node, 0);
-	if (ctrl->irq < 0) {
-		ret = ctrl->irq;
+	if (ctrl->irq <= 0) {
+		ret = ctrl->irq ? : -EINVAL;
 		goto err_init;
 	}
 
+	ret = devm_add_action_or_reset(dev, qcom_swrm_dispose_irq_mapping,
+				       (void *)(unsigned long)ctrl->irq);
+	if (ret)
+		goto err_init;
+
 	ctrl->hclk = devm_clk_get(dev, "iface");
 	if (IS_ERR(ctrl->hclk)) {
 		ret = dev_err_probe(dev, PTR_ERR(ctrl->hclk), "unable to get iface clock\n");
@@ -1950,6 +1961,11 @@ static int qcom_swrm_probe(struct platform_device *pdev)
 
 	ctrl->wake_irq = of_irq_get(dev->of_node, 1);
 	if (ctrl->wake_irq > 0) {
+		ret = devm_add_action_or_reset(dev, qcom_swrm_dispose_irq_mapping,
+					       (void *)(unsigned long)ctrl->wake_irq);
+		if (ret)
+			goto err_clk;
+
 		ret = devm_request_threaded_irq(dev, ctrl->wake_irq, NULL,
 						qcom_swrm_wake_irq_handler,
 						IRQF_TRIGGER_HIGH | IRQF_ONESHOT,

---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261213-b4-sdw-qcom-irqmap-38d965860f70

Best regards,
--  
Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>

