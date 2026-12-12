Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797087318;
	b=NrucZ5gJneUbtoqypHZMy2REFnlv/7ZMKRuvWvo51Uij5TIR/LT/ZHiezxPZRGJ6cC/N
	 3hXx6cWQA1+FrGY3NCjRCy1Itkq80rq7DJDfwx1zGIcvZB1asarNT52DnruXnocT5oqw4
	 j1hFMDeUR2cwEW+5vpCvEUHdYIOF7I2em7FVw8dNwMMn4Ak5uH4C+Of0DgQ24fJSeR3+h
	 QRcJou1NOldpmigORvjeJVGwtmvZPE8jaDKyoRmFHoOqKd3qdC2xsCkOm9MlPIctflU+R
	 l2S9L18pwiCXAKcHPtPDmedHCdg76NaToOewu/GwDeHSH9ndyDWluUAFr2pEqADvXyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797087318;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=xv8TG0iUhrJfy4m9MLTXKYIGF+Efv1C/4Tl0tR+daws=;
	b=D/qJSigA9r5IFyUyRRBMjTLX+LKfN3NpwwqE+RxcEUnmQnt+RBxUjFe0m/E5KGl2Bn0l
	 J2XZY09TdK2nhfaK71neGZg8C+JL6JFup65MP4PBNSSwDC05YpAW96SjAWc04VXF9haN8
	 R+ulxgJ/vSH1HolapVPCwNEfQHRr/r0LV0tvfb85FNRc6aVxWmBv+lqQnmycKykytXm8i
	 3/Ztciq1mQlWUIsztPQd6uGHeY4IPavBULOCAIDBE8EJNmlmu8rGXxqGBTpCD/ixX9SWf
	 f+cs7FbscrVztxhawRD97aSi15U6bOkTezyMdmtWt5x8KRPbOgJQeWjTYVEcoq24GQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="b/CLIIZQ";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J6lmaz1b;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA8FD606A329
	for <linux-sound@vger.kernel.org>; Sat, 12 Dec 2026 14:55:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA8FD606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b/CLIIZQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J6lmaz1b
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BC58Yb72983342
	for <linux-sound@vger.kernel.org>; Sat, 12 Dec 2026 14:55:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=xv8TG0iUhrJfy4m9MLTXKY
	IGF+Efv1C/4Tl0tR+daws=; b=b/CLIIZQDq77emWw517ZhOLDoPwAnJ5Az+Uzgn
	AEK8NRiog7N4bUnlbyEPUXZJukPgKJWe9drtDtkfZv0mhcnsB6qzhNQUCC3JBW6f
	enw9pCOwmN3VYvGjnuDR0umGsZ1QGOd+XUlfgCpR8DU+liJfZbx5KJxOtoybQLkn
	496nkGOcM+0Tc4q87pWnXkNRX3rNnUpU/3PQ3yZuyO24PluAkad+I6QQVHRev0LN
	0ftOUegv2ClqJrwXZ/VvD6maSOSaC1kKXeRpXwouTAJZEsUHgR7lCgnZ7tao5x8k
	FL6fWkyZGnQQnjZIqfFXQO8HF25KAMmcSjpXl9JhU6h1KUkA==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyfh8x08-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Sat, 12 Dec 2026 14:55:16 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b49dd1e77cso1523004a91.0
        for <linux-sound@vger.kernel.org>; Sat, 12 Dec 2026 06:55:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797087315; x=1797692115; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=xv8TG0iUhrJfy4m9MLTXKYIGF+Efv1C/4Tl0tR+daws=;
        b=J6lmaz1bGzhnHs+Ovbi/Uft+qHaHdoi3jMV6MKvg0X2TTC3YQr56TslalPx5IGp967
         aRIDI8X0EI0TlmzacqHy4j2tstilSWu/Pa5qJEG5x6qSclEjfiJ+/a71XxI1B+IuGhOM
         hFDR7FuctwcFSLP+vCt+ss1O9R8JUdyiP6ZvCXlFe8hnSE/iQgvi9maf6vSwz9Nky3ZS
         XPzmBwqHPFjkZ+nB+8YrcHSk2PtyQAh7Xsu97Tm1idQ6MpscCx5M7g2EDLi+AlgygY28
         4I6qs2SmEfJKc+6UMHTZXmeXA1EuFdvl4cNl5ZFhTX7tp8vbreapjtOu612m6cg+GlpH
         RcUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797087315; x=1797692115;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xv8TG0iUhrJfy4m9MLTXKYIGF+Efv1C/4Tl0tR+daws=;
        b=iP54l/NnpdYZbajuF8xTFB1+vDy14fyfh9XwxIQ8FkBAFtI72iyulPbPdpnBFvV84E
         muizyuMchmuU2ftkUs5wbFbeF9Grso/gpFBm9FhewVh8e9D/34wohPE7KQXOM5JLm+2u
         x5kfc+974k1HP1AJPwMwwoZLp2UyAvzdb5XApPMCK2eitPBYb9S2ztm301k2H4024AtM
         dPAYiTHXcfX9sDoH/aZvPcJIHd/DvHK24RptlhvSwLYF7CDmTp4djzxEGFTJR7088Rm6
         EQCzUomLUdh0CswtcuZ2929lXZcqGnxn4XZ8uhl3ER2GaF6bW2LTFoIr0HCENu1cZRzp
         X83w==
