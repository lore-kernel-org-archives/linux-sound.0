Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797247959;
	b=RO8rjMK2UrG1qu684aoFqaV2PiSzQyA4dJggo2Lc11D7Z7tk8ABxWGnZXck/5tOiz3Sa
	 0eCEvdWo2oREAXVKHggUtjkr4A/BV7q4r+/ahDzQvVb5DmR0wvu2OJTk3RSudamRtVWpw
	 hXj0nWzqiBSBf5uzI2TZifh9ZQ79kQJA64dA2VNFwk3NWh0Vh/bPQtoZO4DsUkEnTghZ6
	 4AZ+81Sio2GiPbCaPDTBeZDA5/p8RpgchBxsB3PQ3yW34Eb3GkoLApZPbJXzt/oN/BwW+
	 snljWMCWybOfyFRmtsZXEBWFHdpAvrNDQAHW6uR7aW5ahdQarEzvc8gkk/r89XHVKYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797247959;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=iESFkWLgb5J0JHZYanraFaDhkcNW8UUzkpp388z71kk=;
	b=wzJLwC+DPalRdItWSvSwXq669Tnml8rFEeGplqCRp7X+mnMz7aEV37p7rt6l8EbAUp7Q
	 f+iXfg0iHSk3Xzk2jJxN7KubZDaYepZOP8YXfQDo7SQSbUHDrdYZ37EEuu3b1hK5iWI5h
	 tlQOYmApqiXtDjI+SqcE7cpNg/xmQrdreBu37DEYXgdHiezocAJOjbZN75rUjeNMwdiyC
	 GEgxxnsLSfvf8TNNA/9QHu/R3LY9b2gdBJcV8l3JzbgfVssQkZy/+OsyWX+G+yzeYgHNl
	 IvEwFplUuvO1JF9ft8XWukWl/bVggwEKVgfho3SX3Dd3qMYUpqUyCOH/lztLsitENbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=A0yCf2vk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jFvnIfqL;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 780F0606A68A
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 11:32:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 780F0606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=A0yCf2vk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jFvnIfqL
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHKum3927269
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 11:32:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	iESFkWLgb5J0JHZYanraFaDhkcNW8UUzkpp388z71kk=; b=A0yCf2vkvG8I7kXe
	LqmytfuLSIOt5lpyHc8M2p7JN/ux1ZbA/7c2QQElqkpuDlqx6+lBDh8YhezeFU4l
	dvIZz+YzlbMQIfOfbsMOEHHoSCgk86Dn9BfEXhdp24gUWFwt2gZ3tN4d1EdhBNLo
	FrFKE4H1St0fCskCFJgwJRZAZGtrHu2+XGKWjlnQyoLgWzBu89ZQlIiLT3kiSR1L
	3fsrBtPXWcQob6cmgA8qTbcN2OM/MUJIfsvIS96/8fbpSGG/TEIZOTNv0GNJDcLE
	AYUifmdjSyRYivD/uLH0Ihya9i5KIlwkYvTUdMup9gTB61nqrVkKZFBQMz8x3FtX
	n/1OtA==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjegcg9ea-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 11:32:30 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b85db0745eso2559923a91.1
        for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 03:32:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797247949; x=1797852749; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iESFkWLgb5J0JHZYanraFaDhkcNW8UUzkpp388z71kk=;
        b=jFvnIfqLayOAaepvqq5c4gf7Ks/UFMygiR1PvMwdChywXFa32eIr0oROccrbl1yoFg
         e/cg80TmrqhvlT/hawGlWBQ6KHiNmRZtMvCrCqf7tC2E4hiBWV6eSLSQSfAvR18dgy7t
         /aKhN2o32Ao9FKD+eFLYoMVrz7ZMfxMfUews0oXHC7TpCxpgkAphAqxuJb+Pv+clyDqJ
         gg5EE5FLecL+Fox7gSoW3f+5QiPnwXrBo3RLLqdXYv7OPvsctgw6Ni9+MX1sZaEnP2Re
         gpMuujE4O7kIRJONJe3SbUkgW/jh+QVC0cJcn7dhS2hSrdRlt6VeDWfS6VxM/h4vuVa1
         RDlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797247949; x=1797852749;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iESFkWLgb5J0JHZYanraFaDhkcNW8UUzkpp388z71kk=;
        b=LzEWfSy6j5t2OJxxS52QTkraofG4+2OS2vbrCi28luhN+U8l1nSIwu8jktSrFshPAl
         KJE6tIsGwHf+1qm0dU7mZAPO7ziWIEM9Fo6cEtfx2kur3HjniKN1M0jbkUoDmGok6qSC
         ZMGXWH/H0OAZ5b4jyMepgQqYAY+sxYGOUxpVnx6AOcehSIMjh5Fu6EtooB/o7++4dTSA
         Jya0/xvAZRVF8MRwtsVAW7i36pVfQwPUbJZrSpgomIiyD7cnl/FzbxEPua4WcPdQ63z8
         HBYo/35nlBANhmH/u8pJd++LgHRcJYyod93vSloYgQd2dF6qYYyMGB5bCrXikV5uieB7
         1LzA==
