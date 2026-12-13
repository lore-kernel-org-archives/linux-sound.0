Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797148524;
	b=h2cXJZjfsNu1GHQPwv4fgV0lF6lDNpDOY3wK9bLoO+5It7Fm77aYx/ju45OrUsNimKy3
	 Q1o+5TXc3pEuDXi5aUO8PLvIRPhp8TQoz97jrypyNd1UdHufxd+OcbRxEeI5ZBSmM8p16
	 nXF9NE9VEcUvsvl8lwtBPdR4hxnaZscF0LICBeVzASpI4QdGpvImkycxZCf07GoIKjSAj
	 icRl6aM4RUKBV/5UvRpmARxNeu9/92XSYPEWR4BHhbze0YbvKlL10h9rPBnCet/cHov5Z
	 NJxEYAT9cswZKUdIvucyWwjWbshJ4MkNcPBOJgix5DNMlDOlCchwS2tNCd9J6xjQPcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797148524;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=lUXrsGDgoZ5wtcr/IXosFd+PWeH9JqAsMcewVXvYh/w=;
	b=cjuQNm74RMYVhry9Q8EKrTs1deq1alEw/2Jtb3kXroAg2I7b3shhrrLvuGj21shLKXo/
	 SNxyxQkH/8WrVau26OPn8vH3X/rSJuINgSzBrwS5zVdWBaQ+r5Kx4SyOErMelVjSldcEJ
	 zGkRffJ2B6hadnWnD8yi+Uvoj69s5657QVlpS8+0TyEBVkT8OYBDaOZJl1y7jFQrS26jL
	 rjZJYaI4L7T8XXnkf+8IjDNyv5is9pHoVQajxZHS59GTSlA7CIvv0kySzdnTMMNtxCVVj
	 wtxcURbZaUMZYIOSr3aN526gI08vnZhrGLAt69FM0tWcGGoo+EnOmWEIWGtKTx3NqrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nAH2xeUW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="e9yF/dkn";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37E28606A33A
	for <linux-sound@vger.kernel.org>; Sun, 13 Dec 2026 07:55:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37E28606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nAH2xeUW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=e9yF/dkn
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIbDjr072890
	for <linux-sound@vger.kernel.org>; Sun, 13 Dec 2026 07:55:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=lUXrsGDgoZ5wtcr/IXosFd
	+PWeH9JqAsMcewVXvYh/w=; b=nAH2xeUWgj/CyMo/pMEKLgt2uEnIboOdQu8hu8
	EjTiY7aTypXl986jP0b1vgW3m0eI9WYi3JpgC5/HhGvapcvxEoz2hAZ5lWjdsEbo
	eyS/ItdODYGR36RE9JDLLYQVxA/dAgYcaA9wGg6PoV0/0keecm/pAOA2LFKkoHWR
	EkQx9ds1BS2xsuiEJ/YsLhYaOgdnr+rv1V9dDg3ecYNAp4BwFfHldm08MdzbNZOD
	LqdzHRj116ugst5Ot6WHC3RqPq0nZ81xcjMzHUm+WL73jzhG5HHpxNGhbfVm5+SP
	cEKU72qgn9MRDoNHdg/h7dqH7Ja3/sE0WPaLTE/S4F2MurQg==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyhkt889-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Sun, 13 Dec 2026 07:55:23 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-386a0f79047so2728930eec.1
        for <linux-sound@vger.kernel.org>; Sat, 12 Dec 2026 23:55:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797148522; x=1797753322; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=lUXrsGDgoZ5wtcr/IXosFd+PWeH9JqAsMcewVXvYh/w=;
        b=e9yF/dkniAehoTNh2mX7btqh6WZ+Tj/li9sUqCt4byM+8tZ+foQwzuaFiicN1J8Lrz
         0XUMjPdT/87r3WsM4yRQOONMYIhz2fHlicZHoOmlfoMNWe11qlvD36FXRcePE7VHANqd
         xXWcME3oynM0M3gH5+N7edqa5k6PtVRJEcfHAIQfld6FYQXOux+pjm/5hUqMxDksZmXd
         avT9w/DjK8koRB9xzF9IjXYuTSwa0efq+KhlNkv4b2BsdQ/c/75pY5EpkO58s78OcR2A
         m3qhGLFG5FX7izMHRgpic378NketgoUyYihoiO180bsPYs31g8PPspQxl+yzxNZHyHit
         3PfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797148522; x=1797753322;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=lUXrsGDgoZ5wtcr/IXosFd+PWeH9JqAsMcewVXvYh/w=;
        b=HLLgAXaLxfpMlFMs53fpFQubDzsvYT3VCgTSJEDdtpYYuo4GbAZlhI/PQBMy2lIxwM
         PaPVy2VN4MTC7QKMPciU4D8yv7cU2aYvpw8vWmkOmjoWchDQ/F/ZIxzLN7MJtUTMtfXg
         wd3L8tFpARcLzyeDtfvRfRs6RqUoMR3hPeLTfc7g8TQv9ihi7Bb+loeHDFhMujBe8ODF
         mZn7uc/EmWVL9I6/THWvWtUPoEbDzQ+6zkjnG3TmkygqpSkM39Z2wEshCUNh5dJadeMM
         MpQWMWRquaxuh/uusLHZBggxmGAzGxW28sZgNATbfNwQMRqyzX+dkWdHqDN5nPN45mml
         F69g==
