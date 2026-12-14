Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797247968;
	b=X75cE0xaKGxFaTm7HlO26nPJY48ttYM5GvIcc8FgEKzGFgWRyHqFtiWyx3mKcaXYDuXX
	 jePJorHYvb+/S4V03swCjbBNxeQxbmYJnhuUF4NWNVdbLzii6jAot1zdHhW4nxzIkOvB+
	 T4LmEh4S1c/jBXIxYGYWYmtmBQ3uHKvJmUODWAvJdxLxqqNmt5pCsCidEllQF/EZ4hXrD
	 eJ3cfHcAL8KJwENYrLmmq8cUDbP7Ra39FEjmYXGiqOxjU3WKZ8hlZJEfk8rnko8FKcTSI
	 5KZJRojAp7/DgL9wfom8SML8JYpHICrsFjAVZfoiwYmxPBt1koA+godWwQAE4Ev8yCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797247968;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=oaZwmHOftKVzg0f1JHYJS4wOH9oFfdrSosJ9Z0iVkDQ=;
	b=rCXT02tYe8cJfeInkzaSR9zZhNnPbmt/XMXF4sWSxCTRji9h8MF4II3PldSF2Krg+5kL
	 hJcaJApCzoL+8h8OkxtpGv1/Cpt2LTiqqbVDPEUyyFbW0oMDrhu02/T8DB4dDA5PtZq0u
	 sLLX66TzlAbUjvzfjDck23CxoWLXINY7jq7bu/37SBxAY58xFvSivR6M2dRh5uxzj8S3p
	 chr8k3wASZK2yrYw7f3ifSvFdWnF1SVhQ/zJ07umLcAtE1xiAyw3xwxlhulIpiiGLcexd
	 Sexl4hRMZV88qEQb3z7i8bC9V+QkIslzzE/ep6DQyJJIX8EIDviVDwNA8uY5aR4oUdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S2Ic74qH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MWVDXx5O;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99104606A68C
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 11:32:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99104606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S2Ic74qH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MWVDXx5O
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHK2k3345175
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 11:32:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	oaZwmHOftKVzg0f1JHYJS4wOH9oFfdrSosJ9Z0iVkDQ=; b=S2Ic74qHt1z+LzXP
	XM5qhhqE69sdMJWjo+6RlYJLnwVHS42QXJNskoIYzANWpVdsclBKOTAlswY0tzIb
	HoeSFVNkhs5D6stUcVXAqU150Kiq+FFeTi7hQCXnRQ8LMwnEWwoObZIl059LhN53
	C8RXwW8kobnXZEj+YS0hZI5BsCA2rmrN5Fv/5xhzZoyeS92/ds8/RKsT68/i2Vpb
	hii7Cj4SWnDGa4kYqx591AG5ZuqQJwEJd4xqqE2X9Q7si018AV0Rg3o0KpFa5SRA
	qNM3uhyjaGq+NKaopdAnAvDTiQgDJC4lVK9sLumfJa2lNU5uAHbv/SSPSJ38ohIw
	MLPNpw==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf1kr4nq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 11:32:36 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b5dd3ea77eso2382187a91.0
        for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 03:32:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797247955; x=1797852755; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oaZwmHOftKVzg0f1JHYJS4wOH9oFfdrSosJ9Z0iVkDQ=;
        b=MWVDXx5OQGpeF5tp7Pq7LNSjFtKWsDOy4/CC4ga4cYjPf06pvbsfP9T7k/lT2z/zX3
         1HFCX3AmGfEvXlNLV0ffBynSDZrOrpRWDUdA13tMpAkRE0mmx2oqG26Ch309wjGx61hS
         eySk64tbszwfA3gAXMi4GeweSwMl7nXKye4v1HVD85106iBqoeCKKtGv3QgqFvg2Qi83
         RF848AoHXQJ9lmtzSSRIEYR2bx0Shfoo9cqSXP7eMm7T+15irRG9T4lADdy191GWpHUE
         xgXFpRFPNMzFoqHSaxcU81S39hqygoMDpPgWqRW67F54rBIP5s+flkLdMyFSV/myt0ue
         xUyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797247955; x=1797852755;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oaZwmHOftKVzg0f1JHYJS4wOH9oFfdrSosJ9Z0iVkDQ=;
        b=bd3PhUvVRSfCDxtNqgHLzFq1f/k3jwP6VKdpeIW+shaKA9RyK0QyqdTHzVMMj4Pj9W
         njmC+VN8ozprA9t/nEk9Bbivta4O2C/koxAc2n89upFdnnWsC9O9HnNsDBJOqo1p8GNs
         FoyQEPNyo5FMNLkEJIbhbwGt/I2aRMIGZm178ftPgYOu+4eVt6ytvf+A7Pd9SzYbKnis
         C6Ozgbj4pLz9yROgBRy5v5P/fjLPOPACSTleL2cmsqTdR/SFhyTzgqS7UcCiRWeW3Eg/
         BaR4kmttYeMiLlNe5tF+7kDq0oVOVdBcR8VBh4gWJWnhN2eb+e35MSdXDiP+gUgIoo5T
         jvpg==
