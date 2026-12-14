Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797229735;
	b=jxEjbL9kDijGjYCDke5YkPALUK5K8yuuH08hHse8Q6H1DPZyYaKSFQy00OSwIFEZHaLi
	 jt4+KBiEbe29Jv8nVvIdwg6Q8smCa+nZFRWID7hQQeMSbfHF/fdkqlnh0xbjZzBpnTadu
	 j2j0RQbH+3DcuadzW3rFw5IYiHlzrdKLqofsLnf23+pDQc9ooRbq6Q+3sOhEb3eEJVaQX
	 rZ3HQa/MbmOuZWwc6gqejPim1zJFCU3ZmRd2wLzIBSMTy+mK+0R3ZRgAzhvm47c5BG6ZL
	 vnIBY7rsT6IuEjRWFTX/T8Yx7Sfg9wl4ZVdSItNPp25+wvrMYJvjPfkJxgPaoShgRHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797229735;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=tRdnRFmqruplY78Pa6Z2ZLGU2vkvtV1mY6zG6LGoEwQ=;
	b=0js6HM5F5mfIXVvLVBoxUbeiD6DaZURIyHfLaz/uHeRWJBVOr47V8bUzRKevW336BriI
	 Lb+DSG6o0Wc6K9SSGRF6zEyYREXy2CUbLUU6YNAZDvlr7PFzEel1QKYUGY+xkQu11KRki
	 r3ziqN/b3QODrz5NT7ce3gpeF0Mph7w+FKFp9dHUT3jEoT0oh4CzyLOgnxulG/LYqSjnl
	 hsnK3di86fClXOf+Sd5NmnLG8MKhEaGSE6RcWEMiIXqPzUtZJ43mXhfeWdKg76KiCye+t
	 24xc6nwg6Rh/u4EeDMHfxWSXcU5VPPvnCNi2+UP+dRiam1n0YPXFkKDVomIengsYOQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NY7W+3Cc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DNWygzHz;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44E20606A31D
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 06:28:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44E20606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NY7W+3Cc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DNWygzHz
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE3evI43970392
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 06:28:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=tRdnRFmqruplY78Pa6Z2ZL
	GU2vkvtV1mY6zG6LGoEwQ=; b=NY7W+3Ccl87ZbIUa3ZA73JLpJD63+x5+YsTlY4
	tdb7izFIGpZwWh1oepu3Z98lbFSjE8j8cElxXE1sKO2NRx8+2axcqQlidldNso3X
	kb5eDc7/EU4kUz2aNE/nVuDHKsWyXv32vlZ6ue36ZZSAY6zdz59MW5VizXbPChIz
	thJ4JjOOZOoMbAWf1ROGNTrKnayLqsaUO3m64SLmlqUWKzija0rtpZY9rDW3ZXx1
	H3wrxVx/z0zEht+Fuf+5lpr41HBw1xzt8tRZjPlw0Mxzyb89O+KAHq+7SxZ+A68+
	SlA7TQOd8wUs5iWEVdl3EvoTB7de9CqxOpV+1J3xKyv00HAw==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgygdcm7r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 06:28:53 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f02c63901aso24171895ad.3
        for <linux-sound@vger.kernel.org>; Sun, 13 Dec 2026 22:28:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797229733; x=1797834533; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=tRdnRFmqruplY78Pa6Z2ZLGU2vkvtV1mY6zG6LGoEwQ=;
        b=DNWygzHzGxcSOu0zlB8UrtdIan9OB9ONsauSQGEVLNCgMYvGPY9TqLJbhRpn4LWJm4
         NKZp5Xj+AXEtIeFcjBFECDi6MOtlF0hh9x9Rt36D6tg+seTlyezRuQZkyfuk+89+Hxyh
         LfFNKNRV3ySQ2IfVA/W0H+7LF1iwE3NyvemlKxatEPDOK4CNc1JbTkevUVKn1PeNXkeJ
         I+EOYXZEDM4LWl9rge4TwhntEhOqi2X+sTvQtCU2/lyT/NhSqMp8LqFhGTTPu/s/mgej
         manA/NJ1Qn4lZQ8pimsQp7ref97NXqUdFdscKyf+7j7ytHiDJ1h+ZQMBu5PewXsE7jgw
         cIIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797229733; x=1797834533;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tRdnRFmqruplY78Pa6Z2ZLGU2vkvtV1mY6zG6LGoEwQ=;
        b=RwLLk7POlVfqNrRnE5QPWgmzLKz50eHIe7OdyGB6bdQLHcK+CweMHH0+OF+kz40+4Y
         EKv9XLn5HN4kMEgeqQWif/qsWzPn4g1K373/qQtBWPWiLRUjt1XWDXKy6SE8zIijGMef
         uyGjzWtouGhwmuk9eG/MryH6fwzKYmPaufwbvMMz60MTy1mz7Ji8PUxLdRUj5zWuKPco
         +SfQ7jW/YNni5EfAe47dx93sQ20CANvefmoEVEq0999p1BBPIlZrfnVEXtxSwZhDa50Q
         o7/ouOlNRxpnxg1xTX7MyfFAn7x4vTFh2kvOAyD2tjb75IcShnOMlLS4COK0MTRM2FnI
         B5/Q==
