Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797247958;
	b=M4W/ldZpDqM1zJhFum7mFdEyQPNoy3lncUz5olF9YOoTQMF5gaixhJNC7jiGp1bWZsKe
	 3YXbSyqItI81psCPg45D6TcS20gSwzIZbNVYVJMsSJyuYtHwZycJuYTH1gMADjSIo0+Fa
	 qVvUtffs1ISmukhrztDMpLwi1w3tofWZx5cj9yYU4crJAXqb/YnQk6qbFOzgezLwk6O1s
	 rdj12JwKd6/g6SRGw4bJFTA8kNJZAJ+H4aRrXLZTEb4tsV6iLVlxGr3QWwS9yr/8Dhf1h
	 CpCTA0aLJLoT/fNJyXZK+aPr+nnWntvvs6rmhFtTk9H3Hicg72f8lF+yVCifpf1RPjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797247958;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=LNRRFcxSZtp562WW+pNTxsnUt7fxJIHOh40tsqtVnvA=;
	b=AqWFHW9GcB4yNcceO49I4HGwaRITrwzQtQ1RLbEBZUJahdiFP/AGgs/ZPq4XCOQpVny7
	 kVgsxbil1OFYmkHrT3xkKwnFnNu5wAZW4tB3AcQWZzwPMFUFd3Hx+sZ39c04IFeArvUnL
	 emJHjfLuG5tDi6Ud5XOv6bLXiZR0qw1PoWg6qWna0dvK/Ekg+HBEVZEDCTEL02DJq6fzu
	 TjHRg6NeLW6pJRe2HARtYpgOgBvUdyIHx4ACf/ogFFExZyDDYZ6xdeci5SgBcJo0lIFRP
	 o1RR22WaqG3vr128yHZx4KvJ5vDhdN050zsjXYArdCgDa7JmJyAsJrUc1OLO8VvbK+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FQsnyhlW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N7cHc61u;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D79F6606A699
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 11:32:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D79F6606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FQsnyhlW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N7cHc61u
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHKZc1995025
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 11:32:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	LNRRFcxSZtp562WW+pNTxsnUt7fxJIHOh40tsqtVnvA=; b=FQsnyhlWxVPT+N7V
	gQxVVB5Na/rnIky3BanJY9SCRfSEqFLa3F582A5wxchdjM5diUfCJ5b/tSgEBNIo
	aEYQFZcNN3KRiuanmdt/RdHd80T49aXrl/bGRxY8i4mpMVH0SxRcJCIkiVxC8LH7
	7JH5BzYfvpZR9vqkfI09tkoElW6GP/QEnhi9o7WHQf/wnkfUEjjXJ7+kFMOeWSRC
	tx4Y+uC+6okRXe2rAQeosxrnWv5iJKC69NaMvnYy+L+eJQsk6JeczxM2oJA+kft7
	6l/62bz3otcxfmTQI2UgcLTMHeNbw96Qm/WlZG+432GWOjQbZDjI9aiFTGsr0/nP
	Zrescg==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcqw0s7m-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 11:32:32 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b85db0745eso2560008a91.1
        for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 03:32:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797247952; x=1797852752; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LNRRFcxSZtp562WW+pNTxsnUt7fxJIHOh40tsqtVnvA=;
        b=N7cHc61uE8ydmZqAxhvj8EzZPAwLKFLxtdH6sbBv9dnL27877KS3bIr0X0bNinY1GJ
         C+YrRpSxpgkLyXB/XJWWo3RKXg6rk3sCYc3BQYw7uM0mT3e65Thnw84u7ubb/Mv0LDU3
         Y5r/o7lBe7LYFI27eA6oiPv9hmD5/24Jdn2zwVVOXayQW8FF8Ze0aYS0Il/RGYS7T4pX
         ET3cNBONgDvpkbLcOdUUbHFmOZgjSHHrDmrTQwa1s4+4IquCc4DySlYYJuIu/z8KlV4x
         8qpEmNihrGq9K2mn59StE5lgA4FI+/7HDf7GKl1+X1tTSaWI17hwvQvhInz+hB6UD/go
         1o1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797247952; x=1797852752;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LNRRFcxSZtp562WW+pNTxsnUt7fxJIHOh40tsqtVnvA=;
        b=O5NpByd5uMS0NfZoBui+OaFHTtFTb65LKxzfJ3ylknpt0HG5Q6pKBpCIPcq1m51q75
         wOspnyLskk9VD4a/gN59vP4WvZodaBpKLTOH8ksU3r7oXhXSJgx04PLaZfrDrRzK4kcm
         isThQ4fQwBQvFPX69acaEIyJ49s1/hWE5G+8AVqU68jBD28DYDRh3g5cecRaUNJwbNn3
         05zgrA9TISCdYkl+W/lZo0JVbeTW/hQTh5DO67u3RbHP67ghjEzl7QoAWCrxGZwXszud
         a7oIGibUJK3XvwMcVwDE6UG/FFhddb4ScokaJeF0iKu+NCaMU2E+MDAxX1N39EStTEIv
         BYRA==
