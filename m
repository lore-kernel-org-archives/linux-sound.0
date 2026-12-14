Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797247962;
	b=I4E96tQzAYNF8gMmDyMGmvRNk7DVGyGed0wCGrXWNSsHWjnfF5GkjPVnzh5OuSCoNn1B
	 1BHr/6igMuGzXY124SpdtPxIFWwnA0RIr1aqE/P8awGXaEN98OTfCkBzF6byjle/ZJ1TT
	 eoOjmdXpJaazCIa4ECVi85lFvR2BxUq5L0IWVOHgHO5aTf17oMmwII1n6/zj1AsDbeS59
	 9ICYmrBuCyhzC/2MBUloZEopJOLWFfkNZQ7mmW6sIpOBzRRrCsb2eDu1mvbZBsEIitlda
	 1IoupI19WkU0+n6lBDeSKpAgR18PeiXuKSERf2pspHAlnrIN4hYf3BwaF0cJ3cf1FVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797247962;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=cwRVBRsC981e8Y7DFf0ZzJ/lMHZ9k92CWhDyCdJAe/k=;
	b=Eo4RKj6sON6meP8Nx46MY5njAmf/zQoY9wUnGHfq2g6KCemyHrlvdS0f1lyLJ0UMmtLv
	 Qv8J902aqs5FIi65aKM3V2YjQznsf5L257wEZ17nuXejkSQqo/s1sKDEK1sU5t5TYmJE+
	 oxbFLGYwe9vcgb1p0W/34Lh/46zGoK1JPxs6Erlss1LmdYDJRRHg1h2oieyqCilfCm8t0
	 MEsZcPRif0sMYNRdNw5R+iDXe32sXbvpsjEZz9U3+x8hPPLi+f/RyYfB10RVa5LuOr3wy
	 lycczGIxcXvfWjtIc7Gx3DqPSnm12cLhY755cUw+ndlD5YM+nfXlz1r6zl0kK8ZYCTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pYviQqCI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="fhp/eqEp";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5123606A33F
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 11:32:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5123606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pYviQqCI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fhp/eqEp
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHF3l1079022
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 11:32:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	cwRVBRsC981e8Y7DFf0ZzJ/lMHZ9k92CWhDyCdJAe/k=; b=pYviQqCILYJiVwP9
	lEzcAxc41c6RrvVa2Ic9LB9QjJ7ZyGYaLT/8SubRYU7kHxpDKrj6mLqnj5E0Tjtt
	szeSYOmYBzvVANn66UY1QrCUYXBAwKXACa3dMM4SEPtJfj4z1JDKGsB+bZJvYTgc
	N5f1fX5m1el+h8uHxJWhJlyayjCvEPOYjLQoT0SH9kVLbJE65ptTIHuARdn8+T80
	SWruaVjYKPRCq3YTk+VOJrfgPz1z1Vch5vSjET4FqPvzppufKkfErxcVeetxkOls
	3ubzNCPT43PAKhUB9ZtCvUmVd/0fk01At94sEzqvrmG2OxL3sEfblA43VZbeQ6NH
	cKU+pQ==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf8gr3em-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 11:32:39 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cddf142187aso1794755a12.2
        for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 03:32:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797247958; x=1797852758; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cwRVBRsC981e8Y7DFf0ZzJ/lMHZ9k92CWhDyCdJAe/k=;
        b=fhp/eqEpkS5N3fqjq05c+FUp3+bObtUXbXKedMLStWyTHEwUFhPi0DIVAF4K0tQo9L
         HfZZm7dm/6EY0urfS+wo34TUNSU28bM7fdhB0jdq7CD304zywPlWze9PCsaZofnrjaIW
         osRg2kqNaMdAt1ZgG/9f1gdOp2SZDRfk+GgJtfw9StUY/7CtOXoGWla642xt8lJd+1Yx
         FE+tu31LexNhwhxxmpRnrFjjwz+AzxWXF39l4Gb7We0s3ggFjrwIckV+vPazDwM4ii+A
         MPQt/ynhbPEnHGih+85SB7jWfTgbACIt/pdFtMltIIxYfau1vgJDgjw6hE7p+2474bTD
         jmsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797247958; x=1797852758;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cwRVBRsC981e8Y7DFf0ZzJ/lMHZ9k92CWhDyCdJAe/k=;
        b=Dtv3kXkS+NFkpJRQHzBDAiTxqXIr7xZP0O94/kCPp4T7dPv5AeB8eKH50Cig364Xzd
         F3unZiEX/K1WHmf9x/jC0QcanVoUuc4K/vPxI2pGJf1oP1Pgh26UvZaDaX3iAseryjHQ
         GjGZHDmZvpkc1BqPT3Rq8Lus/1l3sIn3fzkzYyYAcyYZZWKtzi97i6+Z4EaN+bsxO3W2
         wOHHpv1TaaFNXMzP4K7zEFR02z6zlRDlh4T6433v9ydQr+BRus0Jc2/IBGV/kVNnEfNh
         JDtjxa68nhkdTdhDw7tJvExjntq6SoqjWyNC/wV0M8rUceycNdEf+ctoIBZN2pBGo4Nw
         wKhQ==
