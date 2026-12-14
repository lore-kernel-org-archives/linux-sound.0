Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797229749;
	b=yYE9nTfZryexYfSQGKFnuTUQZg1rQog0VBO/NRhQ/6sU6ee6aq+skcgUUn3w/Lh+lNa/
	 vTZND9iRaLnPsm26PGGuNJA5yM7mm2wCqXcEbeiiBwlsx5tZfapIi0zHYbwW6xdA0ZEME
	 X6J5IGfADCatmHwfRY+AVxGWcNRZTCnr1N6Q9m6dkf8KuU0bXNwYaoUtIof9jdbBXDj7A
	 xgGwd5MU9ltdGmKj8jb/my8tIjLbvzQch8RrMF4ZJas6rfP/vnDB0r2ucz8TUfJiivCA7
	 Byl3qaKR2FsYFYieXGzcP4XxQ67OnwUc2GhiBPpXidqmy/JjFn6jvgou/Fm0YoJzV8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797229749;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Ag95/R3uXFHPg1R0rCIrV6/Src3BASDqQzI/QqiG/tI=;
	b=MKTw72hpTLjPDz/J9oVewIqXWJb3R6fucavKwp3g30oacne22aZbzNna//BzRwjXGX5B
	 uzmLI/O1vSyAYaVuJJBEbVaIjmpU8XMRY05TSGpXGy7ofmmTk1QOoli9ZJYU8nDlAtTqw
	 ZPYJ4HYXax6bKR85MHC9GF7NxesMKRmRxZXAWCZM1sf7T1V1yQeDfhEoTKDCt9DvLxUlm
	 VmaCcCGr4lIFCcUeLIlKi752I7IUyT970S/GaSQPbEzDN23WCDriWBID+do+6Co8PQWRN
	 Kz56g7UvZwsWnCEKeC8S9AuR5o/u85NM4/VrdOVkNTTiMAkGfI1lG1c1jQhmONZJyEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B6CN2pgp;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T+dEmx7l;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95F75606A32D
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 06:29:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95F75606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B6CN2pgp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T+dEmx7l
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE3fBUW559440
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 06:29:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Ag95/R3uXFHPg1R0rCIrV6/Src3BASDqQzI/QqiG/tI=; b=B6CN2pgpIgRE+Ceq
	TLTcSIDBHZbw81klIiJJRO11CFDL/0TLmGjNtm6ykuM1tneBhu2vXKG9wBnJxChE
	sXZJiETr3MRMOOfvzu7fpS0L6hcCDYcYmp1+7u168yD0Dy0wb8g4ewvEB1AMYws2
	7KWBLWc/gfsCHwRIYvRNcdB0o9qoalnmlF028aP4Mysrx8yGHgnZ+5CtuI1f3XeR
	OgeGQcVE6KyALq57b+yAAkB60tI55zyG6IwGyPa2SYAAYHx6kcqFer6K8fS0KhBk
	tM7XSVb4Ypyk0yptxLSY37YPzyQKpq3r3qZ9vYJqr4tSfzfaqIGjqg4BTrAtxNOh
	bMfGDg==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgykt4pa3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 06:29:07 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f17b9759d2so15837785ad.3
        for <linux-sound@vger.kernel.org>; Sun, 13 Dec 2026 22:29:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797229747; x=1797834547; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ag95/R3uXFHPg1R0rCIrV6/Src3BASDqQzI/QqiG/tI=;
        b=T+dEmx7lUlubKrR3eKEWjSowBQRCGbZaXHYruPSsnKiwsAQC2jhMfrvA6WG0Kt5ht6
         /pHfLRnrZ+nAE6TUn/Ej1fxCRcl3Q6vAJT8PzaeQ532tUjUgrCWqPTTunmaeX5CVvVHz
         OpZtFqMJSL8HnXISV0GfqUle2ZB4ZA2hJ4R+jhUWokvaSVDUg7Gja3NXrNyyXCbeFsiC
         EXSJhWQPkLs2pybpmJ1vhcgcCTCDHmYsJN18yv+gWJ8RT3b2i51YcnzrTvNe8A536ShP
         CDAMiizNRMQ6OEjOVVdu8drvoOcvONcdjLZw4V5ZbfAS7GePrhcyPP80CaRToZWk8Ddl
         kn6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797229747; x=1797834547;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ag95/R3uXFHPg1R0rCIrV6/Src3BASDqQzI/QqiG/tI=;
        b=CcGnmbiPf6tXELPvg58uD1LopH5mbW1dBq3Q+IyYEMkrWBSD8Beh5emK0KgnTQWj7I
         CjNmfHvNO8OOI5Pln+ZbChIMCd2M0usIPAepw+r+7vc/jCMA7Aw5ih60dqDlbjqOW45b
         e/+mW2MdtrrT8AJ5/qip1ScfG8Oo1h7cjjc+KzDNd/E8XLevqsBDDD9ro/U3ubOjaIf7
         I3YH3Q727ApdGHGPaukvKyd0Wxqs6reO+q9V/4xuI9eIcTp9vzfd95EC5KN0Oz4wF5ma
         LGOVgaaAsVEAIiFR1gVxSzRl+eFfZusNYfgaFmJ8JXxyGchuQRzEsW1l/171nHuM/t1v
         3Xeg==