X-Gm-Message-State: AB4q+uHsZVSlyZwyu96yzx+3tJHjs1KE+W2dn5jIgIHyYp9YevOvu9Eb
	SdwYtSJq/uyeyfdb7QerEMNtqjeBsFv0Vr8RXlkLJpkmc+RzAYXxW8sS2wexyJ2lKRK7sfL3KMo
	2YJmTRbTCZm0jMyNi6rG4n4vQ9uRx5lWLZw7Ll60OHvKwqFIdJA7pfFRMpfIhgCaq5Q==
X-Gm-Gg: AZFdTZdxq9lmOX6jk1AUtrrxM4qBURkdGX2psNLB22nscfVsB0KpQ9G27fxO7r7IY+I
	qKA0A/xZ+LYkyok8uz9SlzOqVVR8f70+NU4qm15j2c4eZPjH9NBKR20jCzNr+vCxglv+XSHf6uw
	VZdZGH/akN9qYRPJed71u/rzaF/+eRhYWMqGRTWmtSUme0tDWSDb5ojjuORB521sOOb4PE73rlr
	buCO3gz4fhNNFTaKpjGKm0gflU9zWEvPZjuB1hjI0Qf4Dwi+VeewMWg0qBenrHnmdIYOUZc+nZb
	mQkWqW+fcSc7+l+kszDdlJajLRooaD6dZMyQ15CsTwhqTl/lsMpEUpajDy/L0a2q2xYrjVa+jSc
	dKI3y3iY/sE64+p/MV7eg6BKEAwFcgz4Zu8sxhASjZkFkAz5NILweA4jPo8QsIq9TCZE/IHQ425
	JE6TaFEbVtVGcA
X-Received: by 2002:a17:90a:d885:b0:3b8:84a7:d71a with SMTP id 98e67ed59e1d1-3b8dd7390b6mr3950436a91.15.1797247952231;
        Mon, 14 Dec 2026 03:32:32 -0800 (PST)
X-Received: by 2002:a17:90a:d885:b0:3b8:84a7:d71a with SMTP id 98e67ed59e1d1-3b8dd7390b6mr3950411a91.15.1797247951736;
        Mon, 14 Dec 2026 03:32:31 -0800 (PST)
Received: from hu-nandam-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b907039a38sm5946495a91.4.2026.12.14.03.32.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:32:31 -0800 (PST)
From: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 17:02:11 +0530
Subject: [PATCH 2/4] soundwire: qcom: Reprogram the controller when the
 command FIFO is stuck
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
Message-Id: <20261214-sdw-ssr-recovery-final4-v1-v1-2-79dcb5b3d7dc@oss.qualcomm.com>
References: <20261214-sdw-ssr-recovery-final4-v1-v1-0-79dcb5b3d7dc@oss.qualcomm.com>
In-Reply-To: <20261214-sdw-ssr-recovery-final4-v1-v1-0-79dcb5b3d7dc@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Bard Liao <yung-chuan.liao@linux.intel.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>,
        Ravi Hothi <ravi.hothi@oss.qualcomm.com>