X-Gm-Message-State: AB4q+uFFOXb7Eoc9zq+8mIDpvfBj9poBu7LHKng+LOYfWNmIH8bUAupc
	KJ++2CO0shRypO7n+Lpj8L+mEYK+D8a5sXaSDitjr+VLpOLmaUg9d9WjHIY+JXPKUMJt/H0vWf4
	e5EctkohnO0mTt0LkogTad+G91uFVEza0F0ltvVndjeKmdiqkxhvUnVcAmfUBYhz+5Q==
X-Gm-Gg: AZFdTZekvmX1WFKIeD7lSFW30mX9yOAfOIhZh8TeD6aKXBr/usGKDaeDO5UXkKMtrSm
	NvfBxmsrRanZoB/20s2GO9pQsPU6F7WyiRtCVOwGpplSr7DzNUIs9Ls+lHkK2ZOzPCb8suKKRdv
	9WnJiwqM3KkQ2FQXfuW/SH6z4sTCze0g2XYWpjWp/J2RgZxNei4yLLrJZnuUmcQTn0AyQFXcVAj
	G5BgpSz7qxPYh71zKXy7CcpoUOoNSZeGT3UV+kMz1AvH8kny5pFJ8DTuELmoU16NQmMlKxyz2ov
	FiJhFES0snCsQxi2UNut60VylR1Gh+J1T+uvkPEHd1D+1cqZEx3FWGkgVnV5NmYbLUJ+sr1SqEO
	DP8NnbqgOj1hmYHLBa/5RU864BW4dpLiZKENkllxacFAFWrI5ScgCrJYgn8XNbsLZnQkh/20cik
	vnd+qYVecbVnMT
X-Received: by 2002:a17:90b:2e83:b0:3b3:b0f4:1bf5 with SMTP id 98e67ed59e1d1-3b8e0696f68mr4812977a91.25.1797247958416;
        Mon, 14 Dec 2026 03:32:38 -0800 (PST)
X-Received: by 2002:a17:90b:2e83:b0:3b3:b0f4:1bf5 with SMTP id 98e67ed59e1d1-3b8e0696f68mr4812952a91.25.1797247957929;
        Mon, 14 Dec 2026 03:32:37 -0800 (PST)
Received: from hu-nandam-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b907039a38sm5946495a91.4.2026.12.14.03.32.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:32:37 -0800 (PST)
From: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 17:02:13 +0530
Subject: [PATCH 4/4] soundwire: qcom: exit clock-stop after link
 reinitialisation on resume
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
Message-Id: <20261214-sdw-ssr-recovery-final4-v1-v1-4-79dcb5b3d7dc@oss.qualcomm.com>
References: <20261214-sdw-ssr-recovery-final4-v1-v1-0-79dcb5b3d7dc@oss.qualcomm.com>
In-Reply-To: <20261214-sdw-ssr-recovery-final4-v1-v1-0-79dcb5b3d7dc@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Bard Liao <yung-chuan.liao@linux.intel.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>,
        Ravi Hothi <ravi.hothi@oss.qualcomm.com>