X-Forwarded-Encrypted: i=1; AL+hErGz/UJY6PPJupkBtZHWIkiNSvAwQDlAolu0CB7hlzNj2m7jc4bleTQB1dqq2aiYEuMLRr+UxjAyUpYiEg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFwV99+XivAQEgjkwDysg1edFaf/sK1vDhCbzJ8ORLB//qlkYe8
	p9IutMqBPR4X7v5RYo5e665LKhJAWhUqevGizEzd1FTkVNjgqI9dI8Ev1hfX/70cdGxZRekJT6Q
	1xkVKiYG/zYKYDCq/QNxXcinl/yB8nj+DA7zWDhsEh5yFUUshcSGVJe1yn+U2oVfl8Q==
X-Gm-Gg: AZFdTZdHXM67SgwbqcrIW0X4Vsesa0SjRFuC+WzIMiOFgciiQLLM3+8JfXSNqu9aLfI
	TByLZjsN0f7VtrSV9aZeSRCKkO6TXZ7eJeVKN4pYSHzcyeE/lwMBf2KiUhySsTDNDxUrq49j5dZ
	LQ5DReLhX95V+8BTVBlqv2PEgNp2UwvSy+jv9YPMS8csskVDNA1dYEuLEOvTK7bZ5EctsCOdU8q
	2mLvwS/+A3AoI0fvDZX+nFiJPZhwN8voeVttKTSjDw7V3ei+8Yb2aXMYSavjj4cWm+ZMk37Vs8y
	PxWqnoFXI0g/rKRQUoq4QiX+TqrrDHqxYJ0BKvYR8B5C1Qx60cx1GJAZJ8rB1X6aszrLrGSj3W9
	XQCqubSEjt47NX5SsSiSiKsNkv3nbyisFnjJAVguId19DTE9mXY1S1IIHtYAWUvx3sQOG/eLE1b
	f6H9t58qUqCVvKYg==
X-Received: by 2002:a17:903:2307:b0:2ea:1b9b:b938 with SMTP id d9443c01a7336-2f4a93e33d1mr42226465ad.55.1797229732632;
        Sun, 13 Dec 2026 22:28:52 -0800 (PST)
X-Received: by 2002:a17:903:2307:b0:2ea:1b9b:b938 with SMTP id d9443c01a7336-2f4a93e33d1mr42226185ad.55.1797229732033;
        Sun, 13 Dec 2026 22:28:52 -0800 (PST)
Received: from hu-smankad-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b30788c3sm32635435ad.16.2026.12.13.22.28.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 22:28:51 -0800 (PST)
From: Sneh Mankad <sneh.mankad@oss.qualcomm.com>
Subject: [PATCH v5 0/2] Add fallback method to handle RPM notification in
 MPM driver