X-Forwarded-Encrypted: i=1; AL+hErHvCmZm7O4AawM8CpE9577TlRddKMN/yc3stOCQbQZagnoOXUBr+ymyuNFYJvRCNLLzYqxWhI3xevBlbw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFAU7geOcm5MOkyOWUPGMp7lDythrnIqsjoOPRnLYp4uf4f8f+a
	EFtbH24/3bZG426bxcAPfA6BZAax6LteCBP2tPv7xTht5yfCU8PsY0hPp+zOtHg7u7wlImm1clA
	fNPfRl2F3CFZt9ZaBiyPm760hvPqZ+9AxkHk2eGsFA2IQFleOcCo8Z1xqHkIP2i1VpA==
X-Gm-Gg: AZFdTZffY0s38DstGvgiwI2uGfOrXdv5s/tbSoQnHN2Fq4n7jdEKSurC3UvQBcvjVQF
	P95jz3mCm2VjuvfMvr/i7jEw+Z02J3h3ailltk8JEachnhj1BJuRX5AQuxMakDPZ/Lm1jGW4VyD
	bRv5PVIYiTyDNDHvbyFkgGnB0TeA56tpOigxER0RY+ikWNg60EY8dzQDAMHVbbs8z/21fAXhgTD
	bZx27jtTzr8RjdJRDcAqkPnAqc3FCY3MJUUjVwuj2gSsF1H2uggEnzCD8FRgVXL6+NS3vta4V2e
	8L8z5ZTmWK8KEAjUybickYdRvybT0i/7fByqQtuu0bnH8rGoQNiKMp36rQK94LndnjiogPvEVO2
	BIJGuQr3oEbZRLDVYAMz2lTUwvkMirkm/ruVcTrS3V7koJN15DKUkQdn8ouOFPqjZkS9dMS00fz
	RSv/Mr8Lwdbh30aw==
X-Received: by 2002:a17:903:2984:b0:2f0:4f8d:377a with SMTP id d9443c01a7336-2f49f547231mr45048875ad.34.1797229746796;
        Sun, 13 Dec 2026 22:29:06 -0800 (PST)
X-Received: by 2002:a17:903:2984:b0:2f0:4f8d:377a with SMTP id d9443c01a7336-2f49f547231mr45048465ad.34.1797229746342;
        Sun, 13 Dec 2026 22:29:06 -0800 (PST)
Received: from hu-smankad-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b30788c3sm32635435ad.16.2026.12.13.22.28.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 22:29:06 -0800 (PST)
From: Sneh Mankad <sneh.mankad@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 11:58:42 +0530
Subject: [PATCH v5 2/2] arm64: dts: qcom: shikra: Add CPU idle states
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
Message-Id: <20261214-b4-shikra_lpm_addition-v5-2-6062abec3ce2@oss.qualcomm.com>
References: <20261214-b4-shikra_lpm_addition-v5-0-6062abec3ce2@oss.qualcomm.com>
In-Reply-To: <20261214-b4-shikra_lpm_addition-v5-0-6062abec3ce2@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
        Shawn Guo <shawn.guo@linaro.org>, Marc Zyngier <maz@kernel.org>,
        Catalin Marinas <catalin.marinas@arm.com>,
        Will Deacon <will@kernel.org>,
        Anna-Maria Behnsen <anna-maria@linutronix.de>,
        Frederic Weisbecker <frederic@kernel.org>,
        Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>,
        Darren Hart <dvhart@infradead.org>,
        Davidlohr Bueso <dave@stgolabs.net>,
        =?utf-8?q?Andr=C3=A9_Almeida?= <andrealmeid@igalia.com>,
        Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-sound@vger.kernel.org,
        Sneh Mankad <sneh.mankad@oss.qualcomm.com>,
        Maulik Shah <maulik.shah@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797229724; l=5028;
 i=sneh.mankad@oss.qualcomm.com; s=20250818; h=from:subject:message-id;
 bh=6o0a44B4yDjTi7ut4q0aU+MmkZ6HsZipN39mgd4l1WE=;
 b=fWzR3EaagJcJj/dGutRlCUxQ81WpZycvrsIprg334qRrv42SrFkjoMcbDV9lDIlu9/VaAo95b
 inpJHQ4ehS3CgI16bkavb9p08jdJ9puwX7AO1NPpOCetFuukuaxCI9O