X-Mailer: b4 0.15.0
X-Proofpoint-GUID: amjU2lH1Yf9hByuO6-wXLLWATkSmpeCv
X-Authority-Analysis: v=2.4 cv=LvoHWXdc c=1 sm=1 tr=0 ts=6b1fd3d1 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=66GK93EXF7AM8t1-2S0A:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-ORIG-GUID: amjU2lH1Yf9hByuO6-wXLLWATkSmpeCv
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0NSBTYWx0ZWRfX061pK8ClW9MV
 He71oFOaz3rn7zv9tFFwCAPgp0eswVS/O+Ef5+8f2YMwXZ4EDnyQwJneDg+9cHqQ4TgHHwIDMpF
 BEvKAh1FR6L11d7u5EghccN7tKLw1t82DMVJv5AFjwPGWD2vSNhWSc8W67Dv4LooduDaMekkvOx
 t5VQwWbBXyDdhUjmKACoOhiYThz2Vn8kzo3ZesJEqHkY9oph4tdkkLSix42aexpL0G5W6stsheA
 emy/u46ggIZivp4FdJQHauUZTS91+Jgv15TS4Yd3g5ZWej0jreRnmOImxtHABbgvBEm8vxodTmX
 YsSgYfKuPrP1Ol0dc9bAD2K8X/xpk32tETNGVZzEWE9XX3a3jLR6FPRhPmLpmamtjHDiaIcO1ZP
 8qJuEv1Dq22yfrkAzXU4A5N8IzGi3fd7F74NxOWoFumSFjgagFmqDJ3tvIv/jLbPUULhQfoUREy
 AAK6LVoGvfZhitIxQ6w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0NSBTYWx0ZWRfX9zC45eXJ9LjE
 X4o6eXTtr2WLUwJ5FcbUFXQOP6PeUjUn50gbsZUwGJFik0XkOaDBNhvllXk270H4x3w3BYhtxh8
 tByew4+nBgIE4o/1KEUQA8s+agID+8I=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 phishscore=0 spamscore=0 lowpriorityscore=0
 impostorscore=0 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140045

Restoring the link when the frame generator fails to start is not enough
to get a controller working again after the audio DSP has been restarted.
The frame generator can come back while the controller is still unable to
accept a single command, and in that state the link is silently dead:
every transfer ends as

  6c80000.soundwire: swrm_wait_for_wr_fifo_avail err write overflow
  wsa884x-codec sdw:1:0:0217:0204:00:0: ASoC error (-61):
    at snd_soc_pcm_component_pm_runtime_get()

Dumping the controllers of a board that has two identical SoundWire
instances driving two speaker pairs shows what differs.  Every
configuration register of the failing instance matches the working one
exactly, including the frame control banks, the command FIFO
configuration, the interrupt enables and the link status, so the
programming done when the link was restored did take effect.  The only
difference is the command FIFO status: the failing instance reports
sixteen outstanding write commands, which is the FIFO depth read out of
SWRM_COMP_PARAMS, while the working instance reports none.

The write FIFO is therefore full, and it stays full.  Exiting clock stop
does not reset it, the count survives runtime suspend and resume, and
nothing drains it: the clash handler only masks its own interrupt, and
the two paths that flush the FIFO are reached from the overflow and the
command error interrupts, neither of which is raised while the FIFO is
merely full and idle.  swrm_wait_for_wr_fifo_avail() just reports the
condition and leaves it in place, so once the FIFO has filled up the
peripherals on that link can never be reached again.

Reprogramming the controller does reset the command FIFO, so extend the
health check already done on resume to cover it.  The existing
swrm_wait_for_wr_fifo_done() helper is exactly the right test: it returns
immediately when the FIFO is empty, which it is on every normal resume,
and only waits when commands really are outstanding, so no delay is added
to the working path.

Co-developed-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
---
 drivers/soundwire/qcom.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/drivers/soundwire/qcom.c b/drivers/soundwire/qcom.c
index c3c0057bea41..730daf4974a2 100644
--- a/drivers/soundwire/qcom.c
+++ b/drivers/soundwire/qcom.c
@@ -2183,6 +2183,18 @@ static int swrm_runtime_resume(struct device *dev)
 			return 0;
 		}
 
+		/*
+		 * Exiting clock stop does not reset the command FIFO. A command
+		 * left outstanding when the DSP went down keeps its slot, nothing
+		 * else drains it, and once it fills up the link is dead even
+		 * though the frame generator is running.
+		 */
+		if (!swrm_wait_for_wr_fifo_done(ctrl)) {
+			dev_err(ctrl->dev, "command fifo stuck, reinitialising\n");
+			swrm_restart_link(ctrl);
+			return 0;
+		}
+
 		ret = sdw_bus_exit_clk_stop(&ctrl->bus);
 		if (ret < 0)
 			dev_err(ctrl->dev, "bus failed to exit clock stop %d\n", ret);

-- 
2.34.1