Date: Mon, 14 Dec 2026 11:58:40 +0530
Message-Id: <20261214-b4-shikra_lpm_addition-v5-0-6062abec3ce2@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAJiMH2sC/3XP20oDMRAG4FcpuTYlmRz1yvcQKTlM3GC3W5Mal
 LLvbraCemFuBv6B/xvmSiqWjJU87K6kYMs1L6ce1N2OhMmdXpDm2DMBBpppbqiXtE75tbjD8Tw
 fXIz50itUunsfLHiXEEkvnwum/HGDn557nnK9LOXzdqfxbftNGi5GZOOUURGtsjFB8D49LrXu3
 97dMSzzvO+DbHKDH40zroYadM0Fk7hjUWlhB5r4o8Hw3Sa6JkE6H2JIFuRAk78a53aoyU3TiNY
 ggDL6H21d1y9cn+t/rQEAAA==
X-Change-ID: 20260617-b4-shikra_lpm_addition-4a9bc82bafee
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797229724; l=3538;
 i=sneh.mankad@oss.qualcomm.com; s=20250818; h=from:subject:message-id;
 bh=xGoPykrT0Rx67Haw+PuLA87hh/kuDGhrN+3ex4vKzqQ=;
 b=Jq1t7rkX+5wYXwQsM4WIxfMldxeyFQXpv1GN8SdLOX/L4039FCtdFSR9KAtoaJLP0D51053OP
 Vg9wD0edxaEBtq5R4qkyVix9xVsHMuhmc5YaA5pRQqndzRGi3ogpYv1
X-Developer-Key: i=sneh.mankad@oss.qualcomm.com; a=ed25519;
 pk=sv57EGwdcfnp6xJmoBCIT1JFSqWI+gawRHkJWj/T2B0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAyNSBTYWx0ZWRfX+6zrJeLWElx/
 GA+VUUsquGlRSNqI6UEPG0GH9IrbOLFpDcqDvvl90JLh2uKGPaN9iKrMrgSF3X5FATcjZbaGNGx
 dZIOvOfwknhJK7TctSNeYWkXmtFxuPDj6+doOVnHZHvo5ulIqXpl+DKpQMqbclZW3OCDwFVDWX3
 huzBToYOGVfeqe4rGAKC1xOFbkWKvZaGmoTFDvmRcP3SWC1ACpS1lmyk8EjFO4fHWF7m8c2SSJj
 zU0GBWTcIq5e8lRuoUeNtG3GBi43+JwLO9RiS7OSUMMFWOaxCUuY/+kaTbBpu5S8U4eQi6hrvjW
 vZfdYLrSp37hndcQriILW20J7dol5e0GSAD+JSWGXjM7fcvYGx8e+dA0S0WvSEOWyBCE9APE9K7
 W3Y/LovQrlugB3gA9QVZbGdsBCpKAWqpLyXq8Lw2s8kWdagTZSh3qEBZIxTtdUVxWCPKeOoYaMK
 TZBHikuf400z2hSeGBw==
X-Proofpoint-ORIG-GUID: ziAVeOJnPjWIYLFYJHHr0Edfoq9GF6eY
X-Proofpoint-GUID: ziAVeOJnPjWIYLFYJHHr0Edfoq9GF6eY
X-Authority-Analysis: v=2.4 cv=FYCiV5+6 c=1 sm=1 tr=0 ts=6b1f8ca6 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=ag1SF4gXAAAA:8 a=EUspDBNiAAAA:8 a=-g7Su3eQ9jgtFDl0TfQA:9
 a=QEXdDO2ut3YA:10 a=uG9DUKGECoFWVXl0Dc02:22 a=Yupwre4RP9_Eg_Bd0iYG:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAyNSBTYWx0ZWRfXzURCLRR+YEOg
 hKGX30D7CwomFqtAXr8FavypzMfCwbGEKAH0nNYj4qUFVQHJH69AP3V1mNVVzC2Cxti7VpsBC7A
 sbB5GuaEq5bTBL2ppDf8sKsfyGlFp+4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_01,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 lowpriorityscore=0 suspectscore=0
 bulkscore=0 malwarescore=0 phishscore=0 clxscore=1011 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140025