X-Gm-Message-State: AB4q+uGVVGWZTK04KW33dz7nSXI2aWvXwLrvE72irXXrGePcXO93Ym3q
	gU1giHnJwIYtS8R1XOZ0O9bKU4U4yrWTSsmTjDTpBgS7HE/A+QmxXH2OT98LKYXf4g3PgskNHOe
	spAgyRSYldDl3PJdzLCa/XJuYI5Yu3uy42ZvWcwjJ/qJZlWvisukMMMI48hrcTho2kRK/H7F6HQ
	==
X-Gm-Gg: AZFdTZe7TInbkKDHkbJFSG3aWotJeEfDOBdYmElKMcXSYuC1e6cOI8Wi/Xfd+r6v5No
	ykFnJ/mhnwONFam/Qemfi86sji8efFOp4EfvPQN9hsCrn2mvxIlYOCbtKGQuWFOYfP6pAyliCDf
	SRsgySRZrkU4NkRaxsJn0fMkiYNk0ItfJ2enwtjTDxSlkwrwPcT4x/Gpp1bpTbmC/3gYXjCnv6t
	M54zEktT37dwORwccv3XIjljdkGaI9VUC918cVcDT9dLyr+k1BnnguMfcEPGt3YUsGdG+RHqXCR
	C365Xf3XXlbuzIAONsGPdDBQ+a936dbhHCNqZ6sVT+3TOvJkfhsr1bOjv9lKk60lu0H/ConB5ZG
	qNUFbx/EyeFvlAha9rW0yjWNwzV6bzaSjXmajqHT0+3gFKfUhJJDuNf+q8cNFe0AJmuNgfISeAw
	xkbw0=
X-Received: by 2002:a05:7300:2202:b0:386:636f:c25e with SMTP id 5a478bee46e88-389f636f341mr5252188eec.12.1797148521690;
        Sat, 12 Dec 2026 23:55:21 -0800 (PST)
X-Received: by 2002:a05:7300:2202:b0:386:636f:c25e with SMTP id 5a478bee46e88-389f636f341mr5252160eec.12.1797148521148;
        Sat, 12 Dec 2026 23:55:21 -0800 (PST)
Received: from hyd-e160-a52-3.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76d7677sm28588755eec.18.2026.12.12.23.55.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 23:55:20 -0800 (PST)
From: Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>
Subject: [PATCH v4 0/4] soundwire: qcom: force runtime suspend across
 system sleep