X-Gm-Message-State: AB4q+uHQ5ThjLdfg6gN4Xa39eOwlA+4MJFUu/9LZixSAvdHOnLKo7aQb
	D3nHM+JwcXnI4/YECaGiHT+iP1tMkXfWquGafbDWRJFvCEVu7uM5f8K1RtjhPBrGhbmZeuFWe+t
	rtvlVxhMHyJCeL8k8eQ4j9GEocYtAf+FPtMbfsbRrfBHDEqi6CDludohFXtWNeN81Mg==
X-Gm-Gg: AZFdTZdzf8Yl+Vtwz2EcNU1FZ2OLsKjHST/sVp0K5gOSc9mrAMRUmvTqKpN4ShTU6Ya
	LRhzz+AhD6j5HtM51HzhYMm9JIPfgY+ACrfkKGR5YJKblOCqjlYlAi7kJRfw5aNPjaSjgmvUUfw
	tF860qSKKQlHwPrf/g+CwnjZE3lAmtD0TUBCKUWAPmUXoxI77uIG3E/D+XlBCVQPUgZH/BpcjJQ
	8gRzMyggO04DwIBitub5QdVwFku4ZF71OPRnFAtJ8+F06aQ1Yd5oL7lPQqP5enMfgDp5c2MblBz
	OUoW9RFyW01tNP68xyQ/RdhRDRb5MsJxrkNrubf10/VbSXcTcy3pXaSlokRU1rrESVcN+14FF/2
	T4s40XcXDuhmAsxqbXBzUX1NBkznjnf6S9ecbF1PftgTDbx8byuGeESPKv20oMI/uw3QGo/Uej5
	GqrKpQZPYzFr5C
X-Received: by 2002:a17:90b:2d0c:b0:3b7:e593:e076 with SMTP id 98e67ed59e1d1-3b8dd739aa5mr3795712a91.9.1797247949330;
        Mon, 14 Dec 2026 03:32:29 -0800 (PST)
X-Received: by 2002:a17:90b:2d0c:b0:3b7:e593:e076 with SMTP id 98e67ed59e1d1-3b8dd739aa5mr3795695a91.9.1797247948651;
        Mon, 14 Dec 2026 03:32:28 -0800 (PST)
Received: from hu-nandam-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b907039a38sm5946495a91.4.2026.12.14.03.32.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:32:28 -0800 (PST)
From: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 17:02:10 +0530
Subject: [PATCH 1/4] soundwire: qcom: Reprogram the controller when the
 link fails to resume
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
Message-Id: <20261214-sdw-ssr-recovery-final4-v1-v1-1-79dcb5b3d7dc@oss.qualcomm.com>
References: <20261214-sdw-ssr-recovery-final4-v1-v1-0-79dcb5b3d7dc@oss.qualcomm.com>
In-Reply-To: <20261214-sdw-ssr-recovery-final4-v1-v1-0-79dcb5b3d7dc@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Bard Liao <yung-chuan.liao@linux.intel.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>,
        Ravi Hothi <ravi.hothi@oss.qualcomm.com>