MPM irqchip needs to notify RPM (Resource Power Manager) processor to read
the latest wake up capable interrupts when the CPU cluster is entering the
deepest idle state. This is done by sending IPC interrupt to RPM and is
implemented as .power_off() callback by registering MPM as parent power
domain to CPU cluster.

Such implementation earlier introduced a hard probe dependency between MPM
irqchip and CPU cluster power domains. That is MPM irqchip needs to finish
probe before PSCI power domains are probed.

The above problem has since been resolved after bd7f488a8e5d ("cpuidle:
psci: Fix support for probe deferral by dropping the faux device") / [1].
However, it makes sense to remodel the RPM notification in MPM irqchip due
to general consistency.

MPM is not really a power domain provider, all it needs is a notification
when CPU cluster is going to power collapse to carry out the RPM
notification. We can register for CPU_PM notifications for that purpose.
This way we can avoid such unrelated dependencies.

We cannot register MPM under CPU cluster power domain and rely on
GENPD notifications here, since that way cluster low power modes will be
blocked whenever some consumer of MPM, and in turn MPM itself, are
runtime active. This will add another unnecessary dependency for CPU
cluster low power modes.

For now as first step, register with cpu_pm as a fallback to manage RPM
notification. Trigger the RPM notification when the last CPU in CPU cluster
goes to power collapse.

Add idle states for CPUs and CPU cluster for Shikra.

[1] https://lore.kernel.org/all/20260909134240.685115374@linuxfoundation.org

Signed-off-by: Sneh Mankad <sneh.mankad@oss.qualcomm.com>
---
Changes in v5:
- Handle a scenario where CPU has entered LPM before MPM driver registers
  for cpu_pm notifier.
- Link to v4: https://lore.kernel.org/r/20261118-b4-shikra_lpm_addition-v4-0-46ee87e22576@oss.qualcomm.com

Changes in v4:
- Some code correctness in the driver changes introduced.
- Link to v3: https://lore.kernel.org/r/20261027-b4-shikra_lpm_addition-v3-0-424abcdcf824@oss.qualcomm.com

Changes in v3:
- Skip timer programming for now till we add support to register MPM
  under CPU cluster power domain without blocking its idle states.
- Skip modifying DTs other than Shikra to prioritize Shikra LPM
  enablement.
- Move genPD/cpu_pm registration after mbox_request_channel().
- Link to v2: https://lore.kernel.org/r/20261015-b4-shikra_lpm_addition-v2-0-ac7f1a0d5638@oss.qualcomm.com

Changes in v2:
- Enable Shikra LPMs in the first patch, following patches concern
  MPM driver.
- Register with cpu_pm as a fallback to manage RPM notification.
- Move USECS_TO_CYCLES and xloops_to_cycles to common header delay.h.
- Reformat qcom_mpm_offset() as per feedback.
- Avoid deleting cluster_pd node in qrb2210-rb1.dts.
- Link to v1: https://lore.kernel.org/r/20260713-b4-shikra_lpm_addition-v1-0-3d858df2cbbf@oss.qualcomm.com

---
Sneh Mankad (2):
      irqchip: irq-qcom-mpm: Register MPM with cpu_pm for RPM notification
      arm64: dts: qcom: shikra: Add CPU idle states

 arch/arm64/boot/dts/qcom/shikra.dtsi |  93 +++++++++++++++++++++++++++-
 drivers/irqchip/irq-qcom-mpm.c       | 113 +++++++++++++++++++++++++++--------
 2 files changed, 180 insertions(+), 26 deletions(-)
---
base-commit: 7777cc195ca1301a28008ca5cdb98bdb2a9d0def
change-id: 20260617-b4-shikra_lpm_addition-4a9bc82bafee

Best regards,
-- 
Sneh Mankad <sneh.mankad@oss.qualcomm.com>