X-Gm-Message-State: AB4q+uGxQ0TYVt95Ndy5bZ+VtBV8JCoKIRri9pqwyjRLHQmstt5qlBMl
	PWSEXpcwxhFcha2eM+poPAkEtFobCwZXis1KA3v4AANGka0muxXpz5PedJr0oB6LxQ9EfS0Obcz
	n0ODoirhg2AE2fk0HNvVQVoIvNNNtx/suY+Zctk5DYoV2RhEC/im2PprjTP2KLUu0eg==
X-Gm-Gg: AZFdTZf3UIBk2dPcRO7lrSd8ZzFTjAKYvYUx303LtO2rACkKuzNBl4Dp2ZlM+lSzo0k
	9gThFfrAR0byk7yPU0HhuEdCz0F2A3pidHZ0lTlcihELwgs6UKzIu2aQ6bsv9+V7gUuqdGtT0qq
	/d4Ls0ZB/B6WOSKorjkGzQ52Tw4kSODREMzd11Mvi3BG2NlkTW8ina6ENnLuYwQD4SvdpWWT+Vh
	iCOy52JHyIQmLUvxgPhsehRmxdvzaGCNML3yTX6thCzI0K2/3kc+bNS5iVVMJZ5eLKveUkNEC/D
	n3cKAyjJpu8nl4z6a0e3vDvmZYeJ3yHuh8YXDhSgik8K8Gyjllhvp9opZwpVMWRCoLRbMRm31Rl
	Cy5w9XwdJne6qDbuDvhm6OUIt+9ISaotQ9mGljOvkADcCnCHKmPpZcjYSkuEJM20IG/2uWxqFXS
	5TbkKv6z058sqz
X-Received: by 2002:a17:90b:2d07:b0:3b4:1cd1:c1c5 with SMTP id 98e67ed59e1d1-3b8e06969acmr4386531a91.29.1797247955375;
        Mon, 14 Dec 2026 03:32:35 -0800 (PST)
X-Received: by 2002:a17:90b:2d07:b0:3b4:1cd1:c1c5 with SMTP id 98e67ed59e1d1-3b8e06969acmr4386504a91.29.1797247954830;
        Mon, 14 Dec 2026 03:32:34 -0800 (PST)
Received: from hu-nandam-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b907039a38sm5946495a91.4.2026.12.14.03.32.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:32:34 -0800 (PST)
From: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 17:02:12 +0530
Subject: [PATCH 3/4] soundwire: qcom: Reclaim the command FIFO entry a bus
 clash leaves behind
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
Message-Id: <20261214-sdw-ssr-recovery-final4-v1-v1-3-79dcb5b3d7dc@oss.qualcomm.com>
References: <20261214-sdw-ssr-recovery-final4-v1-v1-0-79dcb5b3d7dc@oss.qualcomm.com>
In-Reply-To: <20261214-sdw-ssr-recovery-final4-v1-v1-0-79dcb5b3d7dc@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Bard Liao <yung-chuan.liao@linux.intel.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>,
        Ravi Hothi <ravi.hothi@oss.qualcomm.com>
X-Mailer: b4 0.15.0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0NSBTYWx0ZWRfX7PtPmZnEBpEE
 Pb/cHWCiRbpM2HWPE7NbCGhDpFMjSsQIrWemPveyYL8DgR56pA1zLtA3X5Fx/0qXI+/nlmXiCpa
 PXP6MSBrPGQ7KbSUR/L0PIY4aWbR7B/MChIeyOCmxroOa0ufyFPe8+qYljHDQnCz+CVIFivL539
 89aCkdYE8GSF2UcHTcfjk+fbymwpmBwPpyOfUXL7aJwCA8Zvo2udst1RGivA9CBSzlKcG6vO/t7
 SK4I876MQH31FnexAbDvV7LtxmMdGMTUcd0eRPp0EvralxfbIY3ReIXBfZlpuNPusJVicZ8yP0p
 9cDwwe0USTGCB16Y0xYwH4AUE8fVsm18vkfvYPrIPmQ/BJKQHqMULaZgNBszsaKorRBXQbS/NkN
 gNBT2bWhQlzBNrxU7gaqwzGTp76U7qfRuFt/IFCwCvND5/jtG0db8E/Aq4Z/bfqquKu71btZpbS
 qSQpTnGwH0WwWY2zezA==
X-Authority-Analysis: v=2.4 cv=VpS2kO2n c=1 sm=1 tr=0 ts=6b1fd3d4 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=CO7X-SbPDSct41245skA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-GUID: x5vL9HdwRW2Q81u5F1w0KHzg_1KggNMx
X-Proofpoint-ORIG-GUID: x5vL9HdwRW2Q81u5F1w0KHzg_1KggNMx
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0NSBTYWx0ZWRfX6S+d4ODUWYD2
 YQo9BJc8BAvClwFRJX108kjZSlnmXUUtbzSdAK4vn0xhydMxV3W9tPH1EuPBJVqTW6ufY7yO/mI
 bgAd7MIJ+65JKF+Ud8K6XOLmvyXC3ec=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 impostorscore=0 malwarescore=0 bulkscore=0
 phishscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140045

