Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797148537;
	b=SOi/9Ox/wGC8kOsZRLm3HEDAPEf8fcjAzkNOsrBST/2xA8e5xn+pnphK+/1WFPfO1swF
	 cQ8I42KxsRKpbxpQVxXim7xe2LgbuJ4XS6NCK+HaxwbugXhkU1MtAhkDkenMj1Pu34K+J
	 jyyZ0wWOR6B1E3iHHNzUNNIYdBNYUw8dtNQRt6O2wxbFudxixrhP1QX6NhjjHWpHhMp4Z
	 wznZb3o7q8gCYFq8281W9NfxNG9aR0mZrXk01I+gIjAMZpTXbb4sBY02H0sf9jhZydENK
	 2hzWkTfa1BDc5VxUgNLmYMFA5P3Fb6NzQ0IunXFLEH6iTiFcpvRBLWTbUHvTY4tFu3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797148537;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=tKFs8zgWdEt6Kck7tubuNU7I+5vxvywehQ+tEy08gyk=;
	b=dRMT+3dEaAqzZlLoG6cSpbdObT3B/fCwECh28sWXqJckX8XdiTSg7TUPl11nQaPcwUd0
	 oGFDx2F/Gz09e8AoPEeSFnvNKoP5HDlwyRbhQMahrM5OBRzqvhhPAFdeNt/+jkhmqPOCw
	 KltAY6HHxw7WX3izLLM9/sls+f1zXlesRQ1elSW1lU08bqIi+2k1Ntz6JX2vRfAgg9c1K
	 XJe+qtDmw6eQbEEjYbMJizWDhk5BMI8/l32bkKpch+LPQnZjaR99cnvAXTCUnSKygGgLC
	 p36ne2DmEGlpD8GdKrExFqTnlBG1QCAuf8gg8aUgfibtQgqVZqGBD8xFa27y6brXnlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BtAByIa5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QqV2H+1h;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CA1E606A681
	for <linux-sound@vger.kernel.org>; Sun, 13 Dec 2026 07:55:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CA1E606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BtAByIa5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QqV2H+1h
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIaoB0867984
	for <linux-sound@vger.kernel.org>; Sun, 13 Dec 2026 07:55:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	tKFs8zgWdEt6Kck7tubuNU7I+5vxvywehQ+tEy08gyk=; b=BtAByIa5Xb5TlLpn
	mUANUwUhOeyaEXM6HYA8Uhv7a4OCtVQIeosU5Er93R40ZX5HzfBeqQQXg86eSSpE
	lftCdHSLzhbTeTKCkAYZbNEFvLshYBIRbx9Ae1EkuWs+Jt6TlBNU2/zC+HEKQSJK
	TjJGmWAG5CIhvhz6kAssq3cqk6ttKlBj8V2EztTY5Z+TpkjJnPusD+vzdKtmZEoN
	Odf/88hzIU2tX4SDrofKEKOq4jvPjwgP52p9O1NqrTNCU02X2DZwI/gwqiMrECKm
	uyl2LrX/pxDqyqRYHBsABYTnrPBOsQjgsIFKxwx74tf6jgpQOAE/8Rbu7EzvXiq8
	O3TAaQ==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgykva8ck-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Sun, 13 Dec 2026 07:55:36 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-389f9109379so3638699eec.0
        for <linux-sound@vger.kernel.org>; Sat, 12 Dec 2026 23:55:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797148536; x=1797753336; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tKFs8zgWdEt6Kck7tubuNU7I+5vxvywehQ+tEy08gyk=;
        b=QqV2H+1hB6tExz6tn82Vguly4RQWkK5JdjzB9lNTcZ9EakKdZxtkJBvcfQYpuvc7Pw
         x3156JWGtFXHmhdRuAbH/EgPutvvizmsghGsXXXlQdMAldGMqSatvydm3el314If2aAB
         5df4C/oo+otEX2bW7GWStFs9LMvUqnkV9P54D2LPBlXHdxdpvlTUCAwVihd7Twmhlyw8
         kOtYHtTTfDRqpVkLVFOWDTngSPur5KFLPP/mePAdLeyT1+qs4D55fxqEMI7oVSXdfQHl
         Rck8aJZ49lzKoPLozEHcMsC2GpsQlTCH3oVwaF6ssWKCO4PnUbZ3CUrqZtZ9klK+n9U0
         +jyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797148536; x=1797753336;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tKFs8zgWdEt6Kck7tubuNU7I+5vxvywehQ+tEy08gyk=;
        b=QOmFVB0F4/hcmysxLxRx0ogoVCRv3k4eaPCo9w3Bwg+uuHMmpGxSK0zSusrY0UMsxY
         gVZ5XGcrqlcyunvgL0UX10Vh9FOcDBl4kuZ7CZ/CSWTEP+YtquDKviNjYXvXj7w6W2bB
         nsbGs1hIfjKniVqbqZA7NzGOGDxC7P9ifCsH8HaIq4SyNAnuTE2HCzzeRjZmNKNG297j
         g+CmizWMdGjO7VOH2/9qsruWemmjl/2U2+Rz4forHzt+pXRuyTnm1dZBOwOyAY3N1Alf
         pIYMYifxLXNB6HlFHG2Ik/VTBTAEB+IdjYkrJFYufPxdpUzqwoe3nNmgHKeBebLEPN9G
         I9jA==