Date: Sun, 13 Dec 2026 13:25:07 +0530
Message-Id: <20261213-qcom-swr-system-sleep-v4-0-1f94cd0d842d@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAFtPHmsC/4XOzQ6CMAwH8FcxO1tCtzHAk+9hPExWdInysSpqD
 O/u4KIHiZel/6b9dS/BFDyx2KxeItDg2bdNDHq9EtXJNkcC72IWMpUGESX0VXsBvgfgJ18plme
 iDkhL1NqZkqqDiLtdoNo/Zne3j/nk+dqG53xmwKn7TxwQEKxBW6ja6Dxz25Y56W/2HMcvSXzEB
 A/yC1PpEiYhBV2bzBamKFAtYeqDyeWfqYgdtMtcKlVeqfIHNo7jGxnU7hlbAQAA
To: Srinivas Kandagatla <srini@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Bard Liao <yung-chuan.liao@linux.intel.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>,
        Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797148517; l=4921;
 i=gopi.kanala@oss.qualcomm.com; s=default; h=from:subject:message-id;
 bh=R3OLUpWfTtsjoeumtHbsKNsYxsRW8PtTjLP9S1C556k=;
 b=Dez9HAJQaK8JWx4jy+a6bXBs9uhXWp+Gh79ZFgqRX8axjK3emjaRwrDb9vrsRhq0Jp3LYg9qB
 AG7PLK9EsRUAUs+gFEYeuhZ8oS3jwHfS4YQZrR/c7Hx1MRB88Rl0B0T
X-Developer-Key: i=gopi.kanala@oss.qualcomm.com; a=ed25519;
 pk=4bCmbkbT6dfZt13k29qAL6yx8zUQ6p+yOdkRBH8lzXQ=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDAzMSBTYWx0ZWRfXyZVG0zJsIT6b
 Gf06El7wOduLfnt/XUwPhKseECj5tvYFcxM2sKmgYRJlS/zXS1cLXa87o7NHjRLIcXqsv+4LB2B
 wKISt/PEMUn83l/I/xDWJDTxW9PiP6Y=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDAzMSBTYWx0ZWRfXxEsXfd2BfcAL
 dHx7azRIsMpwDmaZuC0cQG19GnOBWBWYWOw0nJA7PBAhK3nbMGj4vqDEPV95aLyLjBFjHbY+XWL
 TzIA1ilGzwqRfpZCgtfwGPRBp76LAEEoSgouBxLLhzbHKq6x42je7R3Nu7uakegtrDSU+i6qAQA
 zbnbemSy7hdOs1ek4nMSRHQrLC8nlM9KjHotj4R6kacnkrLW9FaJnHBFEdnIsyFPrIO4upd+8/D
 +6s4K6Or3hn9OLXGrKyDxmo4JESi3tuaMF3Q9Srql4SIVNWMVR3GyGlcChT8g6EWxziUfywmY+F
 1amDTVZWdYz4WcDHGLNJaiuJJkBKWS1lgvU3u48MgkDPvH60UEY83txMuS+zr8TX9BAnMBB+1Nw
 7ORmBQuE3I+EcnjgHAncTbQHM/fxPT1x4TnmGVHB0ET7ZWISHXfncxM80t9c3tVki8s2wXmodbI
 camzvcv7FnXJY09vv1g==
X-Proofpoint-GUID: YO53JPTYdXhlcOpKq3IWMn1T_YucvQzx
X-Authority-Analysis: v=2.4 cv=Uo72pOwB c=1 sm=1 tr=0 ts=6b1e4f6b cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=tJZ0-Vop9ZWeCUmQ1tYA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-ORIG-GUID: YO53JPTYdXhlcOpKq3IWMn1T_YucvQzx
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612130031

The qcom SoundWire controller only has runtime PM callbacks. When
system suspend starts while the controller is runtime active, it stays
active for the whole suspend, so the bus clock and hclk keep running.
On Glymur CRD this keeps CX and DDR from collapsing in s2idle.

Patch 1 sets the clock stop support flag from all peripherals instead
of the last one read, as patch 4 depends on it. Patch 2 moves the PM
ops to the current macros. Patch 3 fixes a wake IRQ that gets masked
during system sleep and then stays masked while the controller is
runtime suspended. Patch 4 forces the controller into runtime suspend
at system suspend, but only when the bus supports clock stop and no
stream is set up. The no clock stop path is not changed.