X-Mailer: b4 0.15.0
X-Proofpoint-GUID: xtqbf0d2w15UmKKrHpLWU-ZwAFDw5MNj
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0NSBTYWx0ZWRfX4aBIUDLEXEmP
 azf5581VVPG91ieDCCYMg1L1ylE+TVN/gFQvUAIB+wY6eOgmG6Eqfr8Zugp0i8uW3F7MJamrmQv
 Av/fqN3zvSZc2nTczJ9o8+IpDdgM8qsPNfySF/fHQF6lvtwWZ/hGpZr8M/wM1y6I+ShjbGMtk7E
 RNcr5Ss0n/F9skeRTXUfGGz5x21Ga9F/ctozCGLpB4KlD2KWIaNwfLRGHnAo/KpJCsjCnOU3/1P
 fVgI3q0uC70Jk3dUGAEGAhBApA3K9mtGu6Hoj8vfzw+AtfWUrLmZtIVQ1bZZmN5Mkg4mB6/XTYL
 hlCoXQt/0dQIBV+nvLN7QqaiCt0e9FrCiYeLDZKk8wdurrbI3f/T4PhdPPrfq9sM8M/5TSBwwro
 vCQYcYoFJfk4E/Yijbt/7tXDUxHwVGB6AikI9n6SLapcqv6uQm/dnXmP7wwcolYomE3B69HDLr9
 XhIlkaKbkfC2Z1iD6qQ==
X-Authority-Analysis: v=2.4 cv=cssOAF4i c=1 sm=1 tr=0 ts=6b1fd3ce cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=ARwrcR6mEkfRXjcdtagA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-ORIG-GUID: xtqbf0d2w15UmKKrHpLWU-ZwAFDw5MNj
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0NSBTYWx0ZWRfX0e/HwHnboTV1
 fkR85nBMgIHlQ2/iAMGpI1OOOI9c9x81F0+s3clsIwS3/8PI/CTx/51JdZcJEgStX4ICwnHA0Du
 hUbyAgK0V6YynNDcZJQTBHMtF6/FPYY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 adultscore=0 clxscore=1015 malwarescore=0
 priorityscore=1501 impostorscore=0 lowpriorityscore=0 bulkscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140045

A controller whose peripherals can keep their state across a clock stop
takes the light path out of runtime suspend: pulse the audio CGCR, restart
the bus clock, re-arm the interrupts and let the peripherals exit clock
stop.  That path never reprograms the controller, because it assumes the
controller still holds the configuration it was given when the link was
first brought up.

On Qualcomm LPASS that assumption does not survive an audio DSP restart.
The DSP owns the LPASS clock and vote controller, so while it is down the
audio core loses its votes and the SoundWire controller's register block
is reset.  The controller device itself is never unbound - it is a child
of the SoC node, not of the remoteproc - so nothing notices, and the next
resume runs the light path against a controller whose frame shape, ports
and interrupt configuration are all gone.  The frame generator cannot
start, every subsequent command on the link is ignored, and the link stays
dead for the lifetime of the boot:

  7630000.soundwire: swrm_wait_for_frame_gen_enabled: link status not ...
  7630000.soundwire: link failed to connect
  7630000.soundwire: swrm_wait_for_wr_fifo_avail err write overflow
  wcd9378 sdw:3:0:0217:0110:00:3: failed to restore cache: -61

The first pair appears a quarter of a second after the DSP comes back up,
with no userspace involved, and repeats identically on every later resume.

Reprogram the controller when the frame generator fails to start rather
than reporting it and carrying on with a dead link.  The recovery is the
bring-up sequence the clock-stop-incapable path already performs on every
resume, so factor that out into swrm_restart_link() and reuse it: software
reset, qcom_swrm_init(), then wait for the frame generator.

Whether the link has to be enumerated again afterwards depends on how the
peripherals lost it.  They only lose their device number when the bus
clock is taken away without preparing them for it, which is the
clock-stop-incapable case, and there the hardware status is the only
source of truth.  Peripherals that were parked in clock stop kept their
device number and their configuration, so they do not take part in
enumeration again: the status register would report an empty link, and
handing that to the bus core would detach every peripheral it knows about
for the rest of the link's life.  So only enumerate again in the first
case, and leave the attachment state the bus core already holds alone in
the second.

The reset also clears the controller's address page registers, while the
software shadows that let a transfer skip a redundant SCP_ADDRPAGE1/2
write describe state held in the peripherals and survive it.  Enumeration
is the only thing that invalidates them, and a link restored from clock
stop deliberately does not enumerate, so the next transfer would find a
shadow matching the page it wants, skip the write and address whichever
page the peripheral is actually on.  Invalidate them next to the reset
that makes them meaningless, which covers the full bring-up case as well.

This only runs once the hardware has been polled and found not to have
started, so a controller that resumes normally is untouched.