X-Gm-Message-State: AB4q+uGF0KrQVTtD7I+vngRTs5OBAFgcyxi3WRxkmtM5rv5MCcQg+6QF
	Pp4Ux7KCszD3V1dZsPi83FnzESb0onsqX1l/f647P6w+ZOAk5G/FUPkBkkyq4SuWel1qPYswLkx
	lu1lqj5D00QX7F9bNrHoVY2jSd25rbO+fvxFd2kZ/gmGk92bqYQaxqkzkwQYm+Rko9T4EzLCF9A
	==
X-Gm-Gg: AZFdTZdF/eRv3KSSZ2o0zY06ey6kF3Dd1GnYrwDbsA+xd2VNbzX7J+/Smjsy02YUChk
	ZNbKCRgO220ggYY2NFu/MZE0XMLPSQoDLVipWPq3cAExQY8Xsq9/2URFPS/rYmSM4+mvk0Jdsia
	mYxAq/xYSiXaWHfku2NSc/aIwZOJIlw4DOdv8lD6FpN/IZ52z46rdDdfrs0i1NNDQaZZKm+OCMA
	TC8mQAiFPZHEbL38T9TYzIgirP48NJSRgyAknfdehi0GpHJz8vYenGgjeVYeBepDKUR4679fNrT
	YpMUuvoKn491KKzIYyJR1Ctg61qJHJWEuOxkaj8sn28JNykVXzI8rECIV9BRmH9nvFgpoIYCGEx
	UScXJ9lf2y4dTsXQBcMcv/vK6jnQGazmdI63De8Vz9ll/5G2FHGKtn5qtVDqdx5T7EKRp/iKZah
	mQZJo=
X-Received: by 2002:a05:7300:b599:b0:36a:1709:458 with SMTP id 5a478bee46e88-389fc959849mr3364962eec.27.1797148535661;
        Sat, 12 Dec 2026 23:55:35 -0800 (PST)
X-Received: by 2002:a05:7300:b599:b0:36a:1709:458 with SMTP id 5a478bee46e88-389fc959849mr3364940eec.27.1797148535103;
        Sat, 12 Dec 2026 23:55:35 -0800 (PST)
Received: from hyd-e160-a52-3.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76d7677sm28588755eec.18.2026.12.12.23.55.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 23:55:34 -0800 (PST)
From: Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>
Date: Sun, 13 Dec 2026 13:25:11 +0530
Subject: [PATCH v4 4/4] soundwire: qcom: force runtime suspend across
 system sleep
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
Message-Id: <20261213-qcom-swr-system-sleep-v4-4-1f94cd0d842d@oss.qualcomm.com>
References: <20261213-qcom-swr-system-sleep-v4-0-1f94cd0d842d@oss.qualcomm.com>
In-Reply-To: <20261213-qcom-swr-system-sleep-v4-0-1f94cd0d842d@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Bard Liao <yung-chuan.liao@linux.intel.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797148517; l=5723;
 i=gopi.kanala@oss.qualcomm.com; s=default; h=from:subject:message-id;
 bh=MDgIE8h8OOO/Kptd3CWuridqXZ3ULPfBou91IWoMBWw=;
 b=wBp0k7G4RCN5d0NlpPnDM/qDJViLrMq2tivwgmWPfDXYCt83PF5v4+7TKCW2Dqz/+Ad8isXCS
 Jbb9hcWpy1uBbYm0Yj16hdwM6kghGDueMuMAg4w5S/QEsLJmGBJPnn1