A bus clash aborts the command that lost the arbitration, but the
controller does not retire the entry that command occupies in the write
command FIFO, and no existing path reclaims it.  The master clash
interrupt handler only masks its own interrupt.  The two interrupt
handlers that do flush the FIFO cannot run in this state: the write FIFO
overflow interrupt needs a command to be pushed into a full FIFO, which
swrm_wait_for_wr_fifo_avail() refuses to do, and the command error
interrupt needs a command to have completed with an error, which an
aborted one never does.

So the entry stays and the FIFO stays full.  The transfer that caused the
clash is not the one that fails; every later transfer on the link fails
instead, inside swrm_wait_for_wr_fifo_avail(), for as long as the link
lives.  On a Glymur CRD after an audio DSP restart that surfaces as
playback no longer being able to open:

  6ca0000.soundwire: qcom_swrm_irq_handler: SWR bus clsh detected
  6ca0000.soundwire: swrm_wait_for_wr_fifo_avail err write overflow
  wsa884x-codec sdw:4:0:0217:0204:00:0: ASoC error (-61):
    at snd_soc_pcm_component_pm_runtime_get()
  MultiMedia1 Playback: ASoC error (-61): at dpcm_fe_dai_startup()

The 16 ms between the clash and the error is the retry loop's whole
budget, 31 polls of 500 us, over which the outstanding command count
never moved off the FIFO depth.

Flush the FIFO once on that exhaustion path and poll again.  A FIFO that
has not retired a single entry for the whole budget is not making
progress, so the flush cannot discard a command that was still going to
be executed, and the command error handler already disposes of an
unexecutable command the same way.  Recovering here rather than from the
clash handler keeps the flush conditional on proof that the entry really
is unreclaimable, instead of discarding whatever a live transfer had
queued at the moment a clash happened to occur.

The polling loop moves into a helper unchanged so that it can be run on
both sides of the flush.  Its tail test for a count above the FIFO depth
goes with it: the loop returns as soon as the count is below the depth,
so exhausting it means the count equals the depth, and a depth wider than
the count field would mean the loop never exhausts in the first place.

Co-developed-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
---
 drivers/soundwire/qcom.c | 30 +++++++++++++++++++++++-------
 1 file changed, 23 insertions(+), 7 deletions(-)

diff --git a/drivers/soundwire/qcom.c b/drivers/soundwire/qcom.c
index 730daf4974a2..4ad3177667be 100644
--- a/drivers/soundwire/qcom.c
+++ b/drivers/soundwire/qcom.c
@@ -507,7 +507,7 @@ static int swrm_wait_for_rd_fifo_avail(struct qcom_swrm_ctrl *ctrl)
 	return 0;
 }
 
-static int swrm_wait_for_wr_fifo_avail(struct qcom_swrm_ctrl *ctrl)
+static bool swrm_wr_fifo_poll_avail(struct qcom_swrm_ctrl *ctrl)
 {
 	u32 fifo_outstanding_cmds, value;
 	int fifo_retry_count = SWR_OVERFLOW_RETRY_COUNT;
@@ -520,17 +520,33 @@ static int swrm_wait_for_wr_fifo_avail(struct qcom_swrm_ctrl *ctrl)
 
 		/* Check for space in write fifo before writing */
 		if (fifo_outstanding_cmds < ctrl->wr_fifo_depth)
-			return 0;
+			return true;
 
 		usleep_range(500, 510);
 	} while (fifo_retry_count--);
 
-	if (fifo_outstanding_cmds == ctrl->wr_fifo_depth) {
-		dev_err_ratelimited(ctrl->dev, "%s err write overflow\n", __func__);
-		return -EIO;
-	}
+	return false;
+}
 
-	return 0;
+static int swrm_wait_for_wr_fifo_avail(struct qcom_swrm_ctrl *ctrl)
+{
+	if (swrm_wr_fifo_poll_avail(ctrl))
+		return 0;
+
+	/*
+	 * A bus clash can leave an aborted command in
+	 * the write FIFO. Flush it after the wait expires.
+	 */
+	dev_err_ratelimited(ctrl->dev, "%s write fifo stuck, flushing\n",
+			    __func__);
+	ctrl->reg_write(ctrl, SWRM_CMD_FIFO_CMD, SWRM_CMD_FIFO_FLUSH);
+
+	if (swrm_wr_fifo_poll_avail(ctrl))
+		return 0;
+
+	dev_err_ratelimited(ctrl->dev, "%s err write overflow\n", __func__);
+
+	return -EIO;
 }
 
 static bool swrm_wait_for_wr_fifo_done(struct qcom_swrm_ctrl *ctrl)

-- 
2.34.1