X-Gm-Message-State: AB4q+uHkfRqyPUcKIcayWYUSfjf3sNCZZKaTdvVqNqdxqZIGfoP4zsPK
	yzYOj9p7ANL5xboY3r6nMPPUEDyB1m/auAinQwroE2fJ8k1ChAfjzRwEvWdJdRqVfdQeQJDOhBO
	7APi7SaWotx+1Q88bIHZjDqy2I+L1U3kVOdN4ftM5dwcegk84qVk/Rz/YPwuTwZxcTQ==
X-Gm-Gg: AZFdTZfSxQ7JEdymu6J7afX5hi9SKKCcILxwJ1O/PznVJUk2CKDru7jZPINB8bqST1Z
	hrzWPMs/qG2WBwn7hRIIYeFw/6jDM7yvzHcCMjCUFAK0MzQvQCJiE1SCh1a+FEA2i3L3ixIkE6f
	1URzZM8IWbgLpfZZb2CTQbokJBeKkjSuhDDQfjL9k0vu0LbMMDRqnu5xeZ37Uo/N4S6ZMRcB8P+
	ypnd3vy5jwqg3qylIr7hy9VDk5v7TKnItFidYR0dNGQiSvR2ZtLQic9bMz1+4PhUDodRrk8De1R
	xxdSvqV/c7WxHBPP/DFOZRKMqrrSy0pB/I4ndc01mT2zHGOMLaS4cm9g1yvbVe9Xs1NfMOq3L6q
	plMCfyr1eVlgDOOFaQrnZVnpDvvKUdhUTAeEV8ovrMYVUZZ3n6U2nmAT5DU78PUAL0wQltNZA+q
	85Aw==
X-Received: by 2002:a17:90b:3b4b:b0:3ad:eb38:9778 with SMTP id 98e67ed59e1d1-3b8e06e309bmr1351417a91.48.1797087315459;
        Sat, 12 Dec 2026 06:55:15 -0800 (PST)
X-Received: by 2002:a17:90b:3b4b:b0:3ad:eb38:9778 with SMTP id 98e67ed59e1d1-3b8e06e309bmr1351400a91.48.1797087314925;
        Sat, 12 Dec 2026 06:55:14 -0800 (PST)
Received: from hyd-e160-a52-3.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8d710a0f4sm5167941a91.11.2026.12.12.06.55.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 06:55:14 -0800 (PST)
From: Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>
Subject: [PATCH v3 0/3] soundwire: qcom: force runtime suspend across
 system sleep
Date: Sat, 12 Dec 2026 20:25:03 +0530
Message-Id: <20261212-qcom-swr-system-sleep-v3-0-b4d5d0237c39@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAEdgHWsC/4XNwQ6CMAwG4FcxO1tCx5joyfcwHiYUWQIMVkQJ4
 d0dnDxovDT9m/brLJi8JRan3Sw8jZata0NI9juRV6a9E9giZCFjqRFRQp+7BvjpgSceKLQ1UQe
 kJCpV6CPlNxFuO0+lfW3u5RpyZXlwftrejLhO/4kjAoLRaLKk1OqQFmfHHPUPU4f1JgpFrPAoP
 7Ak/oVJiEGVOjWZzjJMvmHLsrwBgow40w4BAAA=
To: Srinivas Kandagatla <srini@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Bard Liao <yung-chuan.liao@linux.intel.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>,
        Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797087311; l=3224;
 i=gopi.kanala@oss.qualcomm.com; s=default; h=from:subject:message-id;
 bh=cUUlwMemdRPp64LQuFRAATxkytOZbh8xesq/bT/E9u8=;
 b=hMqqw4FBtmWBoL8KVBeZhTAcIOK3k+AZHunjrXreetIjWPAPb9009Ez/bZfQHMmN10xXw82cc
 MSxBaVI4r3bCFXk+Lf/hXLybmridKzD6Bw6RUsK6IaeU98lOjkXVA9s