X-Developer-Key: i=sneh.mankad@oss.qualcomm.com; a=ed25519;
 pk=sv57EGwdcfnp6xJmoBCIT1JFSqWI+gawRHkJWj/T2B0=
X-Authority-Analysis: v=2.4 cv=Zs14uN7G c=1 sm=1 tr=0 ts=6b1f8cb3 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=oZC7bev9MFt5y4JAElUA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAyNSBTYWx0ZWRfX8V4KH9FVc/1p
 8ePO/K9tlVxyR7pQCWWAcl/NnpOZZwKnsuOdRfWoVWpTLI728lq72sxf2E0D4yXhP4b7Hnj2+Ip
 uX0FuIFsiFxRUevQgYWOP0sBZFBxt5n/9TsAPUE3Y2pMObCgqS9+Ol6a5AZ6hGaYXJjNoou14B2
 y/RgNyiJsA7TY60fWb+Jqko2cCQR+Yv7iSUqzAleieZeH81VkMeLmjW5h6Qp7YdS/DfvRJfZNVy
 YHiyua2A5i42Imj9jdGFQsZa+8ryPRYqfP4dArjSnNKV3Kj4ri/RM6tfAMyYJx97aqJYITFvgAF
 0ViBco+dojORlKgzXtsWvSRV3I+OlhNgii15TbyzPD/p4QAvjANrqnUl+RSh1l4Bx+C2v6N2y5E
 scBbtaU552dCyX98XKBK7+NJfi7xBHpLli0/Y6KbM5G10OG86p7vUrPrP6MtBCroNCEa9pKnxVT
 HXiSL0U8luXn5kXonsg==
X-Proofpoint-GUID: 18BeDmdQtSSczlVnGHQ2bBA4mm5a3QcY
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAyNSBTYWx0ZWRfX3j5H7zCj7EJx
 4U+671SqhcFblj5IBYzqsj+7pzIFRE2/e9sTtsg6vhTD/pcwA3TVcj/t4DOT4AClYCz6hV9Burr
 eP4hxu0Y4BwW+cUHz1kSTwlRbci7YrQ=
X-Proofpoint-ORIG-GUID: 18BeDmdQtSSczlVnGHQ2bBA4mm5a3QcY
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_01,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 impostorscore=0 clxscore=1011 suspectscore=0 malwarescore=0
 priorityscore=1501 spamscore=0 bulkscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140025

Add idle states for the CPUs as well as the whole cluster. This enables
deeper-than-WFI cpuidle.

Remove #power-domain-cells from MPM device so that the driver follows the
cpu_pm notifications path to handle RPM notification. This avoids other
probe dependencies that arise due to MPM being a power domain provider.

Signed-off-by: Sneh Mankad <sneh.mankad@oss.qualcomm.com>
Reviewed-by: Maulik Shah <maulik.shah@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/shikra.dtsi | 93 +++++++++++++++++++++++++++++++++++-
 1 file changed, 92 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/qcom/shikra.dtsi b/arch/arm64/boot/dts/qcom/shikra.dtsi