Tested on Glymur CRD with next-20261210. The WSA884x speakers are on
two controllers, and swr2 and swr1 are a multi-master primary and
dependent:
- s2idle entered within the autosuspend delay after playback: the
  speaker controllers stop the bus clock and gate hclk, and playback
  works after resume.
- s2idle entered with a speaker controller or swr2 kept active through
  power/control: that controller stops the bus clock and gates hclk
  too, and is active again after resume.
- s2idle entered during playback: the speaker controllers are left
  running, and playback works after resume.
- s2idle entered with the speaker controllers runtime suspended: they
  stay runtime suspended across sleep and after resume.
- In each case the primary is forced into runtime suspend and the
  dependent follows it. On resume the dependent comes back first, and
  both runtime suspend again afterwards.

With the interconnect sync_state forced through sysfs, CX and DDR
collapse in s2idle in each case except during playback.

Patches 1 and 3 were in the tested kernel, but the cases they fix were
not hit. No peripheral on the CRD uses clock stop mode 1. The Glymur
DT gives no controller a wake IRQ. With swr2's wake IRQ added for these
tests, the runtime PM callbacks masked and unmasked it, but it never
fired: the WCD9378 uses simple clock stop and does not enable wakes.
Sashiko reported the problems fixed in patches 1 and 3 and by the v4
changes to patch 4, and those fixes were written with Claude, an AI
coding assistant.

---
Changes in v4:
- Add patch 1, setting clock_stop_not_supported once from all
  peripherals read, as only the last one decided it (Sashiko)
- In patch 3, mask and unmask the wake IRQ under a new mutex, so the
  handler, the runtime PM callbacks and the unmask in system resume
  cannot race, and add a Fixes tag (Sashiko)
- In patch 4, also force a controller that is already runtime
  suspended, so a wake before suspend_late cannot leave it active
  across sleep, and the dependent of a suspended primary is forced as
  well (Sashiko)
- In patch 4, do not program the dependent's MM_SYNC registers from
  the primary's runtime resume while the dependent is runtime
  suspended (Sashiko)
- Not changed: the controller IRQ stays enabled during the forced
  suspend, as only its handler completes the clock stop broadcast, the
  same as in runtime suspend (Sashiko)
- Link to v3: https://lore.kernel.org/r/20261212-qcom-swr-system-sleep-v3-0-b4d5d0237c39@oss.qualcomm.com

Changes in v3:
- Add patch 2, unmasking the wake IRQ in system resume when the
  controller is runtime suspended, as a wake during system sleep only
  masks it (Sashiko)
- Rebase on next-20261210. In patch 3, leave the bus checks out for a
  multi-master dependent, which has no bus of its own, and only force it
  into runtime suspend if its primary was
- Link to v2: https://lore.kernel.org/r/20261130-qcom-swr-system-sleep-v2-0-4f65a868813d@oss.qualcomm.com

Changes in v2:
- Add a patch moving to the current PM macros (Sashiko)
- Only force runtime suspend when the bus supports clock stop and no
  stream is set up, as the no clock stop resume path and set up
  streams are not re-initialized after a forced suspend (Sashiko)
- Leave a controller that is already runtime suspended alone, instead
  of disabling runtime PM for it early (Sashiko)
- Link to v1: https://lore.kernel.org/r/20261112-qcom-swr-system-sleep-v1-1-a61a83f6475d@oss.qualcomm.com

---
Gopi Chandra Sekhar Reddy Kanala (4):
      soundwire: qcom: set clock_stop_not_supported from all peripherals
      soundwire: qcom: use the current PM macros
      soundwire: qcom: unmask a wake IRQ masked during system sleep
      soundwire: qcom: force runtime suspend across system sleep

 drivers/soundwire/qcom.c | 115 +++++++++++++++++++++++++++++++++++++++--------
 1 file changed, 97 insertions(+), 18 deletions(-)
---
base-commit: 0caf783ff13f7742f816097f9beab830026a5983
change-id: 20261112-qcom-swr-system-sleep-e42144d69ecb

Best regards,
-- 
Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>