X-Developer-Key: i=gopi.kanala@oss.qualcomm.com; a=ed25519;
 pk=4bCmbkbT6dfZt13k29qAL6yx8zUQ6p+yOdkRBH8lzXQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA1OSBTYWx0ZWRfX5ce/JO1+OaAU
 U0TJc1WeeW0TcJi9aRAQedavauxfJW/VlMCFYQ/lqIPGBnId+HLZxTCtVf9YsNhKPQNfe3NMxgI
 owX1x7ZNLV2C1okJCktlIExnJiZALgb087thW2Oo3uVA0nHsooFmg43W5Lf9K7ftYiRkKOIfebG
 zgi5UhV1ynTKp13xkEIj8ByDOcwLCaUvUt3K5xbfq3wgIGBSRzEYtvcw4qD7F8HDMxnkeJM+ny4
 oqDuRHh5BgoDC2Ng2MDQfEHA13RC7gROSeMW9dLnF09kQYmF4SQjT+Ow2xyWiQpfRnD38d5rquH
 rd/Hta2zC9DFGR0t2nZRRHBO+Mo8fgEim3vR7A7H71FeF2n1ImCCJgpOF6C+50U5IyJO8K0aHD5
 c5XFf4XItmCsQijPz0YatXweaNO2FUgs+QWQ/1l/uPjTJNQg1nz5FRoj/NqWC0txIxaSkXrccCJ
 qxo9ovULXfMEkdGkROw==
X-Proofpoint-GUID: vd4z7u34FTMyfPK9fWTiN3n8MMybJQOH
X-Proofpoint-ORIG-GUID: vd4z7u34FTMyfPK9fWTiN3n8MMybJQOH
X-Authority-Analysis: v=2.4 cv=M6nYuCws c=1 sm=1 tr=0 ts=6b1d6054 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=aC53tySuYqYypJ-LUGwA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA1OSBTYWx0ZWRfX4/bgzCdP1tvU
 Ans5QXG3PhBaOZFQ1DXycbFmkQw/w6DIB72zQHFQ7U4Mmum89xcyYCTxL/uQ8ntIJvGBQq9mLeT
 LLRQt/BNnS4K3iAuEmjgV0BkIwPv7TQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 lowpriorityscore=0 malwarescore=0 adultscore=0
 spamscore=0 suspectscore=0 phishscore=0 bulkscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120059

The qcom SoundWire controller only has runtime PM callbacks. When
system suspend starts while the controller is runtime active, it stays
active for the whole suspend, so the bus clock and hclk keep running.
On Glymur CRD this keeps CX and DDR from collapsing in s2idle.

Patch 1 moves the PM ops to the current macros. Patch 2 fixes a wake
IRQ that gets masked during system sleep and then stays masked while
the controller is runtime suspended. Patch 3 forces the controller into
runtime suspend at system suspend, but only when the bus supports clock
stop and no stream is set up. The no clock stop path is not changed.

Tested on Glymur CRD with next-20261210. The WSA884x speakers are on
two controllers, and swr2 and swr1 are a multi-master primary and
dependent:
- s2idle entered within the autosuspend delay after playback: the
  speaker controllers stop the bus clock and gate hclk, and playback
  works after resume.
- s2idle entered during playback: the speaker controllers are left
  running, and playback works after resume.
- s2idle entered with the speaker controllers runtime suspended: no
  change.
- In each case the primary is forced into runtime suspend and the
  dependent follows it. On resume the dependent comes back first, and
  both runtime suspend again afterwards.

Patch 2 is not tested, and the problem it fixes was not reproduced, as
the Glymur DT gives no controller a wake IRQ. With swr2's wake IRQ
added for a local test, it never fired: the WCD9378 uses simple clock
stop and does not enable wakes. Sashiko reported the problem in its
review of v2, and the fix was written with Claude, an AI coding
assistant.

---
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
Gopi Chandra Sekhar Reddy Kanala (3):
      soundwire: qcom: use the current PM macros
      soundwire: qcom: unmask a wake IRQ masked during system sleep
      soundwire: qcom: force runtime suspend across system sleep

 drivers/soundwire/qcom.c | 62 ++++++++++++++++++++++++++++++++++++++++++++----
 1 file changed, 58 insertions(+), 4 deletions(-)
---
base-commit: 0caf783ff13f7742f816097f9beab830026a5983
change-id: 20261112-qcom-swr-system-sleep-e42144d69ecb

Best regards,
-- 
Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>