index 4e5bc9e17c8ed8914733ac9fdc9b69128b40216e..74be82ae50d16c7dcc7bc7af4deb28794efd47e8 100644
--- a/arch/arm64/boot/dts/qcom/shikra.dtsi
+++ b/arch/arm64/boot/dts/qcom/shikra.dtsi
@@ -40,6 +40,8 @@ cpu0: cpu@0 {
 			compatible = "arm,cortex-a55";
 			reg = <0x0 0x0>;
 			enable-method = "psci";
+			power-domains = <&cpu_pd0>;
+			power-domain-names = "psci";
 			next-level-cache = <&l3>;
 			capacity-dmips-mhz = <1024>;
 			dynamic-power-coefficient = <100>;
@@ -50,6 +52,8 @@ cpu1: cpu@100 {
 			compatible = "arm,cortex-a55";
 			reg = <0x0 0x100>;
 			enable-method = "psci";
+			power-domains = <&cpu_pd1>;
+			power-domain-names = "psci";
 			next-level-cache = <&l3>;
 			capacity-dmips-mhz = <1024>;
 			dynamic-power-coefficient = <100>;
@@ -60,6 +64,8 @@ cpu2: cpu@200 {
 			compatible = "arm,cortex-a55";
 			reg = <0x0 0x200>;
 			enable-method = "psci";
+			power-domains = <&cpu_pd2>;
+			power-domain-names = "psci";
 			next-level-cache = <&l3>;
 			capacity-dmips-mhz = <1024>;
 			dynamic-power-coefficient = <100>;
@@ -70,6 +76,8 @@ cpu3: cpu@300 {
 			compatible = "arm,cortex-a78c";
 			reg = <0x0 0x300>;
 			enable-method = "psci";
+			power-domains = <&cpu_pd3>;
+			power-domain-names = "psci";
 			next-level-cache = <&l2_3>;
 			capacity-dmips-mhz = <1946>;
 			dynamic-power-coefficient = <489>;
@@ -105,6 +113,61 @@ core0 {
 			};
 		};
 
+		idle-states {
+			entry-method = "psci";
+
+			little_cpu_sleep_0: cpu-sleep-0-0 {
+				compatible = "arm,idle-state";
+				idle-state-name = "little-power-down";
+				arm,psci-suspend-param = <0x40000003>;
+				entry-latency-us = <549>;
+				exit-latency-us = <901>;
+				min-residency-us = <1774>;
+				local-timer-stop;
+			};
+
+			little_cpu_sleep_1: cpu-sleep-0-1 {
+				compatible = "arm,idle-state";
+				idle-state-name = "little-pll-power-down";
+				arm,psci-suspend-param = <0x40000004>;
+				entry-latency-us = <702>;
+				exit-latency-us = <915>;
+				min-residency-us = <4001>;
+				local-timer-stop;
+			};
+
+			big_cpu_sleep_0: cpu-sleep-1-0 {
+				compatible = "arm,idle-state";
+				idle-state-name = "big-power-down";
+				arm,psci-suspend-param = <0x40000003>;
+				entry-latency-us = <523>;
+				exit-latency-us = <1244>;
+				min-residency-us = <2207>;
+				local-timer-stop;
+			};
+
+			big_cpu_sleep_1: cpu-sleep-1-1 {
+				compatible = "arm,idle-state";
+				idle-state-name = "big-pll-power-down";
+				arm,psci-suspend-param = <0x40000004>;
+				entry-latency-us = <526>;
+				exit-latency-us = <1854>;
+				min-residency-us = <5555>;
+				local-timer-stop;
+			};
+		};
+
+		domain_idle_states: domain-idle-states {
+			cluster_sleep_apss_off: cluster-sleep-0 {
+				compatible = "domain-idle-state";
+				idle-state-name = "cluster-power-down";
+				arm,psci-suspend-param = <0x41000044>;
+				entry-latency-us = <2752>;
+				exit-latency-us = <3038>;
+				min-residency-us = <6118>;
+			};
+		};
+
 		l3: l3-cache {
 			compatible = "cache";
 			cache-level = <3>;
@@ -144,6 +207,35 @@ pmu-a78c {
 	psci {
 		compatible = "arm,psci-1.0";
 		method = "smc";
+
+		cpu_pd0: power-domain-cpu0 {
+			#power-domain-cells = <0>;
+			power-domains = <&cluster_pd>;
+			domain-idle-states = <&little_cpu_sleep_0>, <&little_cpu_sleep_1>;
+		};
+
+		cpu_pd1: power-domain-cpu1 {
+			#power-domain-cells = <0>;
+			power-domains = <&cluster_pd>;
+			domain-idle-states = <&little_cpu_sleep_0>, <&little_cpu_sleep_1>;
+		};
+
+		cpu_pd2: power-domain-cpu2 {
+			#power-domain-cells = <0>;
+			power-domains = <&cluster_pd>;
+			domain-idle-states = <&little_cpu_sleep_0>, <&little_cpu_sleep_1>;
+		};
+
+		cpu_pd3: power-domain-cpu3 {
+			#power-domain-cells = <0>;
+			power-domains = <&cluster_pd>;
+			domain-idle-states = <&big_cpu_sleep_0>, <&big_cpu_sleep_1>;
+		};
+
+		cluster_pd: power-domain-cluster {
+			#power-domain-cells = <0>;
+			domain-idle-states = <&cluster_sleep_apss_off>;
+		};
 	};
 
 	rpm: remoteproc {
@@ -217,7 +309,6 @@ mpm: interrupt-controller {
 			mboxes = <&apcs_glb 1>;
 			interrupt-controller;
 			#interrupt-cells = <2>;
-			#power-domain-cells = <0>;
 			interrupt-parent = <&intc>;
 			qcom,mpm-pin-count = <96>;
 			qcom,mpm-pin-map = <2 275>,  /* TSENS0 uplow */

-- 
2.34.1