X-Developer-Key: i=gopi.kanala@oss.qualcomm.com; a=ed25519;
 pk=4bCmbkbT6dfZt13k29qAL6yx8zUQ6p+yOdkRBH8lzXQ=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDAzMSBTYWx0ZWRfX4lhige8Lt2db
 jf2Exg/CSn+RFeb7pFQlAN6wBcZ2qe6xHCGjBKz1bv/xkuycKd21jg3nb+SQFH/yxpMvLWLUvH3
 nLPa7J8JO29+u2WhCzsPl0j1dONF2vo=
X-Authority-Analysis: v=2.4 cv=c/8+0h9l c=1 sm=1 tr=0 ts=6b1e4f78 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=fZDzszzotjctcj5NwxsA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-ORIG-GUID: ibt4J0MXi_wlqY6GMJnL_jfmVm56BqiK
X-Proofpoint-GUID: ibt4J0MXi_wlqY6GMJnL_jfmVm56BqiK
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDAzMSBTYWx0ZWRfXzFRoq19RsbRB
 o65ztLCzM9+Z86xxwoYeSNTOtP6a11lRNLpF4YK/AzrJXaIX6qEXGo70h9yw5jRAQlxlJx2LkgK
 MZsAb90TAUn8sj5vSpT/csEm7a+eEJhd69yYekAcfy5SbCNzhD1bvMUQNzic9C37yjhhryEjgH/
 VUpmZbQc80MG851iO/DSKED1aIHywLwiH4V6tJGMIDt5MEzRTJxaAWgnZGmtsg0Lx7ufrOykulN
 gBfAEnEV5d68MsE1XRfarR4Fl9y9n9kvaxBEJTBckRVQvzLO/GCRMWEeem6FUJ1gpD+ayAm4rAp
 t+G2iLDrvVrN8n9u56o/8dcjyZP0Y7gui+Yse0aEKvqlvvHxaULGeRviHbl/hq94NPLVFa1+Fg6
 uKBfYk+++8+4EJxUFFW/+YVVd+VqWcq6HQp7LW+NpzsEJDfcOIG2KKt6eYRkVQGUkDte8Qp02w/
 GCHjnacW787FWyIKAog==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 lowpriorityscore=0 bulkscore=0 spamscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612130031

The controller only implements runtime PM callbacks and relies on
runtime suspend to stop the bus clock, gate hclk and arm the wake IRQ.
That is not enough across system suspend: from the prepare phase until
the complete phase the PM core holds a runtime PM usage count on every
device, so a controller that is runtime active at that point stays
active until the system resumes. This happens when suspend is entered
within the 3 second autosuspend delay after bus activity, or when a
peripheral driver resumes its device from its own system suspend
callback, as the SDCA class function driver does to quiesce its
interrupts.

The bus clock then keeps running and hclk stays enabled for the whole
suspend. On Qualcomm platforms the LPASS clock votes behind it are held
as well, which keeps CX and DDR from collapsing in s2idle.

Add system sleep callbacks that force the controller into runtime
suspend and undo it on resume. Only do this when it is safe to run the
runtime suspend path with the peripherals still attached:

 - The bus supports clock stop. Without it, runtime resume resets the
   bus and only re-initializes the peripherals it saw detach, which
   peripherals that were never runtime suspended have not done.

 - No stream is set up on the bus. A set up stream stays prepared and
   enabled across system sleep, and nothing programs its ports again
   on resume. Forcing the suspend during playback left the speakers
   silent after resume on Glymur CRD.

A multi-master dependent has no bus of its own, as probe returns before
sdw_bus_master_add(), so these checks cannot be made for it. Its primary
keeps it runtime active through a device link and is suspended before
it, so only force the dependent into runtime suspend if its primary was
forced. System resume handles the dependent before its primary as well.

pm_runtime_force_resume() calls the runtime resume callback directly,
without resuming the suppliers through their device links. If the
dependent failed to resume, its hclk is still off when the primary
resumes, so do not program the dependent's MM_SYNC registers then.

Also force a controller that is already runtime suspended, which only
disables its runtime PM. Otherwise a wake before suspend_late could
resume it and leave it runtime active across sleep, and the dependent
of a runtime suspended primary would not be forced. A wake after that
only masks the wake IRQ, which swrm_resume() unmasks.