Co-developed-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
---
 drivers/soundwire/qcom.c | 70 ++++++++++++++++++++++++++++++++++++------------
 1 file changed, 53 insertions(+), 17 deletions(-)

diff --git a/drivers/soundwire/qcom.c b/drivers/soundwire/qcom.c
index 7935d16b59d6..c3c0057bea41 100644
--- a/drivers/soundwire/qcom.c
+++ b/drivers/soundwire/qcom.c
@@ -2077,6 +2077,47 @@ static void qcom_swrm_remove(struct platform_device *pdev)
 	clk_disable_unprepare(ctrl->hclk);
 }
 
+/*
+ * Program the controller from scratch and let the peripherals
+ * re-enumerate. Used both for a clock-stop-incapable peripheral's
+ * normal resume and to recover a controller whose registers were
+ * reset while suspended.
+ */
+static void swrm_restart_link(struct qcom_swrm_ctrl *ctrl)
+{
+	reinit_completion(&ctrl->enumeration);
+	ctrl->reg_write(ctrl, SWRM_COMP_SW_RESET, 0x01);
+	usleep_range(100, 105);
+
+	/*
+	 * Reset invalidates the cached peripheral
+	 * address-page state.
+	 */
+	memset(ctrl->page1_cache, 0xff, sizeof(ctrl->page1_cache));
+	memset(ctrl->page2_cache, 0xff, sizeof(ctrl->page2_cache));
+
+	qcom_swrm_init(ctrl);
+
+	usleep_range(100, 105);
+	if (!swrm_wait_for_frame_gen_enabled(ctrl))
+		dev_err(ctrl->dev, "link failed to connect\n");
+
+	/*
+	 * Peripherals parked in clock stop keep their device number and
+	 * configuration, so only a clock-stop-incapable peripheral needs to
+	 * re-enumerate here; the bus core's attachment state is still valid
+	 * otherwise.
+	 */
+	if (!ctrl->clock_stop_not_supported)
+		return;
+
+	/* wait for hw enumeration to complete */
+	wait_for_completion_timeout(&ctrl->enumeration,
+				    msecs_to_jiffies(TIMEOUT_MS));
+	qcom_swrm_get_device_status(ctrl);
+	sdw_handle_slave_status(&ctrl->bus, ctrl->status);
+}
+
 static int swrm_runtime_resume(struct device *dev)
 {
 	struct qcom_swrm_ctrl *ctrl = dev_get_drvdata(dev);
@@ -2095,21 +2136,7 @@ static int swrm_runtime_resume(struct device *dev)
 	enable_irq(ctrl->irq);
 
 	if (ctrl->clock_stop_not_supported) {
-		reinit_completion(&ctrl->enumeration);
-		ctrl->reg_write(ctrl, SWRM_COMP_SW_RESET, 0x01);
-		usleep_range(100, 105);
-
-		qcom_swrm_init(ctrl);
-
-		usleep_range(100, 105);
-		if (!swrm_wait_for_frame_gen_enabled(ctrl))
-			dev_err(ctrl->dev, "link failed to connect\n");
-
-		/* wait for hw enumeration to complete */
-		wait_for_completion_timeout(&ctrl->enumeration,
-					    msecs_to_jiffies(TIMEOUT_MS));
-		qcom_swrm_get_device_status(ctrl);
-		sdw_handle_slave_status(&ctrl->bus, ctrl->status);
+		swrm_restart_link(ctrl);
 	} else {
 		reset_control_reset(ctrl->audio_cgcr);
 
@@ -2144,8 +2171,17 @@ static int swrm_runtime_resume(struct device *dev)
 				ctrl->intr_mask);
 
 		usleep_range(100, 105);
-		if (!swrm_wait_for_frame_gen_enabled(ctrl))
-			dev_err(ctrl->dev, "link failed to connect\n");
+		if (!swrm_wait_for_frame_gen_enabled(ctrl)) {
+			/*
+			 * Exiting clock stop assumes the controller still holds its
+			 * configuration. An ADSP restart can reset it, so reprogram the
+			 * controller instead of leaving the link dead.
+			 */
+			dev_err(ctrl->dev,
+				"link failed to connect, reinitialising\n");
+			swrm_restart_link(ctrl);
+			return 0;
+		}
 
 		ret = sdw_bus_exit_clk_stop(&ctrl->bus);
 		if (ret < 0)

-- 
2.34.1