X-Mailer: b4 0.15.0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0NSBTYWx0ZWRfX5GgqDR5BHUma
 elP67StlmOUkdrch0/Nosd8gpe33+hK10JiBLfEaBO37C8zGw51KKKGrT3fP1zuTnRGVKuXc98i
 oSAIgKk+xecGGWZFPSrx+Ssie1T62tG95/Cg5n7n5LLw4fkM77/0yEi3CJk4+rUB/m39whPN2+w
 g5yi7J+as80frNOJiZlSK+ZwGnm66GwvxS+DBnF4Fj2CVZYZPC4m5fFDwJRJhNNj4Sc32sJPAAe
 DgFfjHy6YS/dB3fuGL+ktoMUD4bwoltwJwJ04KgU1AVF83gjbfz17Ba7Z7pWF9MleJtDlzmTJO5
 2gPQdAbCUWPahgQq41yOQ9qKWXLbkJ8x+xIXuooM6ROlK/NU32ugcE8eB1pQbkdsgFs8pYL3+4L
 fvgKK/hw3BmJVxKJZgaNvz418mtchFT1ekf2BLFFGrAQtsZgpMteDOIUJDItAc9x8eVqLqs7w2m
 rkVVs5msNmPZRo040Ig==
X-Proofpoint-GUID: 7VeEgMbtVTH_LBZGxdqUa6_Rbt8aUFOc
X-Proofpoint-ORIG-GUID: 7VeEgMbtVTH_LBZGxdqUa6_Rbt8aUFOc
X-Authority-Analysis: v=2.4 cv=L6eI0OT8 c=1 sm=1 tr=0 ts=6b1fd3d7 cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=9WkX-hSNzzOnaR9J_3wA:9 a=QEXdDO2ut3YA:10
 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0NSBTYWx0ZWRfX6nvidgfLwncL
 NkWAWQKY4/Tjmxm7PhNeiAOthlVN0RmIV4O/LZjTmSEJ/iVIEkF5I3GOMBLEe1bupA0DGIZj2VJ
 tc29arbDDDhQrPHgs24NSI0OObWg8wc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 impostorscore=0 suspectscore=0 adultscore=0 clxscore=1015 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140045

swrm_runtime_resume() returns early after swrm_restart_link() on both
the frame-generator and command-FIFO recovery paths, before reaching
the sdw_bus_exit_clk_stop() call a few lines below. On controllers
that do support clock-stop (clock_stop_not_supported == false),
swrm_runtime_suspend() genuinely entered clock-stop before the
resume, so every attached peripheral is left with CLK_STP_PREP set
in SDW_SCP_SYSTEMCTRL.

swrm_restart_link() only resets and reprograms the controller side
(SW_RESET, frame-generator enable, FIFO reset); it performs no bus
transactions towards the peripherals. None of the DisCo properties
that would let the core take the simplified clock-stop-exit path
(mipi-sdw-simplified-clockstopprepare-sm-supported) are present on
the attached peripheral nodes, so sdw_bus_exit_clk_stop() takes the
full per-peripheral handshake: clear CLK_STP_PREP via
sdw_slave_clk_stop_prepare() and poll SDW_SCP_STAT via
sdw_bus_wait_for_clk_prep_deprep(). Skipping that handshake leaves
every peripheral's internal state out of sync with the bus even
though the controller itself now looks healthy.

Let both recovery branches fall through to the existing
sdw_bus_exit_clk_stop() call instead of returning early, so the
peripheral-side handshake always runs once the controller has been
brought back up.

Co-developed-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
---
 drivers/soundwire/qcom.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/drivers/soundwire/qcom.c b/drivers/soundwire/qcom.c
index 4ad3177667be..4ae29e8c077a 100644
--- a/drivers/soundwire/qcom.c
+++ b/drivers/soundwire/qcom.c
@@ -2196,7 +2196,12 @@ static int swrm_runtime_resume(struct device *dev)
 			dev_err(ctrl->dev,
 				"link failed to connect, reinitialising\n");
 			swrm_restart_link(ctrl);
-			return 0;
+			/*
+			 * Fall through to sdw_bus_exit_clk_stop() below: reinitialising the
+			 * controller does not run the peripheral-side clock-stop-exit
+			 * handshake that every attached peripheral still needs after a real
+			 * clock-stop entry.
+			 */
 		}
 
 		/*
@@ -2208,7 +2213,10 @@ static int swrm_runtime_resume(struct device *dev)
 		if (!swrm_wait_for_wr_fifo_done(ctrl)) {
 			dev_err(ctrl->dev, "command fifo stuck, reinitialising\n");
 			swrm_restart_link(ctrl);
-			return 0;
+			/*
+			 * Same reason as above: reinitialising the controller doesn't run
+			 * that handshake either.
+			 */
 		}
 
 		ret = sdw_bus_exit_clk_stop(&ctrl->bus);

-- 
2.34.1