If nothing on the bus was active when system suspend started,
pm_runtime_force_resume() leaves the controller runtime suspended, the
same as a controller that was runtime suspended before sleep, and
swrm_resume() unmasks its wake IRQ in the same way.

Signed-off-by: Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>
---
 drivers/soundwire/qcom.c | 53 ++++++++++++++++++++++++++++++++++++++++++++----
 1 file changed, 49 insertions(+), 4 deletions(-)

diff --git a/drivers/soundwire/qcom.c b/drivers/soundwire/qcom.c
index 7ca2613a65f6..5b2f4295fe2f 100644
--- a/drivers/soundwire/qcom.c
+++ b/drivers/soundwire/qcom.c
@@ -253,6 +253,7 @@ struct qcom_swrm_ctrl {
 	u32 slave_status;
 	u32 wr_fifo_depth;
 	bool clock_stop_not_supported;
+	bool sleep_forced;
 	/* Per-Slave SCP_ADDRPAGE1/2 shadow; -1 = unknown. */
 	s16 page1_cache[SDW_MAX_DEVICES + 1];
 	s16 page2_cache[SDW_MAX_DEVICES + 1];
@@ -2132,9 +2133,17 @@ static int swrm_runtime_resume(struct device *dev)
 		reset_control_reset(ctrl->audio_cgcr);
 
 		qcom_swrm_program_mm_sync(ctrl);
-		/* dependent was resumed first via the device link */
-		if (ctrl->mm_role == QCOM_SWRM_MM_PRIMARY && ctrl->peer_ctrl)
-			qcom_swrm_program_mm_sync(ctrl->peer_ctrl);
+		/*
+		 * The dependent is resumed first, through the device link or
+		 * by system resume. Its hclk is still off if that failed.
+		 */
+		if (ctrl->mm_role == QCOM_SWRM_MM_PRIMARY && ctrl->peer_ctrl) {
+			if (pm_runtime_status_suspended(ctrl->peer_ctrl->dev))
+				dev_err(ctrl->dev,
+					"multi-master peer not resumed, MM_SYNC skipped\n");
+			else
+				qcom_swrm_program_mm_sync(ctrl->peer_ctrl);
+		}
 
 		if (ctrl->version == SWRM_VERSION_1_7_0) {
 			ctrl->reg_write(ctrl, SWRM_LINK_MANAGER_EE, ctrl->ee);
@@ -2219,9 +2228,45 @@ static int swrm_runtime_suspend(struct device *dev)
 	return 0;
 }
 
+static int swrm_suspend(struct device *dev)
+{
+	struct qcom_swrm_ctrl *ctrl = dev_get_drvdata(dev);
+	bool stream_set_up;
+	int ret;
+
+	if (ctrl->mm_role == QCOM_SWRM_MM_DEPENDENT) {
+		/* no bus of its own; the primary is suspended first */
+		if (!ctrl->peer_ctrl || !ctrl->peer_ctrl->sleep_forced)
+			return 0;
+	} else {
+		scoped_guard(mutex, &ctrl->bus.bus_lock)
+			stream_set_up = !list_empty(&ctrl->bus.m_rt_list);
+
+		if (ctrl->clock_stop_not_supported || stream_set_up)
+			return 0;
+	}
+
+	/* even if runtime suspended, to disable runtime PM from here on */
+	ret = pm_runtime_force_suspend(dev);
+	if (ret)
+		return ret;
+
+	ctrl->sleep_forced = true;
+
+	return 0;
+}
+
 static int swrm_resume(struct device *dev)
 {
 	struct qcom_swrm_ctrl *ctrl = dev_get_drvdata(dev);
+	int ret;
+
+	if (ctrl->sleep_forced) {
+		ctrl->sleep_forced = false;
+		ret = pm_runtime_force_resume(dev);
+		if (ret)
+			return ret;
+	}
 
 	if (ctrl->wake_irq > 0) {
 		synchronize_irq(ctrl->wake_irq);
@@ -2236,7 +2281,7 @@ static int swrm_resume(struct device *dev)
 }
 
 static const struct dev_pm_ops swrm_dev_pm_ops = {
-	SYSTEM_SLEEP_PM_OPS(NULL, swrm_resume)
+	SYSTEM_SLEEP_PM_OPS(swrm_suspend, swrm_resume)
 	RUNTIME_PM_OPS(swrm_runtime_suspend, swrm_runtime_resume, NULL)
 };
 

-- 
2.43.0

